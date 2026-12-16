/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b0857aacc0e973b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_50689c1d9e3ef00a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_728c42c3a24edb82;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\challenges;
#using scripts\mp\equipment;

#namespace bunker_buster;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("bunker_buster"), &init);
}

function private init() {
  utility::function_95db22f620602461(@ "hash_fa92580eadd91682", &debug_init);

  if(utility::issharedfuncdefined("bunker_buster", #"init")) {
    [[utility::getsharedfunc("bunker_buster", #"init")]]();
  }

  namespace_9d8e359c3b1041e5::registerkillstreaksharedfunc("bunker_buster", &function_ff697471ad2c7dbf, undefined, undefined);
  utility::registersharedfunc("bunker_buster", #"tryusekillstreak", &function_ff697471ad2c7dbf);
  utility::registersharedfunc("bunker_buster", #"hash_640202cd3ccf3fc5", &getplayersinradius, 1);
  thread function_8d804c5b33e988cb();
  init_vars();
}

function private function_8d804c5b33e988cb() {
  waitframe();
  equipment_mp::registercallback("bunker_buster", "onDestroyedByTrophy", &function_6171ed266f3dbf63);
}

function private init_vars() {
  level.bunker_buster = {
    #count: 0, #active: []
  };
  level.bunker_buster.max_active = getdvarint(@ "hash_fefb922caac82d40", 3);
  level.bunker_buster.var_a6570338284f600d = getdvarint(@ "hash_22beca14dc5c5e9e", 1);
  level.bunker_buster.var_cbb670a6fa03722d = getdvarint(@ "hash_7531df69c5e1c03c", 25000);
  level.bunker_buster.var_cbb670a6fa03722d *= level.bunker_buster.var_cbb670a6fa03722d;
  level.bunker_buster.var_a6753d342149ca80 = getdvarint(@ "hash_f6c741cacf5a1bd1", 1);
  level.bunker_buster.cooldown = getdvarint(@ "hash_359501fa941316db", 10);
  bundle = level.streakglobals.streakbundles["bunker_buster"];
  assert(isDefined(bundle), "<dev string:x24>" + "<dev string:x3d>" + "<dev string:x54>" + "<dev string:x62>");

  if(utility::callsharedfunc(#"gas", #"hash_43bf0d88a1c3c9b8", bundle)) {
    gasbundle = getscriptbundle(bundle.gassettings);

    if(!utility::callsharedfunc(#"gas", #"hash_72b9083857205f79", "bunker_buster")) {
      utility::callsharedfunc(#"gas", #"hash_b1acc2201b601807", "bunker_buster", gasbundle);
    }

    level.bunker_buster.var_8411ba005ba2ff6a = 1;
    level.bunker_buster.gassettings = gasbundle;
    level.bunker_buster.gas_lifetime = gasbundle.duration ?? 25;
    level.bunker_buster.gas_radius = gasbundle.radius ?? 350;
    level.bunker_buster.var_951ef0b73cc66fb3 = gasbundle.height;
    level.bunker_buster.var_e75b397863ce1cdc = utility::getsharedfunc(#"gas", #"hash_87b583f48f67914e");
  }

  if(!level.bunker_buster.var_8411ba005ba2ff6a) {
    level.bunker_buster.gas_lifetime = getdvarint(@ "hash_13661b583bd4e977", bundle.var_aac8e5e1ba638468);
    level.bunker_buster.gas_radius = getdvarint(@ "hash_84afb79d4b21c60a", bundle.var_6f4710262b529771);
  }

  level.bunker_buster.travel_distance = getdvarint(@ "hash_45fce07839c26931", bundle.bunker_buster_distance ?? 1000);
  level.bunker_buster.explosion_radius = getdvarint(@ "hash_e9222aff0b6e25e4", bundle.bunker_buster_explosionradius);
  level.bunker_buster.var_9e4f36a73d96223e = getdvarint(@ "hash_3dd9eddc725440b6", bundle.var_fa219ea5797e949e);
  level.bunker_buster.var_9f3db33515e92dd8 = getdvarint(@ "hash_c84afea8311a2900", bundle.var_e5ab5bd980acb36c);
  level.bunker_buster.drop_time = getdvarint(@ "hash_183522347c70eb09", bundle.bunker_buster_droptime);
  level.bunker_buster.var_adfd36b8234d9e5b = getdvarfloat(@ "hash_eaad723ebfc7e367", bundle.var_d5aad4bcdef5303c ?? 0);
  level.bunker_buster.var_ecb67aaa6ecc60f3 = getdvarfloat(@ "hash_1947c7dc6cc31067", bundle.var_fa1fe3b4a66e42ad ?? 275);
  level.bunker_buster.projectile_weapon = bundle.projectileweapon;
}

function private function_ff697471ad2c7dbf(streakinfo = killstreak_utility::createstreakinfo("bunker_buster", self)) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(isbrgamemode() && isDefined(self.kstargetlocation)) {
    streakinfo.targetoverride = self.kstargetlocation;
    self.kstargetlocation = undefined;
  }

  if(isDefined(streakinfo.targetoverride)) {
    firedresult = airstrike::weaponfiredairstrike(streakinfo, undefined, undefined);
    deployresult = firedresult == "success";
  } else {
    bundle = level.streakglobals.streakbundles["bunker_buster"];
    deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweaponfireddeploysharedfunc(streakinfo, weapon_utility::function_d2c8356dc369d9ce(bundle.deployweaponname), "weapon_fired", &function_a578351d4bc8e939, &airstrike::weaponswitchendedairstrike, &function_b941d514a33a7dcc);
  }

  if(!deployresult) {
    self setclientomnvar("ui_using_bunkerbuster", 0);
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + "bunker_buster", self);
  }

  strike_create(streakinfo);

  if(isbrgamemode()) {
    self.var_4ab6da7bfb8323fa = gettime();
  }

  return true;
}

function private function_25b433d2826a9b5f() {
  mindistsq = level.bunker_buster.var_cbb670a6fa03722d;

  if(level.mapname == "<dev string:x71>") {
    mindistsq = 1000000;
  }

  return mindistsq;
}

function function_26fedf018210141d(strikelocation) {
  shortestleft = 2147483647;

  foreach(activestrike in level.bunker_buster.active) {
    timeleft = int(max(1, activestrike.endtimems - gettime()));

    if(timeleft < shortestleft) {
      shortestleft = timeleft;
    }
  }

  return int(utility::function_6f5d2e1f1ff70482(shortestleft)) + 1;
}

function function_6448949393da3017(strikelocation) {
  shortestleft = 2147483647;
  mindistsq = function_25b433d2826a9b5f();
  numactive = 0;

  foreach(activestrike in level.bunker_buster.active) {
    if(distance2dsquared(activestrike.origin, strikelocation) <= mindistsq) {
      timeleft = int(max(1, activestrike.endtimems - gettime()));

      if(timeleft < shortestleft) {
        shortestleft = timeleft;
      }
    }
  }

  return int(utility::function_6f5d2e1f1ff70482(shortestleft)) + 1;
}

function private function_a578351d4bc8e939(streakinfo) {
  if(!level.var_3ae65906471f25f5) {
    if(!bunker_buster_can_be_used_globally(streakinfo.streakname)) {
      if(level.bunker_buster.var_a6753d342149ca80) {
        timesec = function_26fedf018210141d();
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/AIR_SPACE_TOO_CROWDED_TIME", timesec);
      } else {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/AIR_SPACE_TOO_CROWDED");
      }

      return false;
    }
  }

  self setclientomnvar("ui_using_bunkerbuster", 1);
  return true;
}

function private bunker_buster_can_be_used_globally(killstreakname) {
  var_2017875ee0a56884 = 1;

  if(level.bunker_buster.active.size >= level.bunker_buster.max_active) {
    var_2017875ee0a56884 = 0;
  }

  if(utility::issharedfuncdefined(#"game", #"hash_377b9525d18c0e38")) {
    self[[utility::getsharedfunc(#"game", #"hash_377b9525d18c0e38")]](undefined, undefined, killstreakname, undefined, undefined, undefined, var_2017875ee0a56884, "bunker_buster_can_be_used_globally");
  }

  return var_2017875ee0a56884;
}

function private function_b941d514a33a7dcc(streakinfo, firedweaponobj, firedprojectile) {
  if(!isDefined(streakinfo.targetoverride)) {
    mappoint = airstrike::airstrike_getownerlookatpos(self, 1);

    if(isDefined(mappoint)) {
      bundle = level.streakglobals.streakbundles[streakinfo.streakname];

      if(bundle.var_8771a3dbfc3b5dbe && !namespace_9d8e359c3b1041e5::function_99585ce0ed7d5df7(streakinfo, mappoint)) {
        return "continue";
      }
    } else {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/INVALID_POINT");
      }

      return "continue";
    }
  }

  if(namespace_9d8e359c3b1041e5::is_empdsharedfunc()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/CANNOT_BE_USED");
    }

    return "continue";
  }

  if(isbrgamemode()) {
    self setclientomnvar("ui_using_bunkerbuster", 0);
  }

  return "success";
}

function function_6e88bee04cdc4b1c(origin, streakinfo) {
  newstrike = spawnStruct();
  newstrike.origin = origin;
  newstrike.id = streakinfo.uid;
  newstrike.endtimems = gettime() + 1000 * (level.bunker_buster.cooldown + 5);
  level.bunker_buster.active[newstrike.id] = newstrike;
  return newstrike.id;
}

function private function_6171ed266f3dbf63() {
  self notify(#"trophy_blocked");
}

function private strike_create(streakinfo) {
  self notify(#"hash_998501cab0e9da60");
  streakinfo.uid = function_284de62c881a1cee();
  thread strike_fire(streakinfo);
  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
}

function strike_fire(streakinfo) {
  streakinfo.shots_fired++;
  marker_pos = streakinfo.targetoverride ?? toma_strike::tomastrike_getownerlookat(self);

  if(!isDefined(marker_pos)) {
    return;
  }

  marker = utility::spawn_model("ks_toma_strike_marker_mp", marker_pos);
  marker.objidnum = 0;
  marker.icon = streakinfo.bundle.markericon ?? "icon_waypoint_bunker_buster";
  function_6e88bee04cdc4b1c(marker_pos, streakinfo);

  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    marker.objidnum = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
  }

  marker setotherent(self);
  marker toma_strike::toma_strike_setmarkerobjective(marker.objidnum, marker.icon, self, 50);
  marker thread function_58bc4077eb0894ed();
  thread utility::callsharedfunc("bunker_buster", #"dialog_deploy", self);
  predictedimpactpos = function_b987c23db3b090ab(marker_pos);
  namespace_9d8e359c3b1041e5::killstreak_dangernotifyplayersinrangesharedfunc(self, self.team, 1024, "bunker_buster", predictedimpactpos, isbrgamemode() ? 6000 : 1000);
  notify_players = function_bf39041329833efb(self, self.team, 1024, predictedimpactpos);
  utility::callsharedfunc("bunker_buster", #"dialog_warning", notify_players[0], notify_players[1]);
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(level.bunker_buster.drop_time);

  if(!isDefined(self)) {
    return;
  }

  strike_logic(marker_pos, streakinfo);
  wait level.bunker_buster.cooldown;

  if(!isDefined(self)) {
    return;
  }

  strike_end(streakinfo);
}

function strike_end(streakinfo) {
  level.bunker_buster.active[streakinfo.uid] = undefined;
  level notify("bunker_buster" + "_finished_" + streakinfo.uid);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
}

function private function_bf39041329833efb(owner, team, range, location) {
  players = getplayersinradius(location, range, 1000);
  friendlies = [];
  enemies = [];

  foreach(player in players) {
    if(player == owner) {
      continue;
    }

    if(player.team == team) {
      friendlies[friendlies.size] = player;
      continue;
    }

    enemies[enemies.size] = player;
  }

  return [friendlies, enemies];
}

function function_284de62c881a1cee() {
  level.bunker_buster.count++;
  return self getxuid() + "_" + level.bunker_buster.count;
}

function strike_logic(position, streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level endon("bunker_buster" + "_finished_" + streakinfo.uid);
  missile = missile_spawn(streakinfo.bundle, position, 5000, (0, 0, -1000));
  missile.streakinfo = streakinfo;
  missile.streakname = streakinfo.streakname;
  results = missile function_dd3af078950c0d15(self, streakinfo.bundle);
  stuck_to = results[0];
  missile = results[1];
  hit = results[2];

  if(!isDefined(missile)) {
    return;
  }

  streakinfo.impact_location = missile.origin;
  streakinfo.water_impact = missile.water_impact;
  streakinfo.trophy_blocked = missile.trophy_blocked;
  streakinfo.impact_time = game_utility::gettimepassed();

  if(streakinfo.trophy_blocked) {
    streakinfo.var_128d1c29d861b7c8 = level.bunker_buster.var_ecb67aaa6ecc60f3;
  }

  activestrike = level.bunker_buster.active[streakinfo.uid];

  if(isDefined(activestrike)) {
    activestrike.endtimems = gettime() + 1000 * (level.bunker_buster.cooldown + 1);
  }

  missile function_9221089e695f3198();
  missile.angles = (0, 0, 0);
  missile cleartrajectory();

  if(missile islinked()) {
    missile unlink();
  }

  missile setscriptablepartstate("visibility", "hide");
  missile.exploded = 1;
  streakinfo.explosion_victims = function_b23b84aab642d40(streakinfo, self);
  function_707635fca9cd562b(streakinfo.explosion_victims);
  streakinfo.gas_victims = [];
  waitframe();

  if(isDefined(missile)) {
    var_fd67918c5bfc0226 = "explode";

    if(streakinfo.trophy_blocked) {
      var_fd67918c5bfc0226 = "explode_trophy";
    } else if(streakinfo.water_impact) {
      var_fd67918c5bfc0226 = "explode_water";
    }

    missile setscriptablepartstate("explode", var_fd67918c5bfc0226);
    missile function_6d83e14865229f8c();
  }

  if(hit) {
    streakinfo.explosion_victims["exception_credit"] = 1;
  }

  wait 0.25;
  currentradius = 30;
  streakinfo.mapcircle = spawnquestcircle("NovaGas_Br", streakinfo.impact_location[0], streakinfo.impact_location[1], currentradius, self);
  streakinfo.mapcircle show();
  deltaradius = level.bunker_buster.gas_radius - currentradius;
  level thread function_218109a24320109f(streakinfo, &game_utility::function_d46d8731ed9d281, currentradius, deltaradius, 1.25);
  wait 0.75;

  if(isDefined(missile)) {
    missile delete();
  }

  utility::callsharedfunc("bunker_buster", #"missile_gas_volume", streakinfo.impact_location + (0, 0, 128), streakinfo.impact_location - (0, 0, streakinfo.var_128d1c29d861b7c8 ?? level.bunker_buster.travel_distance), level.bunker_buster.gas_radius, streakinfo);
  thread function_7cfa0c408b9f741f(3, streakinfo);
  level thread function_febf4b6161ca8626(streakinfo);
  streakinfo.mapcircle thread utility::function_439f7faeb95d2028(level.bunker_buster.gas_lifetime);
  level thread function_80c6b1985742de93(level.bunker_buster.gas_lifetime, streakinfo);
}

function function_80c6b1985742de93(delay, streak_info) {
  level endon(#"game_ended");
  wait delay;
  thread function_a64c03b1be1f21cc(streak_info);
  thread function_d8c74cc5f82dd371(streak_info);
}

function private function_b23b84aab642d40(streakinfo, owner) {
  affected_players = utility::callsharedfunc("bunker_buster", #"hash_640202cd3ccf3fc5", streakinfo.impact_location, streakinfo.var_128d1c29d861b7c8 ?? level.bunker_buster.travel_distance);
  victims = [];

  foreach(player in affected_players) {
    if(player != owner && player.team == owner.team) {
      continue;
    }

    if(distance2d(player.origin, streakinfo.impact_location) > level.bunker_buster.explosion_radius) {
      continue;
    }

    victims[victims.size] = player;
  }

  return victims;
}

function private function_7cfa0c408b9f741f(delay, streak_info) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait delay;
  utility::callsharedfunc("bunker_buster", #"dialog_hits", self, streak_info);
}

function missile_spawn(streakbundle, origin, offset = 4096, velocity = (0, 0, 0), exp_time = 6, prev_missile) {
  var_992cdb1d2769f7c3 = {
    #initvelocity: velocity, #sourcepos: origin + (0, 0, offset), #goalpos: origin
  };
  missile = magicgrenademanual("bunker_buster_proj_jup_mp", var_992cdb1d2769f7c3.sourcepos, var_992cdb1d2769f7c3.initvelocity, exp_time);

  if(!isDefined(prev_missile)) {
    missile setscriptablepartstate("trail", "active", 0);
  } else {
    missile setscriptablepartstate("trail", "continue", 0);
  }

  if(!isDefined(prev_missile)) {
    missile setscriptablepartstate("launch", "active", 0);
    missile thread function_61470e88ae1b28d1(self);
  }

  if(isDefined(prev_missile)) {
    minimapid = prev_missile.minimapid;
    streakinfo = prev_missile.streakinfo;
    prev_missile delete();
  } else {
    minimapid = undefined;

    if(utility::issharedfuncdefined(#"game", #"createobjective")) {
      minimapid = missile[[utility::getsharedfunc(#"game", #"createobjective")]]("hud_icon_minimap_killstreak_bunker_buster", self.team, undefined, 1, 1);
    }

    if(level.streakglobals.var_3feb5f5305e6fe83 && isDefined(minimapid)) {
      function_46a5a0ae8a411d8d(minimapid, streakbundle.var_77216bac95c39355);
      function_a9992b78cd05e28b(minimapid, streakbundle.var_4d7d4b6afc661107);
      function_82408b23a25468f3(minimapid, origin);
    }
  }

  missile.minimapid = minimapid;
  missile.owner = self;

  if(isDefined(streakinfo)) {
    missile.streakinfo = streakinfo;
    missile.streakname = streakinfo.streakname;
  }

  missile setentityowner(self);
  missile setotherent(self);
  missile forcenetfieldhighlod(1);
  missile thread function_a93a94194d9adea2();
  missile thread function_bff692c8d5114633();
  missile.empapplycallback = &function_4ac13c18814d8930;

  if(utility::issharedfuncdefined(#"emp", #"setemp_applied_callback")) {
    missile[[utility::getsharedfunc(#"emp", #"setemp_applied_callback")]](&function_4ac13c18814d8930);
  }

  return missile;
}

function function_61470e88ae1b28d1(owner) {
  level endon(#"game_ended");
  owner endon(#"disconnect");
  self endon(#"death");
  self endon(#"emp_debuff");
  self endon(#"missile_stuck");
  self endon(#"missile_water_impact");
  wait 1;
  function_9221089e695f3198(1);
  self setmissileminimapvisible(1);
}

function function_6d83e14865229f8c() {
  streakinfo = self.streakinfo;
  damagemodifier = streakinfo.trophy_blocked ? level.bunker_buster.var_adfd36b8234d9e5b : 1;

  if(isDefined(streakinfo.explosion_victims)) {
    foreach(player in streakinfo.explosion_victims) {
      v_dist = abs(self.origin[2] - player.origin[2]);
      travel_time = mapfloat(0, level.bunker_buster.travel_distance, 0, 0.5, v_dist);
      thread function_beef515145c84136(player, travel_time, damagemodifier);
    }
  }

  earthquakeadvanced(0.5, 0.3, 0.2, 1.5, self.origin, level.bunker_buster.explosion_radius, 1000, 5000);
}

function function_beef515145c84136(player, travel_time, var_220f5bea680d39e5) {
  player endon(#"disconnect");

  if(travel_time >= level.framedurationseconds) {
    wait travel_time;
  }

  h_dist = distance2d(player.origin, self.origin);
  damage = int(mapfloat(0, level.bunker_buster.explosion_radius, level.bunker_buster.var_9f3db33515e92dd8, level.bunker_buster.var_9e4f36a73d96223e, h_dist) * var_220f5bea680d39e5);
  player dodamage(damage, self.origin, self.owner, self, "MOD_EXPLOSIVE", level.bunker_buster.projectile_weapon, "none", undefined, 1);
}

function function_bff692c8d5114633() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  self endon(#"missile_stuck");
  self endon(#"missile_water_impact");
  self waittill(#"emp_debuff");
  self setscriptablepartstate("explode", "explode_air");
  self setscriptablepartstate("visibility", "hide");
  waitframe();
  function_6d83e14865229f8c();
  function_9221089e695f3198();
  strike_end(self.streakinfo);
  self delete();
}

function function_a93a94194d9adea2() {
  self endon(#"death");
  level endon(#"game_ended");
  self.owner waittill(#"disconnect");
  function_9221089e695f3198();
  strike_end(self.streakinfo);
  self delete();
}

function function_58bc4077eb0894ed() {
  self endon(#"death");
  self setscriptablepartstate("target", "on", 0);
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(6);

  if(isDefined(self)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.objidnum);
    }

    self delete();
  }
}

function function_9221089e695f3198(obj_only = 0) {
  if(!obj_only) {
    self setmissileminimapvisible(0);
  }

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }
}

function function_dd3af078950c0d15(player, streakbundle) {
  missile = self;
  hit = 0;

  while(true) {
    impact_info = missile killstreak_shared::killstreak_waittillexplode("missile_stuck", "missile_water_impact", "death", "trophy_blocked");
    stuck_to = undefined;

    if(isDefined(impact_info)) {
      if(impact_info.msg == "missile_stuck") {
        stuck_to = impact_info.param1;
      } else if(impact_info.msg == "missile_water_impact") {
        missile.water_impact = 1;
      } else if(impact_info.msg == "trophy_blocked") {
        missile.trophy_blocked = 1;
      } else if(impact_info.msg == "death") {
        break;
      }
    }

    if(!isDefined(stuck_to) && isDefined(impact_info.param5)) {
      var_fc27a7be7d3a18b0 = undefined;

      if(utility::issharedfuncdefined(#"redeploy_drone", #"get_closest_redeploy_drone")) {
        var_fc27a7be7d3a18b0 = [[utility::getsharedfunc(#"redeploy_drone", #"get_closest_redeploy_drone")]](impact_info.param5);
      }

      if(isDefined(var_fc27a7be7d3a18b0) && distancesquared(impact_info.param5, var_fc27a7be7d3a18b0.origin) < squared(100)) {
        if(!var_fc27a7be7d3a18b0.var_c38f24869857eab4) {
          if(utility::issharedfuncdefined(#"redeploy_drone", #"redeploy_drone_repopulation_watcher")) {
            level thread[[utility::getsharedfunc(#"redeploy_drone", #"redeploy_drone_repopulation_watcher")]](var_fc27a7be7d3a18b0);
          }
        }

        if(utility::issharedfuncdefined(#"redeploy_drone", #"redeploy_drone_destroyed")) {
          var_fc27a7be7d3a18b0[[utility::getsharedfunc(#"redeploy_drone", #"redeploy_drone_destroyed")]](player, undefined, 1);
        }

        hit = 1;
        missile = player missile_spawn(streakbundle, missile.origin, 0, (0, 0, -3000), undefined, missile);
        continue;
      }
    }

    if(isDefined(stuck_to) && stuck_to.classname == "script_vehicle" && stuck_to getcandamage() && !stuck_to.var_dc6529e31dd31da1) {
      data = spawnStruct();
      data.inflictor = self;
      data.objweapon = undefined;
      data.meansofdeath = "MOD_CRUSH";
      data.attacker = player;
      stuck_to thread vehicle::explode(data, 1);
      hit = 1;
      missile = player missile_spawn(streakbundle, missile.origin, 0, (0, 0, -3000), undefined, missile);
      continue;
    }

    break;
  }

  return [stuck_to, missile, hit];
}

function function_febf4b6161ca8626(streakinfo) {
  level endon(#"game_ended");
  scriptables = [];

  if(!streakinfo.water_impact) {
    dir = (0, 0, -1);
    base_offset = (streakinfo.var_128d1c29d861b7c8 ?? level.bunker_buster.travel_distance) / 2 * dir;
    height_offset = base_offset * 0.5;

    for(i = 0; i < 2; i++) {
      s = spawnscriptable("ks_bunker_buster_gas_sfx", streakinfo.impact_location + base_offset * i + height_offset);
      s setscriptablepartstate("ks_bunker_buster_gas_sfx", "on");
      scriptables[scriptables.size] = s;
    }
  } else {
    s = spawnscriptable("ks_bunker_buster_gas_sfx", streakinfo.impact_location);
    s setscriptablepartstate("ks_bunker_buster_gas_sfx", "on");
    scriptables[scriptables.size] = s;
  }

  wait level.bunker_buster.gas_lifetime + 1;

  foreach(scriptable in scriptables) {
    scriptable freescriptable();
  }
}

function function_4ac13c18814d8930(data) {
  if(isDefined(self) && isDefined(self.owner) && !self.exploded) {
    self notify(#"emp_debuff");
  }
}

function function_a64c03b1be1f21cc(streak_info) {
  eventparams = ["pos_x", streak_info.impact_location[0], "pos_y", streak_info.impact_location[1], "pos_z", streak_info.impact_location[2], "impact_time", streak_info.impact_time, "explosion_victims", streak_info.explosion_victims.size, "gas_victims", streak_info.gas_victims.size];
  dlog_recordevent("dlog_event_br_bunker_buster_complete", eventparams);
}

function function_d8c74cc5f82dd371(streak_info) {
  if(!isDefined(streak_info.owner)) {
    return;
  }

  victims = streak_info.explosion_victims;

  if(victims.size > 0) {
    challenges::function_37e945722d6497f3(streak_info.owner, "br_decay_ks_strike_hit", victims.size);
  }
}

function private function_218109a24320109f(object, func, currentparam, deltaparam, seconds) {
  level endon(#"game_ended");
  starttime = gettime();
  seconds *= 1000;

  while(true) {
    elapsedtime = gettime() - starttime;

    if(elapsedtime >= seconds) {
      break;
    }

    scale = elapsedtime / seconds;
    newparam = currentparam + deltaparam * scale;
    object[[func]](newparam);
    waitframe();
  }
}

function private function_b987c23db3b090ab(markerpos) {
  startpos = markerpos + (0, 0, 5000);
  contentoverride = trace::create_contents(0, 1, 1, 1, 0, 0);
  droptrace = trace::ray_trace(startpos, markerpos, undefined, contentoverride);

  if(droptrace["hittype"] != "hittype_none" && isDefined(droptrace["position"])) {
    return (markerpos[0], markerpos[1], droptrace["position"][2]);
  }

  return markerpos;
}

function private function_707635fca9cd562b(players) {
  if(!isDefined(players)) {
    return;
  }

  foreach(player in players) {
    if(player.team == self.team) {
      continue;
    }

    thread points::doscoreevent(#"hash_6daefc4cdcda801f");
  }
}

function function_eea18adbdbb5777c() {}

function debug_init() {
  level thread function_6c025e2cb9e2dd26();
}

function function_6c025e2cb9e2dd26() {
  devgui::function_9082edeb5db93280("<dev string:x81>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xab>", "<dev string:xb7>", &function_8aa9bb3168ebaa46);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd1>", "<dev string:xe1>", &function_a4f1f8c0bb6a9221);
  devgui::function_77df7fe7dd273e10();
}

function function_8aa9bb3168ebaa46() {
  v_pos = (3673, 7719, 5000);
  heli = sortbydistance(level.vehicle.instances["<dev string:xff>"], v_pos)[0];

  if(heli === level.research_vessel.heli) {
    heli = sortbydistance(level.vehicle.instances["<dev string:xff>"], v_pos)[1];
  }

  while(isalive(heli)) {
    heli vehicle_teleport(v_pos, (0, 0, 0), 1);
    waitframe();
  }
}

function function_a4f1f8c0bb6a9221() {
  level init_vars();
}

# /