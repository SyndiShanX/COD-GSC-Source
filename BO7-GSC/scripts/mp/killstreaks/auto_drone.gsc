/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\auto_drone.gsc
*************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\mp\killstreaks\airstrike.gsc;
#using script_76006a1eb71d956e;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\hostmigration;
#using scripts\mp\utility\debug_utility;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;

#namespace auto_drone;

function init() {
  if(utility::issharedfuncdefined("auto_drone", #"init")) {
    [[utility::getsharedfunc("auto_drone", #"init")]]();
  }

  setdevdvarifuninitialized(@ "hash_30dee5c8d013379b", 0);
  setdevdvarifuninitialized(@ "hash_62b493e13a7a2273", 0);

  level function_f256ea7bb93ee165();
  level function_9bd1480a49c1638b();
  level initanims();
  level initvo();
  level initfx();
}

function private function_7b6e6bcffbdb2b5a(streakinfo) {
  if(utility::issharedfuncdefined(#"killstreak", #"hash_bc456c37cf700436")) {
    self[[utility::getsharedfunc(#"killstreak", #"hash_bc456c37cf700436")]](0, 1, "long_arrow", undefined, streakinfo);
  }

  return true;
}

function private function_f256ea7bb93ee165() {
  level.var_225fe53a737ab376 = [];
  level.var_cf5b224ebb26fc5 = 0;

  foreach(teamname in level.teamnamelist) {
    level.var_666831fe79dbde6e[teamname] = 0;
  }
}

function private function_9bd1480a49c1638b() {}

function private initanims() {}

function private initvo() {
  game["dialog"]["auto_drone" + "_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"]["auto_drone" + "_hit_target"] = "killstreak_remote_operator" + "_hit_target";
  game["dialog"]["auto_drone" + "_miss_target"] = "killstreak_remote_operator" + "_miss_target";
}

function private initfx() {}

function function_73b024865b43ea35() {
  streakinfo = killstreak_utility::createstreakinfo("auto_drone", self);
  return function_948ef213e45dfc60(streakinfo);
}

function function_cf4745ec4a7b893b(player, locationoverride, anglesoverride, flyheightoverride, speedoverride) {
  streakinfo = killstreak_utility::createstreakinfo("auto_drone", player);
  streakinfo.var_3343592587469cb5 = [];
  streakinfo.var_3343592587469cb5[0] = locationoverride;
  streakinfo.var_3343592587469cb5[1] = anglesoverride;
  streakinfo.flyheightoverride = flyheightoverride;
  streakinfo.speedoverride = speedoverride;
  return player function_948ef213e45dfc60(streakinfo);
}

function function_948ef213e45dfc60(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("auto_drone", bundle.auto_drone_weapon ?? "auto_drone_proj_mp", #"large");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("auto_drone", bundle.projectileweapon ?? "auto_drone_proj_mp", #"large");
  bundleid = function_43b5ed5a14a56573(#"scriptbundle_killstreak", bundle.var_d80db24c90d421fb);
  setomnvar("auto_drone_xhash_asset_idx", bundleid);
  team = self.team;
  level.var_cf5b224ebb26fc5++;
  var_d8cdb986e5779f97 = 1;

  if(game_utility::islargemap()) {
    var_d8cdb986e5779f97 = 2;
  }

  if(level.var_225fe53a737ab376.size >= var_d8cdb986e5779f97 || level.var_225fe53a737ab376.size + level.var_cf5b224ebb26fc5 > var_d8cdb986e5779f97) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/air_space_too_crowded");
    }

    level.var_cf5b224ebb26fc5--;
    return 0;
  }

  if(game_utility::islargemap() && level.teambased) {
    var_21bc9482d3131c3d = 1;
    level.var_666831fe79dbde6e[team]++;

    if(killstreak_utility::getnumactivekillstreakperteam(team, level.var_225fe53a737ab376) + level.var_666831fe79dbde6e[team] > var_21bc9482d3131c3d) {
      level.var_cf5b224ebb26fc5--;
      level.var_666831fe79dbde6e[team]--;

      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/air_space_too_crowded");
      }

      return 0;
    }
  }

  result = function_a57bf427184475e1(streakinfo);
  level.var_cf5b224ebb26fc5--;

  if(game_utility::islargemap() && level.teambased) {
    level.var_666831fe79dbde6e[team]--;
  }

  return result;
}

function private function_a57bf427184475e1(streakinfo) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  deployresult = 1;

  if(!isDefined(streakinfo.var_3343592587469cb5)) {
    deployweaponobj = makeweapon(bundle.deployweaponname ?? "ks_remote_map_mp");
    deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, deployweaponobj, 1, &function_7b6e6bcffbdb2b5a);
  }

  if(!deployresult) {
    return false;
  }

  mappointinfo = undefined;

  if(utility::issharedfuncdefined(#"killstreak", #"getselectmappoint")) {
    if(isDefined(streakinfo.var_3343592587469cb5)) {
      mappointinfo = [];
      mappointinfo[0] = {};
      mappointinfo[0].location = streakinfo.var_3343592587469cb5[0];
      mappointinfo[0].angles = streakinfo.var_3343592587469cb5[1];
      mappointinfo[0].string = "confirm_location";
    } else {
      mappointinfo = self[[utility::getsharedfunc(#"killstreak", #"getselectmappoint")]](streakinfo, bundle.var_c5e42903dea26506 ?? 1, 1);
    }
  }

  streakinfo.owner notify(#"hash_b8b190e04baa9b1a", streakinfo.streakname);

  if(!isDefined(mappointinfo)) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return false;
    }
  }

  if(level.gameended) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  level thread startuse(self, streakinfo, mappointinfo);
  var_65934120c2efeb81 = undefined;

  if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
    self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
    var_65934120c2efeb81 = 2;
  }

  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "auto_drone" + "_use", #"use", 1, var_65934120c2efeb81);
  utility::trycall(level.matchdata_logkillstreakevent, "auto_drone", self.origin);

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + "auto_drone", self);
  }

  killstreak_utility::function_e4f54128963e182(bundle.auto_drone_weapon ?? "auto_drone_proj_mp");
  return true;
}

function private startuse(player, streakinfo, mappointinfo) {
  level endon(#"game_ended");
  player notify(#"hash_ea5ae0fc0f7bac3d");
  targetlocations = mappointinfo;

  for(i = 0; i < targetlocations.size; i++) {
    autodrone = create(player, streakinfo, targetlocations[i], 1);
    autodrone thread watchgameend();
    autodrone thread function_9fd3888397277bbc();
    autodrone thread function_e0793e6ee5c08cbb();
    autodrone thread function_74a247e1592e5c79();
    autodrone thread function_a701126c2d2b2503();
    autodrone thread function_7831bb597d1668b3();

    if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
      autodrone[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", player);
    }
  }
}

function private create(owner, streakinfo, targetlocationinfo, nonvehicle) {
  level endon(#"game_ended");
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  dronehalfdistance = 36000;
  droneflyheight = 3000;
  droneflyspeed = bundle.var_2528919c5e84502f ?? 200;

  if(isDefined(streakinfo.speedoverride)) {
    droneflyspeed = streakinfo.speedoverride;
  }

  var_ec286788755ec07a = 1500;
  var_2df14d15022f74fc = 0;

  if(isDefined(heightent)) {
    droneflyheight = heightent.origin[2] + 500;
  }

  var_66c94816813e719a = targetlocationinfo.location;

  var_99474b73dc3a5eab = getdvarint(@ "hash_62b493e13a7a2273", 0);
  var_66c94816813e719a += anglesToForward(owner.angles) * var_99474b73dc3a5eab;
  var_2672c681761eb965 = getdvarint(@ "hash_698613e6c8c52243", 0);
  droneflyheight += var_2672c681761eb965;

  if(isDefined(streakinfo.flyheightoverride)) {
    droneflyheight = streakinfo.flyheightoverride;
  }

  strikedirection = (0, targetlocationinfo.angles, 0);
  flightpath = airstrike::getflightpath(var_66c94816813e719a, strikedirection, dronehalfdistance, heightent, droneflyheight, droneflyspeed, var_ec286788755ec07a, streakinfo.streakname, var_2df14d15022f74fc);
  pathstart = flightpath["startPoint"];
  pathgoal = flightpath["endPoint"];
  droneangles = strikedirection;
  payload_distance = bundle.var_8d7bbc6e3482a8a5 ?? 500;
  autodrone = spawn("script_model", pathstart);
  autodrone setModel(bundle.auto_drone_model ?? "veh9_mil_air_stealth_bomber_mp");
  autodrone.var_e81a9d37e15f2a20 = bundle.var_52c63944a24da97b ?? 500;
  autodrone.var_2afecf61a98a5d37 = bundle.var_a5004bc8de611c58 ?? 512;
  autodrone.var_2b21bd61a9b07d59 = bundle.var_2ba73dfc0c7f0379 ?? 200;
  autodrone.speed = droneflyspeed;
  autodrone.accel = 100;
  autodrone.angles = droneangles;
  autodrone.team = owner.team;
  autodrone.owner = owner;
  owner.var_e73f627a785541a2["auto_drone"] = 0;
  autodrone.streakinfo = streakinfo;
  autodrone.streakname = streakinfo.streakname;
  autodrone.currentdamagestate = 0;
  autodrone.flyheight = droneflyheight;
  autodrone.pers["team"] = autodrone.team;
  autodrone.flightdir = flightpath["directionAngles"];
  autodrone.var_47a3d36f2571b9c7 = droneflyspeed * 17.6;
  autodrone.flightstartpos = pathstart;

  if(isDefined(bundle.var_734cd2aa2fc1b8ff)) {
    var_d9eca545329b9284 = dronehalfdistance * 2 - bundle.var_734cd2aa2fc1b8ff;
    autodrone.var_79e1765e6cb378a2 = pathstart + anglesToForward(autodrone.angles) * var_d9eca545329b9284 * 0.5;
    autodrone.var_18662e6d4135c6d1 = pathgoal - anglesToForward(autodrone.angles) * var_d9eca545329b9284 * 0.5;
  } else {
    autodrone.var_79e1765e6cb378a2 = pathstart + anglesToForward(autodrone.angles) * int(dronehalfdistance * 0.67);
    autodrone.var_18662e6d4135c6d1 = pathgoal - anglesToForward(autodrone.angles) * int(dronehalfdistance * 0.67);
  }

  autodrone.flightendpos = pathgoal;
  autodrone.var_8071667f98fecd4c = length(autodrone.var_79e1765e6cb378a2 - autodrone.var_18662e6d4135c6d1);
  autodrone.flighttime = length(autodrone.flightstartpos - autodrone.flightendpos) / autodrone.var_47a3d36f2571b9c7;
  autodrone.var_bd07f4530bf6de33 = length(autodrone.flightstartpos - autodrone.var_79e1765e6cb378a2) / autodrone.var_47a3d36f2571b9c7;
  autodrone.var_7f467d4dedc462bb = length(autodrone.flightstartpos - autodrone.var_18662e6d4135c6d1) / autodrone.var_47a3d36f2571b9c7;
  autodrone.var_cb4780560be1e374 = bundle.var_8d556b4be610d4ed ?? 3;
  autodrone.var_b75835295fe69f86 = payload_distance / autodrone.var_47a3d36f2571b9c7;
  autodrone.var_453db8d55ecf01d9 = int(autodrone.var_8071667f98fecd4c / payload_distance);

  if(utility::issharedfuncdefined(#"auto_drone", #"attachxrays")) {
    autodrone = [[utility::getsharedfunc(#"auto_drone", #"attachxrays")]](autodrone);
  }

  planedir = vectorNormalize(anglesToForward(autodrone.angles));
  originoffset = (bundle.var_15869b5e2c380579 ?? 0, bundle.var_15869a5e2c380346 ?? 0, bundle.var_1586995e2c380113 ?? 0);
  killcament = spawn("script_model", autodrone.origin - planedir * 1000 + originoffset);
  killcament linkTo(autodrone, "tag_origin");
  autodrone.killcament = killcament;
  autodrone.minimapid = autodrone killstreak_utility::function_99456b220fc6798e(streakinfo.streakname, "hud_icon_minimap_killstreak_drone_auto", bundle, "icon_medium", 1);
  linewidth = bundle.var_dc664158de908ec3 ?? 1000;
  midpos = (autodrone.var_79e1765e6cb378a2 + autodrone.var_18662e6d4135c6d1) / 2;
  minimapent = spawn("script_model", (midpos[0], midpos[1], linewidth));
  minimapent addyaw(vectortoyaw(autodrone.flightendpos - autodrone.flightstartpos));
  minimapent addpitch(16);
  minimapent setotherent(owner);
  autodrone.minimapent = minimapent;
  autodrone.firequeue = [];
  autodrone.firequeue["target_line_left"] = [];
  autodrone.firequeue["target_line_right"] = [];
  autodrone.fireents = [];
  autodrone.fireents["target_line_left"] = [];
  autodrone.fireents["target_line_right"] = [];

  debugtarget = getdvarint(@ "hash_30dee5c8d013379b", 0);

  if(debugtarget) {
    level thread debug_utility::drawline(autodrone.flightstartpos, autodrone.flightendpos, autodrone.flighttime, (1, 1, 1));
    level thread debug_utility::drawsphere(autodrone.flightstartpos, 50, autodrone.flighttime, (1, 0, 0));
    level thread debug_utility::drawsphere(autodrone.flightendpos, 50, autodrone.flighttime, (0, 1, 0));
    level thread debug_utility::drawsphere(autodrone.var_79e1765e6cb378a2, 100, autodrone.flighttime, (0, 1, 1));
    level thread debug_utility::drawsphere(autodrone.var_18662e6d4135c6d1, 100, autodrone.flighttime, (0, 1, 1));
    level thread debug_utility::drawsphere(var_66c94816813e719a, 100, autodrone.flighttime, (1, 0, 1));
    forwarddebug = anglesToForward(autodrone.angles);
    forwarddebugpos = pathstart + forwarddebug * 200;
    level thread debug_utility::drawline(autodrone.flightstartpos, forwarddebugpos, autodrone.flighttime, (1, 0, 0));
  }

  autodrone.var_8d4cddb6fe212150 = targetlocationinfo.location;
  autodrone setscriptablepartstate("contrails", "on", 0);
  autodrone setscriptablepartstate("lights", "on", 0);
  autodrone setscriptablepartstate("approach", "on", 0);
  level.var_225fe53a737ab376[level.var_225fe53a737ab376.size] = autodrone;

  if(utility::issharedfuncdefined(#"spawn", #"addspawninfluencer") && utility::issharedfuncdefined(#"spawn", #"getcodehandlefromscripthandle")) {
    influencer = [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"killstreak_auto_drone", var_66c94816813e719a, autodrone.team, autodrone.owner);
    codeid = [[utility::getsharedfunc(#"spawn", #"getcodehandlefromscripthandle")]](influencer);
    direction = anglesToForward(strikedirection);
    halflength = function_2478f52db476d256(codeid) * 0.5;
    startpoint = var_66c94816813e719a + direction * -1 * halflength;
    spawninfluencersetOrigin(codeid, startpoint);
    function_209b9b14037cef43(codeid, direction);
  }

  return autodrone;
}

function private cleanup(wasdestroyed) {
  self notify(#"hash_fde46dd664d556c2");

  if(isDefined(level.var_fa0d180f4b71bc0e)) {
    thread[[level.var_fa0d180f4b71bc0e]](self.streakinfo);
  }

  self.streakinfo.expiredbydeath = istrue(wasdestroyed);

  if(isDefined(self.owner)) {
    self.owner killstreak_utility::recordkillstreakendstats(self.streakinfo);
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.streakinfo
  });

  if(isDefined(self.fireents)) {
    var_c80d19fa9c9c6398 = self.fireents["<dev string:x24>"].size + self.fireents["<dev string:x35>"].size;
    iprintlnbold("<dev string:x47>" + var_c80d19fa9c9c6398 + "<dev string:x5f>");

    foreach(ent in self.fireents["target_line_left"]) {
      if(isDefined(ent)) {
        ent delete();
      }
    }

    foreach(ent in self.fireents["target_line_right"]) {
      if(isDefined(ent)) {
        ent delete();
      }
    }
  }

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  thread function_462141d248cd38a0(3);

  if(isDefined(self.minimapent)) {
    self.minimapent delete();
  }

  level.var_225fe53a737ab376 = arrayremove(level.var_225fe53a737ab376, self);
  self delete();
}

function private watchgameend() {
  self endon(#"death");
  level waittill(#"game_ended");

  if(self.owner && self.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self.owner[[var_32dbca3143d9c4a5]](self.streakinfo);
    }
  }
}

function private function_9fd3888397277bbc() {
  self endon(#"death");
  self endon(#"hash_fde46dd664d556c2");
  self.owner utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  self.reachedgoal = 1;

  if(isDefined(self.flyfxent)) {
    self.flyfxent delete();
  }

  self setscriptablepartstate("release", "neutral", 0);
  self setscriptablepartstate("contrails", "off", 0);
  self setscriptablepartstate("lights", "off", 0);
  self notify(#"hash_3e2fc3bd2952edca");
  self notify(#"hash_fe360df1ecb78997");
}

function function_f0e58570c2d7b23b(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");
  missiletarget endon(#"death");
  missiletarget endon(#"crashing");
  level endon(#"game_ended");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
        [[utility::getsharedfunc(#"flares", #"reducereserves")]](missiletarget);
      }

      if(utility::issharedfuncdefined(#"flares", #"playfx")) {
        missiletarget thread[[utility::getsharedfunc(#"flares", #"playfx")]]("jet_flares", fxtagoverride);
      }

      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      return;
    }

    waitframe();
  }
}

function private function_a701126c2d2b2503() {
  self endon(#"death");
  level endon(#"game_ended");
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  droneowner = self.owner;
  droneowner endon(#"disconnect");
  var_a229c5f32fed7bef = self.flighttime;
  var_e72ce1c6e05c9902 = self.var_7f467d4dedc462bb;
  var_2807d12f3316a4f8 = var_a229c5f32fed7bef - var_e72ce1c6e05c9902;
  plane = self;
  var_1cc3597535367267 = bundle.var_a7b209edb355ecb2 ?? "ks_auto_drone_mp";
  planestartpos = self.flightstartpos;
  var_aa3618dd78b3981d = self.angles;
  var_9daf341a437915da = 0.05;
  var_9de01f1a43af76e8 = self.var_bd07f4530bf6de33;
  var_9ac627c2a5aa0173 = var_e72ce1c6e05c9902;
  var_4cb38e466d08f81b = var_a229c5f32fed7bef;
  var_df19f52de73ec0ec = self.var_bd07f4530bf6de33 - self.var_cb4780560be1e374 + 3;
  var_df19f52de73ec0ec = max(var_df19f52de73ec0ec, 0);
  self.flyfxent = level airstrike::airstrike_playflyfx(plane, var_1cc3597535367267, planestartpos, var_aa3618dd78b3981d, var_9daf341a437915da, var_9de01f1a43af76e8, var_9ac627c2a5aa0173, var_4cb38e466d08f81b, self.streakinfo);
  self moveTo(self.flightendpos, var_a229c5f32fed7bef);

  if(self.var_cb4780560be1e374 > 0) {
    thread function_c66f3c4ccaa8298e(var_df19f52de73ec0ec);
  }

  wait var_e72ce1c6e05c9902;
  self.isleaving = 1;
  thread function_462141d248cd38a0(3);
  wait var_2807d12f3316a4f8;
  self hide();
  self.reachedgoal = 1;
  self notify(#"hash_3e2fc3bd2952edca");
}

function private function_7831bb597d1668b3() {
  self endon(#"death");
  self endon(#"hash_3e2fc3bd2952edca");
  level endon(#"game_ended");
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");

  while(true) {
    earthquakeadvanced(bundle.var_580057de9daf7acc ?? 0.15, bundle.var_58245bde9dd7fe50 ?? 0.075, bundle.var_582465de9dd8144e ?? 0.0075, bundle.auto_drone_duration ?? 0.05, self.origin, bundle.var_2c83a86ce9075816 ?? 10000, bundle.var_d0245639c2a9a20a ?? 15000, bundle.var_c8a0002369369e78 ?? 50000);
    wait 0.05;
  }
}

function private function_e0793e6ee5c08cbb() {
  self endon(#"death");
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self.var_47c5d136c04a6152 = 0;
  childthread function_9bdf3280559957c6();
  childthread function_bb9eb9e6f01758e3();
  self waittill(#"hash_fe360df1ecb78997");
  hostmigration::function_e4966571d4968fe9(1);

  if(self.var_47c5d136c04a6152 >= 1) {
    killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "auto_drone" + "_hit_target", #"hit");
    return;
  }

  killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "auto_drone" + "_miss_target", #"miss");
}

function private function_9bdf3280559957c6() {
  while(true) {
    self.owner waittill(#"update_rapid_kill_buffered", recentkills, var_95795539e2a8343);

    if(iskillstreakweapon(var_95795539e2a8343)) {
      self.var_47c5d136c04a6152++;
    }
  }
}

function private function_bb9eb9e6f01758e3() {
  while(true) {
    self.owner waittill(#"hash_2bb3f7d48675213e", recentkills, var_bda53394c108f2e);

    if(iskillstreakweapon(var_bda53394c108f2e)) {
      self.var_47c5d136c04a6152++;
    }
  }
}

function private iskillstreakweapon(weaponname) {
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  return isstring(weaponname) && weaponname == (bundle.auto_drone_weapon ?? "auto_drone_proj_mp");
}

function private function_74a247e1592e5c79() {
  self endon(#"death");
  self endon(#"hash_fe360df1ecb78997");
  level endon(#"game_ended");

  if(isDefined(level.var_d8f10f1cfdbaac7e)) {
    thread[[level.var_d8f10f1cfdbaac7e]](self.streakinfo);
  }

  thread function_b8e30897b7f90caf();
  self setscriptablepartstate("approach", "off", 0);

  if(!self.owner.ksempd) {
    attackdelay = self.var_bd07f4530bf6de33;
    wait attackdelay;
    self setscriptablepartstate("control_bomb_deploy", "bomb_open", 1);
    self setscriptablepartstate("flyby", "on", 0);

    if(!self.owner.ksempd) {
      self setscriptablepartstate("release", "active", 0);
      childthread function_a74495081346e793("target_line_left");
      childthread function_a74495081346e793("target_line_right");
      contentoverride = trace::create_contents(0, 1, 1, 1, 0, 1, 0, 0, 0);
      launchside = "none";
      explodeindex = 1;
      launchpos = self.origin - (0, 0, 100);
      launchangles = self.angles;
      planeforward = anglesToForward(launchangles);
      bundle = killstreak::function_85b2d8e857ab4898("auto_drone");

      for(i = 0; i < self.var_453db8d55ecf01d9; i++) {
        for(j = 0; j < 2; j++) {
          if(j == 1) {
            launchside = "target_line_right";
          } else {
            launchside = "target_line_left";
          }

          targetpos = function_fce704d13f6e1abb(launchside, contentoverride, launchpos);

          if(isDefined(bundle.var_60195d2098b79b55)) {
            var_b6d602ed3f1b2aaf = bundle.var_60195d2098b79b55;
            var_c44d367e13554c0d = randomintrange(var_b6d602ed3f1b2aaf * -1, var_b6d602ed3f1b2aaf);
            targetpos += planeforward * var_c44d367e13554c0d;
          }

          if(isDefined(targetpos)) {
            thread function_6264c29f32cc516c(launchside, targetpos, explodeindex);
            explodeindex++;

            if(explodeindex > 25) {
              explodeindex = 1;
            }
          }
        }

        wait self.var_b75835295fe69f86;
        launchpos += anglesToForward(launchangles) * (bundle.var_8d7bbc6e3482a8a5 ?? 500);
      }

      self setscriptablepartstate("release", "neutral", 0);
      function_43f31f99790bc462();
    }

    self setscriptablepartstate("control_bomb_deploy", "bomb_closed", 1);
    self setscriptablepartstate("flyby", "off", 0);
  }

  self notify(#"hash_fe360df1ecb78997");
}

function private function_fce704d13f6e1abb(launchside, contentoverride, launchorigin = self.origin) {
  launchangles = self.angles;
  launchcenter = undefined;
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  target_offset = bundle.var_75edd8aad3c8878a ?? 300;

  switch (launchside) {
    case #"hash_ac43add84a7bdc09":
      launchcenter = launchorigin - anglestoright(launchangles) * target_offset;
      break;
    case #"hash_fedc29c8476c33aa":
      launchcenter = launchorigin + anglestoright(launchangles) * target_offset;
      break;
    default:
      launchcenter = launchorigin;
      break;
  }

  if(isDefined(launchcenter)) {
    launchpos = function_f0d55f18f00a71d8(launchcenter, bundle.var_1324797b9e268a2c ?? 300);
    bombtracestart = launchpos;
    bombtraceend = launchpos - (0, 0, 50000);
    bombtrace = trace::ray_trace(bombtracestart, bombtraceend, undefined, contentoverride);
    bombexplodepos = undefined;

    if(isDefined(bombtrace["position"])) {
      bombexplodepos = bombtrace["position"] + (0, 0, 10);
    }

    return bombexplodepos;
  }
}

function private function_f0d55f18f00a71d8(launchcenter, launchradius) {
  randdist = randomint(launchradius);
  randangle = randomint(360);
  x = launchcenter[0] + randdist * cos(randangle);
  y = launchcenter[1] + randdist * sin(randangle);
  z = launchcenter[2];
  point = (x, y, z);
  return point;
}

function private function_6264c29f32cc516c(launchside, targetlocation, explodeindex) {
  function_fcaa40d9a4dfa68b(launchside, explodeindex, targetlocation, 1, 3);
}

function private function_fcaa40d9a4dfa68b(firetype, fireindex, firelocation, fireduration, startdelayoffset = 0) {
  var_42ee4adf490ef37c = spawnStruct();
  var_42ee4adf490ef37c.scriptablepart = "explode_" + fireindex;
  var_42ee4adf490ef37c.location = firelocation;
  var_42ee4adf490ef37c.duration = fireduration;
  var_42ee4adf490ef37c.starttime = gettime() + startdelayoffset * 1000;
  self.firequeue[firetype][self.firequeue[firetype].size] = var_42ee4adf490ef37c;
}

function private function_a74495081346e793(firetype) {
  for(currentindex = 0; true; currentindex++) {
    if(self.firequeue[firetype].size < currentindex + 1) {
      waitframe();
      continue;
    }

    fireinfo = self.firequeue[firetype][currentindex];
    firepart = fireinfo.scriptablepart;
    firelocation = fireinfo.location;
    fireduration = fireinfo.duration;
    firestarttime = fireinfo.starttime;

    while(gettime() < firestarttime) {
      waitframe();
    }

    fireent = function_a701d167a901b81b(firetype);

    if(!isDefined(fireent)) {
      iprintlnbold("<dev string:x6c>" + firetype + "<dev string:xa9>");

      waitframe();
      continue;
    }

    fireent.inuse = 1;
    fireent.origin = firelocation;

    debugtarget = getdvarint(@ "hash_30dee5c8d013379b", 0);

    if(debugtarget) {
      level thread debug_utility::drawsphere(fireent.origin, 25, self.flighttime, (0, 1, 0));
      level thread debug_utility::drawsphere(fireent.origin, 400, self.flighttime, (1, 0, 0));
    }

    waitframe();
    fireent childthread function_2e366be5fc706fe5(firepart, fireduration, self);
  }
}

function private function_c66f3c4ccaa8298e(timedelay) {
  if(timedelay < 0) {
    return;
  }

  wait timedelay;
  setomnvar("ui_auto_drone_ent", self.minimapent);
}

function private function_462141d248cd38a0(timedelay) {
  if(timedelay < 0) {
    return;
  }

  wait timedelay;
  setomnvar("ui_auto_drone_ent", undefined);
}

function private function_2e366be5fc706fe5(scriptablepart, fireduration, autodrone) {
  self setscriptablepartstate(scriptablepart, "active", 0);
  autodrone radiusdamage(self.origin, autodrone.var_e81a9d37e15f2a20, autodrone.var_2afecf61a98a5d37, autodrone.var_2b21bd61a9b07d59, autodrone.owner, "MOD_EXPLOSIVE", self.weapon_name);
  wait fireduration;

  if(isDefined(level.var_845fe19bc9ff4b8e)) {
    thread[[level.var_845fe19bc9ff4b8e]](self.streakinfo, self.origin, 0);
  }

  self setscriptablepartstate(scriptablepart, "neutral", 0);
  self.inuse = 0;
}

function private function_b8e30897b7f90caf() {
  level endon(#"game_ended");
  self waittill(#"hash_fe360df1ecb78997");
  self setscriptablepartstate("flyout", "on", 0);

  while(true) {
    if(self.reachedgoal) {
      break;
    }

    waitframe();
  }

  self setscriptablepartstate("flyout", "off", 0);
  cleanup();
}

function private function_43f31f99790bc462() {
  level endon(#"game_ended");
  var_7425b73b06a91091 = 1;

  while(true) {
    var_7425b73b06a91091 = 1;

    foreach(var_eacedda35a66cf7b in self.fireents) {
      foreach(fireent in var_eacedda35a66cf7b) {
        if(fireent.inuse) {
          var_7425b73b06a91091 = 0;
          break;
        }
      }

      if(!var_7425b73b06a91091) {
        break;
      }
    }

    if(!var_7425b73b06a91091) {
      waitframe();
      continue;
    }

    break;
  }
}

function private function_a701d167a901b81b(firetype) {
  if(!isDefined(self.owner)) {
    return;
  }

  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  fireent = undefined;
  firemodel = bundle.var_a7b209edb355ecb2 ?? "ks_auto_drone_target_mp";

  if(self.fireents[firetype].size == 0) {
    fireent = function_dd9d53116d1bf55b(firetype, firemodel);
  } else {
    entlist = self.fireents[firetype];

    foreach(ent in entlist) {
      if(!ent.inuse) {
        fireent = ent;
        break;
      }
    }

    if(!isDefined(fireent) && entlist.size < 11) {
      fireent = function_dd9d53116d1bf55b(firetype, firemodel);
    }
  }

  return fireent;
}

function private function_dd9d53116d1bf55b(firetype, firemodel) {
  bundle = killstreak::function_85b2d8e857ab4898("auto_drone");
  fireent = spawn("script_model", self.origin);
  fireent.inuse = 0;
  fireent.streakinfo = self.streakinfo;
  fireent.weapon_name = bundle.auto_drone_weapon ?? "auto_drone_proj_mp";
  fireent setModel(firemodel);
  fireent dontinterpolate();
  fireent setentityowner(self.owner);
  self.fireents[firetype][self.fireents[firetype].size] = fireent;
  return fireent;
}