/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\chopper_gunner.gsc
*****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\vehicle_tracking;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\hostmigration;
#using scripts\mp\outofbounds;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\debug_utility;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\shellshock_utility;
#using scripts\mp\utility\weapon_utility;

#namespace chopper_gunner;

function init() {
  if(utility::issharedfuncdefined(#"chopper_gunner", #"init")) {
    [[utility::getsharedfunc(#"chopper_gunner", #"init")]]();
  }

  setdevdvarifuninitialized(@ "hash_5053673c4770b74", 0);
  setdevdvarifuninitialized(@ "hash_f3fcf3899fa2e1b0", 0);
  setdevdvarifuninitialized(@ "hash_a34a2f5a7d33e3bb", 0);
  setdevdvarifuninitialized(@ "hash_804b68f93e7911ba", 1);
  setdevdvarifuninitialized(@ "hash_6dcbef72bd1fd758", 0);
  setdevdvarifuninitialized(@ "hash_c1fa04efebbe3e6b", -1);

  level function_3283e1ed784c01f9();
  level function_a66b4a639a085b1f();
  level function_41a66c1a8f66e746();
  level function_c93ef3ff9a64543();
  level function_cdae43ff9f4ef82();
  level function_39aa94c66ebe8b75();
  utility::registersharedfunc(#"chopper_gunner", #"dronegun_emp", &function_3964e2cd04789498);
}

function function_3283e1ed784c01f9() {
  level.choppergunners = [];
  level.heli_pilot_mesh = game_utility::getlocaleent("heli_pilot_mesh");

  if(isDefined(level.heli_pilot_mesh)) {
    level.heli_pilot_mesh hide();
  }

  if(level.mapname == "mp_embassy") {
    level.heli_structs_entrances[2] = undefined;

    if(isint(2)) {
      function_cdc669dbc8ea2101(level.heli_structs_entrances);
    }
  }

  level.incomingallchoppergunners = 0;

  foreach(teamname in level.teamnamelist) {
    level.incomingchoppergunners[teamname] = 0;
  }

  if(!isDefined(level.var_8564f62cdf263f2a)) {
    level.var_8564f62cdf263f2a = spawnStruct();
  }

  if(!isDefined(level.var_8564f62cdf263f2a.streak_name)) {
    level.var_8564f62cdf263f2a.streak_name = "chopper_gunner";
  }

  if(!isDefined(level.var_8564f62cdf263f2a.var_197c4dba64594810)) {
    level.var_8564f62cdf263f2a.var_197c4dba64594810 = 6;
  }

  bundle = level.streakglobals.streakbundles[level.var_8564f62cdf263f2a.streak_name];
  level.var_8564f62cdf263f2a.bundle = bundle;
  level.var_8564f62cdf263f2a.var_69a5ea14a318570 = bundle.deployweaponname ?? "ks_remote_device_mp";
  level.var_8564f62cdf263f2a.var_eb337d21e7025f01 = bundle.var_38fdef69368013bf ?? 1;
  killstreak_utility::registervisibilityomnvarforkillstreak(level.var_8564f62cdf263f2a.streak_name, "on", level.var_8564f62cdf263f2a.var_197c4dba64594810);
}

function function_a66b4a639a085b1f() {
  val::group_register("chopperGunnerUse", ["killstreaks", "allow_movement", "fire", "weapon_switch", "melee", "usability", "shellshock", "allow_jump", "offhand_weapons"]);
}

function function_41a66c1a8f66e746() {
  level choppergunner_pilotanims();
  level choppergunner_vehicleanims();
}

function function_c93ef3ff9a64543() {
  streak_name = level.var_8564f62cdf263f2a.streak_name;
  game["dialog"][streak_name + "_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"][streak_name + "_leave"] = "killstreak_remote_operator" + "_leave";
  game["dialog"][streak_name + "_engage"] = "killstreak_remote_operator" + "_engage";
  game["dialog"][streak_name + "_random_radio"] = "killstreak_remote_operator" + "_radio_chatter";
  game["dialog"][streak_name + "_attack_single"] = "killstreak_remote_operator" + "_target_attack_single";
  game["dialog"][streak_name + "_attack_multi"] = "killstreak_remote_operator" + "_target_attack_multi";
  game["dialog"][streak_name + "_flares"] = "killstreak_remote_operator" + "_flare_release";
  game["dialog"][streak_name + "_light_damage"] = "killstreak_remote_operator" + "_light_damage";
  game["dialog"][streak_name + "_med_damage"] = "killstreak_remote_operator" + "_med_damage";
  game["dialog"][streak_name + "_heavy_damage"] = "killstreak_remote_operator" + "_heavy_damage";
  game["dialog"][streak_name + "_killconf_single"] = "killstreak_remote_operator" + "_confirm_kill_single";
  game["dialog"][streak_name + "_killconf_multi"] = "killstreak_remote_operator" + "_confirm_kill_multi";
  game["dialog"][streak_name + "_killconf_missile"] = "killstreak_remote_operator" + "_confirm_kill_missile";
  game["dialog"][streak_name + "_lockedon"] = "killstreak_remote_operator" + "_missile_lock_warning";
  game["dialog"][streak_name + "_reattack"] = "killstreak_remote_operator" + "_reattack";
  game["dialog"][streak_name + "_crash"] = "killstreak_remote_operator" + "_crash";
}

function function_cdae43ff9f4ef82() {}

function function_39aa94c66ebe8b75() {
  bundle = level.streakglobals.streakbundles[level.var_8564f62cdf263f2a.streak_name];

  if(isDefined(bundle.var_673e7e05312bed70)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_673e7e05312bed70);
  }

  if(isDefined(bundle.var_6b520631d06d0eb6)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_6b520631d06d0eb6);
  }

  if(isDefined(level.choppervisionset)) {
    killstreak_shared::function_28d986de72ce85f8(level.choppervisionset);
  }

  if(bundle.var_4ed121bccb3ee0a7 != "") {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_4ed121bccb3ee0a7 ?? "chopper_color_mp");
  }
}

function private function_155e941d6c04bc46() {
  bundle = level.streakglobals.streakbundles[level.var_8564f62cdf263f2a.streak_name];
  fullscreenfxparams = {
    #visionset: bundle.var_673e7e05312bed70 ?? level.choppervisionset, #postfxbundlename: bundle.var_65e1322ab9fbe786
  };
  self[[level.sharedfuncs[#"fullscreenfx"][#"hash_d6d2b1e7868b8f30"]]](fullscreenfxparams);
}

function private function_6eb46f15d49c54aa() {
  bundle = level.streakglobals.streakbundles[level.var_8564f62cdf263f2a.streak_name];
  fullscreenfxparams = {
    #visionset: bundle.var_6b520631d06d0eb6 ?? level.choppervisionset, #postfxbundlename: bundle.var_bb47001b41f0c291
  };
  self[[level.sharedfuncs[#"fullscreenfx"][#"hash_d6d2b1e7868b8f30"]]](fullscreenfxparams);
}

function private function_3fd6c39596383083(var_effab7a63f64cd3d) {
  self[[level.sharedfuncs[#"fullscreenfx"][#"hash_fd9af8d6ec7cc6fb"]]]({
    #postfxbundlename: var_effab7a63f64cd3d
  });
}

#using_animtree("script_model");

function choppergunner_pilotanims() {
  level.scr_animtree["ks_chopper_gunner_pilot"] = #animtree;
  level.scr_anim["ks_chopper_gunner_pilot"]["pilot_intro"] = % iw9_mp_ks_ahotel64_intro_player;
  level.scr_anim["ks_chopper_gunner_pilot"]["pilot_missile_crash"] = % iw9_mp_ks_ahotel64_crash_player;
  level.scr_anim["ks_chopper_gunner_pilot"]["pilot_shot_crash"] = % iw9_mp_ks_ahotel64_shot_player;
}

#using_animtree("mp_vehicles_always_loaded");

function choppergunner_vehicleanims() {
  level.scr_animtree["ks_chopper_gunner_vehicle_camera"] = #animtree;
  level.scr_anim["ks_chopper_gunner_vehicle_camera"]["vehicle_intro"] = % iw9_mp_ks_ahotel64_intro_heli;
}

function weapongivenchoppergunner(streakinfo) {
  return true;
}

function tryusechoppergunner() {
  streakinfo = killstreak_utility::createstreakinfo(level.var_8564f62cdf263f2a.streak_name, self);
  return tryusechoppergunnerfromstruct(streakinfo);
}

function tryusechoppergunnerfromstruct(streakinfo) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"using_remote");
  var_87fc2c034785a46c = function_439ef9fd679fbe1f(streakinfo);

  if(!var_87fc2c034785a46c) {
    if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
      [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]]();
    }

    vehicle_tracking::function_4f76f5b4541acef1();
    return false;
  }

  if(streakinfo.var_5f6323f481451013) {
    val::set("chopperGunner", "ads", 0);
  }

  var_6e519cf217378eb1 = function_a37ba1bdee56c596(streakinfo);
  level.incomingallchoppergunners--;

  if(game_utility::islargemap() && level.teambased) {
    level.incomingchoppergunners[self.team]--;
  }

  if(!var_6e519cf217378eb1) {
    val::reset_all("chopperGunner");

    if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
      [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]]();
    }

    vehicle_tracking::function_4f76f5b4541acef1();
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  if(utility::issharedfuncdefined(#"game", #"disable_backpack_inventory")) {
    self[[utility::getsharedfunc(#"game", #"disable_backpack_inventory")]](1);
  }

  thirdperson = 0;

  thirdperson = getdvarint(@ "hash_5053673c4770b74", 0);

  if(thirdperson) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  }

  choppergunner = startchoppergunnerintro(self, streakinfo, thirdperson);
  self prestreamasset("entity", choppergunner, 1000);

  if(level.killstreak_emp_initialized) {
    choppergunner.ksempapplycallback = &choppergunner_empapplied;
  }

  vehicle_tracking::function_4f76f5b4541acef1();

  if(!isDefined(choppergunner)) {
    if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
      [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]]();
    }

    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"logkillstreakevent")) {
    self[[utility::getsharedfunc(#"killstreak", #"logkillstreakevent")]]("chopper_gunner", self.origin);
  }

  var_7478b2ef0fec03b1 = streakinfo.bundle.usedsplashref;

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]](var_7478b2ef0fec03b1, self);
  }

  choppergunner thread function_75689d621768771(self, thirdperson);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_c37713377413111f")) {
    choppergunner[[utility::getsharedfunc(#"killstreak", #"hash_c37713377413111f")]]();
  }

  choppergunner function_620ea4f7a46db56a();
  return true;
}

function function_439ef9fd679fbe1f(streakinfo) {
  if(utility::issharedfuncdefined(#"vehicle", #"incrementfauxvehiclecount")) {
    [[utility::getsharedfunc(#"vehicle", #"incrementfauxvehiclecount")]]();
  }

  if(!vehicle_tracking::reserve_vehicle()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/too_many_vehicles");
    }

    return false;
  }

  var_766d9694d6cd52f7 = 1;

  if(utility::issharedfuncdefined(#"killstreak", #"currentactivevehiclecount") && utility::issharedfuncdefined(#"killstreak", #"maxvehiclesallowed")) {
    if([[utility::getsharedfunc(#"killstreak", #"currentactivevehiclecount")]]() >= [[utility::getsharedfunc(#"killstreak", #"maxvehiclesallowed")]]() || level.fauxvehiclecount + var_766d9694d6cd52f7 >= [[utility::getsharedfunc(#"killstreak", #"maxvehiclesallowed")]]()) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/too_many_vehicles");
      }

      return false;
    }
  }

  level.incomingallchoppergunners++;
  var_831582ca4552dceb = 1;

  if(game_utility::islargemap()) {
    var_831582ca4552dceb = 2;
  }

  if(level.choppergunners.size >= var_831582ca4552dceb || level.choppergunners.size + level.incomingallchoppergunners > var_831582ca4552dceb) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/air_space_too_crowded");
    }

    level.incomingallchoppergunners--;
    return false;
  }

  if(game_utility::islargemap() && level.teambased) {
    var_5e219028e700ef20 = 1;
    level.incomingchoppergunners[self.team]++;

    if(killstreak_utility::getnumactivekillstreakperteam(self.team, level.choppergunners) + level.incomingchoppergunners[self.team] > var_5e219028e700ef20) {
      level.incomingallchoppergunners--;
      level.incomingchoppergunners[self.team]--;

      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/max_friendly_chopper_gunner");
      }

      return false;
    }
  }

  if(level.gameended) {
    return false;
  }

  return true;
}

function function_a37ba1bdee56c596(streakinfo) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(!streakinfo.var_5f6323f481451013) {
    deployweaponname = level.var_8564f62cdf263f2a.var_69a5ea14a318570;
    deployresult = killstreakdeploy::streakdeploy_doweapontabletdeploy(streakinfo, &weapongivenchoppergunner, undefined, undefined, undefined, deployweaponname);

    if(!deployresult) {
      return false;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  return true;
}

function startchoppergunnerintro(owner, streakinfo, thirdperson) {
  bundle = streakinfo.bundle;
  owner disablephysicaldepthoffieldscripting();
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightoffset = (0, 0, 0);

  if(isDefined(heightent) && !game_utility::islargemap()) {
    heightoffset = (0, 0, heightent.origin[2] - 1000);

    if(heightoffset[2] > 4000) {
      setglobalsoundcontext("airstrikeheight", "high");
    } else if(heightoffset[2] > 3000) {
      setglobalsoundcontext("airstrikeheight", "medium");
    }
  } else {
    heightoffset = (0, 0, 2000);
  }

  var_526fa115c3fc4688 = getdvarint(@ "hash_f3fcf3899fa2e1b0", 0);
  heightoffset += (0, 0, var_526fa115c3fc4688);

  pathgoal = (owner.origin + anglesToForward(owner.angles) * 2000) * (1, 1, 0);
  pathgoal += heightoffset;
  angles = owner.angles;

  if(level.heli_structs_entrances.size > 0) {
    var_53eeea462a8fe959 = randomint(level.heli_structs_entrances.size);

    if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_2ebe6213013cff11")) {
      var_53eeea462a8fe959 = level utility::callsharedfunc(#"chopper_gunner", #"hash_2ebe6213013cff11", owner.origin);
    }

    debugindex = getdvarint(@ "hash_c1fa04efebbe3e6b", -1);

    if(debugindex != -1) {
      var_53eeea462a8fe959 = debugindex;
    }

    entrancestruct = level.heli_structs_entrances[var_53eeea462a8fe959];

    if(utility::issharedfuncdefined(#"chopper_gunner", #"findtargetstruct")) {
      goalstruct = [[utility::getsharedfunc(#"chopper_gunner", #"findtargetstruct")]](entrancestruct.script_linkto, level.heli_structs_goals);

      if(isDefined(goalstruct)) {
        newheightoffset = level.var_8564f62cdf263f2a.bundle.var_1f6bb13385e47617 ?? 200;
        heightoffset = function_fecaeb63c3696c82((0, 0, goalstruct.origin[2] + newheightoffset));

        var_526fa115c3fc4688 = getdvarint(@ "hash_f3fcf3899fa2e1b0", 0);
        heightoffset += (0, 0, var_526fa115c3fc4688);

        var_ef058b074a4eda1d = entrancestruct.origin * (1, 1, 0) + heightoffset;
        var_78591ed6a66cbafe = goalstruct.origin * (1, 1, 0) + heightoffset;
        entranceforward = vectorNormalize(var_78591ed6a66cbafe - var_ef058b074a4eda1d);
        pathgoal = var_78591ed6a66cbafe + entranceforward * 500;
        angles = vectortoangles(entranceforward);

        level thread debug_utility::drawsphere(var_ef058b074a4eda1d, 20, 60, (1, 0, 0));
        level thread debug_utility::drawline(var_ef058b074a4eda1d, var_78591ed6a66cbafe, 60, (1, 1, 1));
        level thread debug_utility::drawsphere(var_78591ed6a66cbafe, 20, 60, (0, 1, 0));
      } else {
        owner iprintlnbold("<dev string:x24>" + entrancestruct.script_linkto + "<dev string:x34>");
      }
    }
  } else if(owner.infinite_chopper && level.script == "cp_so_aniyah") {
    if(level.players.size > 1) {
      ground_players = arrayremove(level.players, owner);
    } else {
      ground_players = level.players;
    }

    selected_player = utility::array_random(ground_players);
    selected_player_pos = (selected_player.origin[0], selected_player.origin[1], 1750);

    while(level.objective_locations.size == 0) {
      waitframe();
    }

    closest_objective = function_47c86977a18df38b(level.objective_locations, selected_player_pos);
    closest_objective_pos = (closest_objective.origin[0], closest_objective.origin[1], 1750);
    var_74a507c2b3eae207 = vectorNormalize(selected_player_pos - closest_objective_pos);
    pathgoal = closest_objective_pos - var_74a507c2b3eae207 * 1000;
    angles = vectortoangles(var_74a507c2b3eae207);
  } else if(isDefined(streakinfo.var_85efcf1c5b41189b)) {
    entranceinfo = [[streakinfo.var_85efcf1c5b41189b]](owner);
    pathgoal = entranceinfo.pathgoal;
    angles = entranceinfo.angles;
  } else {
    owner iprintlnbold("Level is missing heli structs, please set them up!");
    heightoffset = function_fecaeb63c3696c82(heightoffset);
    pathgoal = pathgoal * (1, 1, 0) + heightoffset;
  }

  if(isDefined(level.sharedfuncs[#"chopper_gunner"][#"playintro"])) {
    var_564761d3ad4cbf81 = utility::callsharedfunc(#"chopper_gunner", #"playintro", pathgoal, angles, bundle);
    owner function_6eb46f15d49c54aa();
  }

  var_f44bfe1ba4c8e282 = "veh_apache_mp_phys";
  var_71b6d3ea2af2208b = "veh9_mil_air_heli_ahotel64_mp";

  if(getdvarint(@ "hash_f9d055c32419e2f2", 0) > 0 || owner.infinite_chopper && level.script == "cp_so_aniyah") {
    var_f44bfe1ba4c8e282 = "veh_apache_cp_so_aniyah";
  }

  choppergunner = function_1b78ca2e1a266d39(thirdperson, streakinfo, var_564761d3ad4cbf81, angles, var_f44bfe1ba4c8e282, var_71b6d3ea2af2208b);

  if(!isDefined(choppergunner)) {
    return;
  }

  choppergunner vehphys_forcekeyframedmotion();
  choppergunner function_d2b8ee2e1275daaf(1);
  level thread killstreak_utility::function_6348c97b79ee8a08(choppergunner, owner, &choppergunner_explode);
  modifiedlifetime = 45;

  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);

  if(var_ae24eaad32921ae2) {
    modifiedlifetime = 9999;
  }

  choppergunner.speed = 100;
  choppergunner.accel = 50;
  choppergunner.lifetime = modifiedlifetime;
  choppergunner.team = owner.team;
  choppergunner.owner = owner;
  choppergunner.owner.vehicle = choppergunner;
  choppergunner.angles = angles;
  choppergunner.streakinfo = streakinfo;
  choppergunner.streakname = streakinfo.streakname;
  choppergunner.flaresreservecount = 1;
  choppergunner.pathgoal = pathgoal;
  choppergunner.missilesleft = getdvarint(@ "hash_52bf6045193decbf", 8);
  choppergunner.animname = "ks_chopper_gunner_vehicle_camera";
  choppergunner.infinite_chopper = istrue(owner.infinite_chopper);
  choppergunner.ispiloted = 1;
  choppergunner.heightoffset = heightoffset;
  choppergunner.var_4d91de78824da316 = streakinfo.bundle.var_87e70486c3d654f6;
  outofbounds::registerentforoob(choppergunner, "killstreak");
  utility::registersharedfunc(bundle.var_dcdf13c9876edf1b, #"interactswithoobtrigger", &function_e4a3e1b8ed7b4b26);
  utility::registersharedfunc(bundle.var_dcdf13c9876edf1b, #"hash_3365a912c11d2ba0", &function_f0c10f3224c0381e);
  choppergunner.var_bdc51be80cbeef82 = bundle.var_bdc51be80cbeef82;
  choppergunner.killcament = spawn("script_model", choppergunner gettagorigin(choppergunner tagexists(#"tag_camera_turret") ? #"tag_camera_turret" : #"tag_origin"));
  originoffset = (bundle.var_15869b5e2c380579 ?? 0, bundle.var_15869a5e2c380346 ?? 0, bundle.var_1586995e2c380113 ?? 0);
  choppergunner.killcament linkTo(choppergunner, "tag_origin", originoffset, (0, 0, 0));
  choppergunner.interiorlighting = owner function_47f7381f126f7ff2("chopper_interior_probe");
  choppergunner setvehicleteam(choppergunner.team);

  if(utility::issharedfuncdefined(#"chopper_gunner", #"attachxrays")) {
    choppergunner = [[utility::getsharedfunc(#"chopper_gunner", #"attachxrays")]](choppergunner);
  }

  choppergunner thread choppergunner_watchintrodisown("disconnect", streakinfo);
  choppergunner thread choppergunner_watchintrodisown("joined_team", streakinfo);
  choppergunner thread choppergunner_watchintrodisown("joined_spectator", streakinfo);
  choppergunner thread choppergunner_watchintrodisown("player_fatal_death", streakinfo);
  maxhealth = choppergunner.health;

  if(level.istacops) {
    maxhealth = 1000;
  }

  choppergunner.health = maxhealth;
  choppergunner.maxhealth = maxhealth;
  choppergunner.currenthealth = maxhealth;
  choppergunner sentientpoolmanager::registersentient("Killstreak_Air", owner);
  choppergunner choppergunner_setupdamagefunctionality(streakinfo.streakname);
  level.choppergunners[level.choppergunners.size] = choppergunner;

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    choppergunner[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", owner, 0, 1, 100);
  }

  if(!choppergunner.var_17e473e12ced7138) {
    choppergunner setmaxpitchroll(15, 15);
    choppergunner sethoverparams(50, 5, 2.5);
    choppergunner setturningability(1);
    choppergunner setyawspeed(500, 100, 25, 0.5);
    choppergunner setneargoalnotifydist(5000);
  }

  choppergunner setotherent(owner);
  choppergunner setCanDamage(1);
  choppergunner function_3e34a839013adf4c(choppergunner.speed, choppergunner.accel);
  choppergunner setscriptablepartstate("blinking_lights", "on", 0);
  choppergunner setscriptablepartstate("interior_light", "off", 0);
  choppergunner setscriptablepartstate("engine", "on", 0);
  choppergunner setscriptablepartstate(#"thrusters", #"dynamic", 0);

  choppergunner thread function_3e61d70aeabde5b3();

  if(choppergunner.var_c8a15f1bbaf32456) {
    choppergunner.turret = choppergunner;
    var_8a9b17e7cd21a2e6 = "tag_origin";
  } else {
    turretmodel = "veh9_mil_air_heli_ahotel64_turret";
    turret_ref = function_3f99f2b5945fed8f();
    choppergunner.turret = spawnturret("misc_turret", choppergunner gettagorigin("tag_turret"), turret_ref);
    choppergunner.turret setModel(turretmodel);
    choppergunner.turret.owner = owner;
    choppergunner.turret.team = owner.team;
    choppergunner.turret.angles = choppergunner.angles;
    choppergunner.turret.streakinfo = streakinfo;
    choppergunner.turret linkTo(choppergunner, "tag_turret");
    choppergunner.turret setturretteam(owner.team);
    choppergunner.turret setturretmodechangewait(0);
    choppergunner.turret setmode("manual");
    choppergunner.turret setotherent(owner);
    choppergunner.turret setdefaultdroppitch(45);
    var_8a9b17e7cd21a2e6 = "ks_chopper_gunner_turret_mp";
  }

  var_864c0a052449055 = choppergunner.tags.var_795c9a23417e649c ?? "tag_gun_l";
  choppergunner.mpod1 = spawn("script_model", choppergunner gettagorigin(var_864c0a052449055));
  choppergunner.mpod1 setModel(var_8a9b17e7cd21a2e6);
  choppergunner.mpod1.angles = choppergunner.angles;
  choppergunner.mpod1.owner = choppergunner.owner;
  choppergunner.mpod1.team = choppergunner.team;
  choppergunner.mpod1 linkTo(choppergunner, var_864c0a052449055);
  choppergunner.mpod1 setentityowner(owner);
  choppergunner.mpod1 setotherent(owner);
  var_c967ceb2bcc437ea = choppergunner.tags.var_bf973a4d1cadadc9 ?? "tag_gun_r";
  choppergunner.mpod2 = spawn("script_model", choppergunner gettagorigin(var_c967ceb2bcc437ea));
  choppergunner.mpod2 setModel(var_8a9b17e7cd21a2e6);
  choppergunner.mpod2.angles = choppergunner.angles;
  choppergunner.mpod2.owner = choppergunner.owner;
  choppergunner.mpod2.team = choppergunner.team;
  choppergunner.mpod2 linkTo(choppergunner, var_c967ceb2bcc437ea);
  choppergunner.mpod2 setentityowner(owner);
  choppergunner.mpod2 setotherent(owner);
  var_990a640b7547ae9 = bundle.var_548a479154607cd5;

  if(player_utility::getplayersuperfaction(owner) == 1) {
    var_990a640b7547ae9 = bundle.var_aac0f26b365dbc27;
  }

  if(var_990a640b7547ae9) {
    choppergunner.pilot = spawn("script_model", choppergunner gettagorigin("tag_origin"));
    choppergunner.pilot setModel(var_990a640b7547ae9);
    choppergunner.pilot.angles = choppergunner.angles;
    choppergunner.pilot linkTo(choppergunner, "tag_origin");
    choppergunner.pilot.animname = "ks_chopper_gunner_pilot";
    choppergunner.pilot animation::setanimtree();
  }

  level notify(#"hash_c320dc67f539ecc1", choppergunner);
  self notify(#"hash_adcfba2d214669b6");

  if(!thirdperson) {
    shellshock_utility_cpmp::_stopshellshock();
    self.restoreangles = self getplayerangles();
    val::group_set("chopperGunnerUse", 0);

    self setcinematicmotionoverride("player_chopper_gunner_ride_mp");
    thread killstreak_utility::function_785239235d790099("80_instant_noscale", 1);
    self setclientomnvar("ui_apache_screens_state", 1);

    if(choppergunner.var_77f78ab4bb4f422c && choppergunner.pilot) {
      self cameralinkTo(choppergunner.pilot, "tag_camera", 1, 1);
    }

    self painvisionoff();
    killstreak_shared::killstreak_savenvgstate();
    choppergunner playsoundtoplayer("mp_killstreak_apache_transition_lr", self);
  }

  killstreak_utility::playkillstreaktacomdialog(choppergunner.streakinfo, streakinfo.streakname + "_use", #"use", 1, undefined, "pilot");
  var_9b493d9de01b76af = utility::get_notetrack_time(level.scr_anim["ks_chopper_gunner_pilot"]["pilot_intro"], "camera_zoom");
  var_35df31df1f9922a3 = getanimlength(level.scr_anim["ks_chopper_gunner_vehicle_camera"]["vehicle_intro"]);
  choppergunner.var_7b78317bb6edb22e = var_35df31df1f9922a3 - var_9b493d9de01b76af;

  if(isDefined(level.sharedfuncs[#"chopper_gunner"][#"playintro"])) {
    choppergunner.var_7b78317bb6edb22e = 0;
  } else {
    choppergunner thread function_e4e8ed8e95386f4e(thirdperson, var_35df31df1f9922a3);
    choppergunner thread animation::anim_single_solo(choppergunner, "vehicle_intro");
    var_45e172a5ebca97fa = choppergunner.tags.var_12165e3fbfa977db ?? "body_animate_jnt";

    if(choppergunner.pilot) {
      choppergunner thread animation::anim_single_solo(choppergunner.pilot, "pilot_intro", var_45e172a5ebca97fa);
    }

    choppergunner function_e80653b547ad109d(choppergunner.interiorlighting);
    choppergunner choppergunner_startfadetransition(var_9b493d9de01b76af, thirdperson, 0.1);
    choppergunner function_2e3c300f4927b3d0(choppergunner.interiorlighting);
  }

  if(!isDefined(choppergunner) || choppergunner.isexploding) {
    return;
  }

  choppergunner notify(#"start_chopper_use");
  return choppergunner;
}

function function_f0c10f3224c0381e() {
  self notify(#"hash_8b2bd9da0e884a07");
}

function function_e4a3e1b8ed7b4b26(trigger, vehicle) {
  if(trigger.targetname != "VTOL_OutOfBounds") {
    return false;
  }

  return true;
}

function choppergunner_setupdamagefunctionality(streakname) {
  killstreakvehicle = self;
  scorepopup = "destroyed_" + streakname;
  vodestroyed = undefined;
  destroyedsplash = "callout_destroyed_" + streakname;
  var_c96bcef6709d6df1 = &function_59e7a04161418b9b;
  var_d188942a41771ea1 = &function_dcfbafd2c23e0b9d;
  premoddamagecallback = &function_7507f1d05603b147;
  postmoddamagecallback = &function_81ad606a10168ec2;
  deathcallback = &choppergunner_handledeathdamage;
  killstreak_utility::killstreak_setupvehicledamagefunctionality(streakname, killstreakvehicle, scorepopup, vodestroyed, destroyedsplash, var_c96bcef6709d6df1, var_d188942a41771ea1, premoddamagecallback, postmoddamagecallback, deathcallback);
  vehicle_tracking::register_instance(self, self.owner, self.owner.team);
  killstreak_utility::function_b555369eba6b0252(1, 1500, &function_42794ce52e6f954d);
  killstreak_utility::function_b555369eba6b0252(2, 1000, &function_353597c52f63292e);
  killstreak_utility::function_b555369eba6b0252(3, 500, &function_dc420b2e60aa0c0c);
}

function function_59e7a04161418b9b(streakname) {
  vehicle_damage::set_vehicle_hit_damage_data(streakname, 12);
}

function function_dcfbafd2c23e0b9d(streakname) {
  weaponname = "thermite_bolt_mp";
  weaponhitsperattack = 1;
  var_ffcfe5819a7a67f1 = 30;

  if(utility::issharedfuncdefined(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")) {
    [[utility::getsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")]](weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, streakname);
  }

  weaponname = "thermite_xmike109_mp";
  weaponhitsperattack = 1;
  var_ffcfe5819a7a67f1 = 80;

  if(utility::issharedfuncdefined(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")) {
    [[utility::getsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")]](weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, streakname);
  }

  weaponname = "semtex_bolt_mp";
  weaponhitsperattack = 1;
  var_ffcfe5819a7a67f1 = 11;

  if(utility::issharedfuncdefined(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")) {
    [[utility::getsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")]](weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, streakname);
  }

  weaponname = "semtex_xmike109_mp";
  weaponhitsperattack = 1;
  var_ffcfe5819a7a67f1 = 18;

  if(utility::issharedfuncdefined(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")) {
    [[utility::getsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")]](weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, streakname);
  }
}

function choppergunner_watchintrodisown(exitaction, streakinfo) {
  chopperowner = self.owner;
  self endon(#"death");
  self endon(#"exit_chopper_intro");
  self endon(#"start_chopper_use");
  level endon(#"game_ended");
  chopperowner waittill(exitaction);

  if(exitaction == "disconnect") {
    level.incomingallchoppergunners--;

    if(game_utility::islargemap() && level.teambased) {
      level.incomingchoppergunners[self.team]--;
    }
  }

  if(isDefined(chopperowner)) {
    chopperowner cameraunlink();
    chopperowner disablephysicaldepthoffieldscripting();
    chopperowner val::group_reset("chopperGunnerUse");
    chopperowner val::reset_all("chopperGunner");
    chopperowner killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
    chopperowner setclientomnvar("ui_apache_screens_state", 0);
    chopperowner painvisionon();
    chopperowner killstreak_shared::killstreak_restorenvgstate();
    chopperowner killstreak_utility::killstreak_setmainvision("");
    chopperowner killstreak_utility::function_f1c03b279632ba1e();
    level thread game_utility::fadetoblackforplayer(chopperowner, 0);
  }

  thread choppergunner_explode();
  self notify(#"exit_chopper_intro");
}

function choppergunner_waitintroanimtime(time) {
  self endon(#"death");
  self endon(#"exit_chopper_intro");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(time);
  return true;
}

function choppergunner_playdofintroeffects() {
  self endon(#"death");
  self endon(#"exit_chopper_intro");
  self.owner endon(#"disconnect");
  self.owner enablephysicaldepthoffieldscripting();
  self.owner setphysicaldepthoffield(4, 5000, 10, 10);
  wait 2;
  self.owner setphysicaldepthoffield(4, 20, 5, 10);
  wait 1.5;
  self.owner setphysicaldepthoffield(4, 1, 3, 10);
}

function choppergunner_camerashake(choppergunner) {
  choppergunner endon(#"death");
  choppergunner endon(#"explode");
  choppergunner endon(#"leaving");
  choppergunner endon(#"crashing");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self earthquakeforplayer(0.01, 0.1, choppergunner gettagorigin("tag_origin"), 1000);
    self playRumbleOnEntity("damage_light");
    wait 0.1;
  }
}

function function_75689d621768771(gunner, thirdperson) {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  wait self.var_7b78317bb6edb22e;
  bundle = self.streakinfo.bundle;

  if(isDefined(level.sharedfuncs[#"chopper_gunner"][#"playintro"])) {
    self.owner function_3fd6c39596383083(bundle.var_bb47001b41f0c291);
  }

  if(isDefined(level.var_d8f10f1cfdbaac7e)) {
    thread[[level.var_d8f10f1cfdbaac7e]](self.streakinfo);
  }

  if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
    [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]]();
  }

  gunner = self.owner;
  gunner disablephysicaldepthoffieldscripting();

  if(!thirdperson) {
    gunner.usingchoppergunner = 1;
    gunner val::set("chopperGunner", "allow_movement", 1);
    gunner val::set("chopperGunner", "fire", 1);
    gunner val::set("chopperGunner", "ads", 1);
    gunner cameraunlink();
    gunner thread killstreak_utility::function_785239235d790099("default");
    gunner shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_mp", #"top", self.lifetime, 0);

    if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_2035c3300ee598c7")) {
      self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_2035c3300ee598c7")]](1);
    } else {
      choppergunner_updatetargetmarkergroups(1, bundle);
    }
  }

  if(isDefined(level.choppervisionset)) {
    self.currentvisionset = level.choppervisionset;
  }

  if(!isDefined(self.playersfx)) {
    self.playersfx = spawn("script_origin", self.origin);
    self.playersfx linkTo(self);
  }

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_fd6c8efa17b475bf")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_fd6c8efa17b475bf")]]();
  } else {
    weapon_utility::setlockedoncallback(self, &choppergunner_lockedoncallback);
  }

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_7a22056416abf8db")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_7a22056416abf8db")]]();
  } else {
    weapon_utility::setlockedonremovedcallback(self, &choppergunner_lockedonremovedcallback);
  }

  self setCanDamage(1);

  if(bundle.var_4ed121bccb3ee0a7 != "") {
    function_49dfe0e4c738e304(bundle.var_4ed121bccb3ee0a7 ?? "chopper_color_mp");
  }

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_93ec348982dfe136")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_93ec348982dfe136")]](thirdperson);
  }

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_f3394fa941d2f2c8")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_f3394fa941d2f2c8")]](thirdperson);
  }

  thread choppergunner_watchturretfire(thirdperson);
  thread choppergunner_watchgameendleave(thirdperson);
  thread choppergunner_watchownerexitaction("disconnect");
  thread choppergunner_watchownerexitaction("joined_team");
  thread choppergunner_watchownerexitaction("joined_spectator");
  thread choppergunner_watchownerexitaction("team_kill_punish");
  thread choppergunner_watchownerexitaction("player_fatal_death");
  thread function_801b864f1cad757a();

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_36792732d6d93c69")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_36792732d6d93c69")]](thirdperson);
  } else {
    thread choppergunner_handlemissilefire(thirdperson);
  }

  if(!self.infinite_chopper) {
    thread choppergunner_watchlifetime(thirdperson);
    self.owner setclientomnvar("ui_killstreak_countdown", gettime() + int(self.lifetime * 1000));
  }

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_e02af005f7050222")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_e02af005f7050222")]](self.owner, self.lifetime, self.infinite_chopper);
  }

  if(thirdperson) {
    thread function_3aa658b96ce9e128();
    thread function_1d4b1316a6d66ddc();
    thread function_15485d42fe7106b9();
  }

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_1b30f8a402dc719c")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_1b30f8a402dc719c")]]();
  } else if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    self thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&choppergunner_handlemissiledetection);
  }

  if(!thirdperson) {
    if(isDefined(level.choppervisionset)) {
      self.currentvisionset = level.choppervisionset;
    }

    if(self.currentvisionset) {
      gunner killstreak_utility::killstreak_setmainvision(self.currentvisionset);
    }

    gunner killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "on");
    gunner setclientomnvar("ui_apache_screens_state", 0);
    gunner setclientomnvar("ui_apache_controls", 1);
    gunner setclientomnvar("ui_killstreak_weapon_1_ammo", self.missilesleft);
    gunner setclientomnvar("ui_killstreak_health", self.health / self.maxhealth);
    gunner setclientomnvar("ui_killstreak_flares", self.flaresreservecount);
    gunner setclientomnvar("ui_killstreak_damage_state", 0);
    self.playersfx playLoopSound("veh_apache_killstreak_amb_lr");

    if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_d4135776a51dee3c")) {
      gunner[[utility::getsharedfunc(#"chopper_gunner", #"hash_d4135776a51dee3c")]]();
    } else {
      gunner setclienttriggeraudiozonepartialwithfade("apache_killstreak", 1.5, "mix", "filter");
    }
  }

  if(gunner.ksempd) {
    choppergunner_handledeathdamage(gunner.var_c7dc16398800176e);
  }

  if(!thirdperson) {
    function_efaa50717db0db25();
  } else {
    function_b19eb54669cbc3fc(self.origin, 1, 50, 1, 0);
  }

  if(self vehicle_isphysveh()) {
    self vehphys_setdefaultmotion();
  }

  thread choppergunner_watchearlyexit(thirdperson);
  var_4b740e30ada5e748 = function_fe82e3076da2a699();
  function_3e34a839013adf4c(var_4b740e30ada5e748.speed, var_4b740e30ada5e748.accel);
  hostmigration::function_e4966571d4968fe9(3);

  if(isDefined(level.heli_pilot_mesh)) {
    var_526fa115c3fc4688 = getdvarint(@ "hash_f3fcf3899fa2e1b0", 0);

    if(var_526fa115c3fc4688 != 0) {
      return;
    }

    level.heli_pilot_mesh show();
  }
}

function function_fe82e3076da2a699() {
  speedsettings = spawnStruct();
  speedsettings.speed = 40;
  speedsettings.accel = 20;

  switch (level.mapname) {
    case #"hash_1373c0a36e3cab54":
    case #"hash_81b84d832a53ee33":
    case #"hash_afcbd31dbcac0848":
    case #"hash_c23b803a5c7be5f3":
    case #"hash_dfa04d97b4cc9b44":
      speedsettings.speed = 25;
      speedsettings.accel = 15;
      break;
    case #"hash_150cb4659bbe6335":
    case #"hash_52f1fb3b7304621d":
    case #"hash_ae56d5b65ad78351":
      speedsettings.speed = 30;
      speedsettings.accel = 20;
      break;
  }

  return speedsettings;
}

function function_fecaeb63c3696c82(var_33c36f3e1ff4a937) {
  newheightoffset = var_33c36f3e1ff4a937;

  switch (level.mapname) {
    case #"hash_52f1fb3b7304621d":
    case #"hash_81b84d832a53ee33":
    case #"hash_c23b803a5c7be5f3":
      newheightoffset += (0, 0, 300);
      break;
    case #"hash_4c82fa7758456cd5":
      newheightoffset += (0, 0, 3000);
      break;
  }

  return newheightoffset;
}

function choppergunner_lockedoncallback() {
  killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_lockedon", #"locked_on", undefined, undefined, "pilot");
  vehicle_omnvar::show_warning("missileLocking", self.owner, "killstreak");
}

function choppergunner_lockedonremovedcallback() {
  vehicle_omnvar::hide_warning("missileLocking", self.owner, "killstreak");
}

function choppergunner_updatetargetmarkergroups(togglestate, bundle) {
  if(togglestate) {
    params = {
      #var_4ef38b0aefb507c6: bundle.var_f057b69340b14a5c, #var_d33b439c3dce3f3d: bundle.var_598d79add3230927, #hideoverlaytargetmarkerfriendly: bundle.var_3f3a323868e1d507
    };
    self.owner killstreak_shared::killstreak_assigntargetmarkers(params);
    return;
  }

  self.owner killstreak_shared::function_b3302c4317df36c6();
}

function choppergunner_watchendstrobefx(choppergunner) {
  self endon(#"death");
  level endon(#"game_ended");
  choppergunner utility::waittill_any("death", "leaving");
  self delete();
}

function choppergunner_startfadetransition(timedelay, thirdperson, var_bf040b85ee20323d) {
  self endon(#"death");
  self endon(#"exit_chopper_intro");

  if(self.var_17e473e12ced7138) {
    wait timedelay + var_bf040b85ee20323d;
    return;
  }

  hostmigration::function_e4966571d4968fe9(timedelay);

  if(!thirdperson) {
    level thread game_utility::fadetoblackforplayer(self.owner, 1, var_bf040b85ee20323d);
  }

  hostmigration::function_e4966571d4968fe9(var_bf040b85ee20323d);

  if(!thirdperson) {
    level thread game_utility::fadetoblackforplayer(self.owner, 0, var_bf040b85ee20323d);
  }
}

function function_3aa658b96ce9e128() {
  self endon(#"death");
  self endon(#"leaving");
  turret_ref = function_3f99f2b5945fed8f();
  self.currentdebugweapon = turret_ref;
  var_c4a46a67a4b61181 = self.owner;
  var_c4a46a67a4b61181 notifyonplayercommand("<dev string:x43>", "<dev string:x5f>");
  missile_ref = "<dev string:x69>";

  while(true) {
    var_c4a46a67a4b61181 waittill(#"hash_c6ed176edb39374a");

    if(self.currentdebugweapon == turret_ref) {
      self.currentdebugweapon = missile_ref;
    } else {
      self.currentdebugweapon = turret_ref;
    }

    var_c4a46a67a4b61181 iprintlnbold("<dev string:x80>" + self.currentdebugweapon);
  }
}

function function_1d4b1316a6d66ddc() {
  self endon(#"death");
  self endon(#"leaving");
  var_c4a46a67a4b61181 = self.owner;
  var_c4a46a67a4b61181 notifyonplayercommand("<dev string:x9b>", "<dev string:xb8>");
  var_c4a46a67a4b61181 notifyonplayercommand("<dev string:x9b>", "<dev string:xc3>");
  self.var_5aef583c6b1681c4 = spawn("<dev string:xcd>", self.origin);
  self.var_5aef583c6b1681c4 setModel("<dev string:xda>");
  self.var_5aef583c6b1681c4 dontinterpolate();

  if(self.turret.var_c8a15f1bbaf32456) {
    self setturretscriptcontrolled(1);
  }

  while(true) {
    var_c4a46a67a4b61181 waittill(#"hash_5261a63acff6840e");

    if(isDefined(self.testtargetent)) {
      self clearlookatent();
      self.testtargetent delete();
    }

    thread function_d033924c771e9520(var_c4a46a67a4b61181, self.currentdebugweapon);
  }
}

function function_d033924c771e9520(var_c4a46a67a4b61181, weaponname) {
  self endon(#"death");
  self endon(#"leaving");
  var_c4a46a67a4b61181 endon(#"disconnect");
  var_c4a46a67a4b61181 endon(#"hash_5261a63acff6840e");
  var_c4a46a67a4b61181 endon(#"hash_c6ed176edb39374a");
  var_22ac029c5bc2ac90 = weaponfiretime(weaponname);
  targettracestart = var_c4a46a67a4b61181 getvieworigin();
  targettraceend = targettracestart + anglesToForward(var_c4a46a67a4b61181 getplayerangles()) * 50000;
  targettrace = trace::ray_trace(targettracestart, targettraceend, self, trace::create_contents(1, 1, 0, 1, 0, 1, 0, 1, 1));
  fireposition = undefined;

  if(targettrace["<dev string:xe5>"] != "<dev string:xed>") {
    fireposition = targettrace["<dev string:xfa>"];
  }

  if(!isDefined(fireposition)) {
    return;
  }

  self.var_5aef583c6b1681c4.origin = fireposition;
  turret_ref = function_3f99f2b5945fed8f();

  if(weaponname == turret_ref) {
    if(self.turret.var_c8a15f1bbaf32456) {
      self setturrettargetEnt(self.var_5aef583c6b1681c4);
    } else {
      self.turret snaptotargetentity(self.var_5aef583c6b1681c4);
    }
  }

  self.testtargetent = spawn("<dev string:xcd>", fireposition);
  self setlookatent(self.testtargetent);

  while(true) {
    if(weaponname == turret_ref) {
      if(self.turret.var_c8a15f1bbaf32456) {
        self requestfireweapon(0);
      } else {
        self.turret shootturret();
      }
    } else {
      var_c4a46a67a4b61181 notify(#"shoot_missile", fireposition);
    }

    sphere(self.var_5aef583c6b1681c4.origin, 50, (1, 1, 0), 0, int(var_22ac029c5bc2ac90));
    wait var_22ac029c5bc2ac90;
  }
}

function function_15485d42fe7106b9() {
  self endon(#"death");
  self endon(#"leaving");
  var_c4a46a67a4b61181 = self.owner;
  var_c4a46a67a4b61181 notifyonplayercommand("<dev string:x103>", "<dev string:x120>");
  var_c4a46a67a4b61181 notifyonplayercommand("<dev string:x103>", "<dev string:x128>");
  function_3e34a839013adf4c(40, 45);
  self.debugpathing = 0;

  while(true) {
    var_c4a46a67a4b61181 waittill(#"hash_b17bc7bb8eb5697f");

    if(!self.debugpathing) {
      self.debugpathing = 1;
      var_c4a46a67a4b61181 iprintlnbold("<dev string:x136>");
    } else {
      self.debugpathing = 0;
      var_c4a46a67a4b61181 iprintlnbold("<dev string:x14d>");
      var_c4a46a67a4b61181 notify(#"stop_pathing");
      function_b19eb54669cbc3fc(self.pathgoal, 1, 50, 1, 0);
      continue;
    }

    thread function_f7db001dbda891a5(var_c4a46a67a4b61181);
  }
}

function function_f7db001dbda891a5(var_c4a46a67a4b61181) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  var_c4a46a67a4b61181 endon(#"stop_pathing");
  startingangle = 0;

  while(true) {
    newgoal = self.origin + anglesToForward((0, startingangle, 0)) * 2000;
    sphere(newgoal, 50, (1, 1, 1), 0, 40);
    startingangle += 20;
    function_b19eb54669cbc3fc(newgoal, 0, 50, 1, 0);

    if(startingangle >= 360) {
      startingangle = 0;
    }

    wait 0.5;
  }
}

function choppergunner_handledangerzone(thirdperson) {
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"death");
  level endon(#"game_ended");
  zone = undefined;
  zonepos = self.origin;
  zoneteam = self.team;
  zoneowner = self.owner;
  zoneparentent = self;

  if(utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    zone = [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"hash_da07c9d4d8bfe468", zonepos, zoneteam, zoneowner, zoneparentent);
  }

  if(isDefined(zone) && utility::issharedfuncdefined(#"spawn", #"getcodehandlefromscripthandle")) {
    codeid = [[utility::getsharedfunc(#"spawn", #"getcodehandlefromscripthandle")]](zone);

    while(true) {
      surfacetrace = trace::ray_trace(self.origin, self.origin - (0, 0, 20000), self);

      if(surfacetrace["hittype"] != "hittype_none") {
        spawninfluencepointsetposition(codeid, surfacetrace["position"]);
      }

      hostmigration::function_e4966571d4968fe9(0.25);
    }
  }
}

function choppergunner_handlethermalswitch(thirdperson) {
  if(!thirdperson) {
    var_c4a46a67a4b61181 = self.owner;
    var_c4a46a67a4b61181 thread player_utility::watchthermalinputchange();
    choppergunner_handlethermalswitchinternal();

    if(isDefined(var_c4a46a67a4b61181)) {
      var_c4a46a67a4b61181 player_utility::stopwatchingthermalinputchange();
    }
  }
}

function choppergunner_handlethermalswitchinternal() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  var_c4a46a67a4b61181 = self.owner;
  thermaltoggle = 0;
  thermalstate = 0;
  thermalvisionset = killstreak_utility::function_2c6a2b2cb28d923a();
  var_b66d8e96f3afda0b = self.currentvisionset;

  if(utility::isnightmap()) {
    var_c4a46a67a4b61181 player_utility::setthermalvision(1, 12, 1000);
    self.currentvisionset = thermalvisionset;
    var_c4a46a67a4b61181 shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_flir_mp", #"top", self.lifetime, 0);
    thermaltoggle = 1;
  }

  for(thermalstate = 1; true; thermalstate = 0) {
    var_c4a46a67a4b61181 setclientomnvar("ui_killstreak_thermal_mode", thermalstate);
    var_c4a46a67a4b61181 killstreak_utility::killstreak_setmainvision(self.currentvisionset);
    var_c4a46a67a4b61181 waittill(#"switch_thermal_mode");
    var_c4a46a67a4b61181 notify(#"hash_9aafd1be0198f1b7", !thermaltoggle);

    if(!thermaltoggle) {
      var_c4a46a67a4b61181 player_utility::setthermalvision(1, 12, 1000);
      self.currentvisionset = thermalvisionset;
      var_c4a46a67a4b61181 shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_flir_mp", #"top", self.lifetime, 0);
      thermaltoggle = 1;
      thermalstate = 1;
      continue;
    }

    function_49dfe0e4c738e304(var_b66d8e96f3afda0b);
    var_c4a46a67a4b61181 player_utility::setthermalvision(0);
    var_c4a46a67a4b61181 shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_mp", #"top", self.lifetime, 0);
    thermaltoggle = 0;
  }
}

function function_49dfe0e4c738e304(var_89271af7741deb82) {
  if(isDefined(level.choppervisionset)) {
    self.owner killstreak_utility::killstreak_setmainvision(level.choppervisionset);
    self.currentvisionset = level.choppervisionset;
    return;
  }

  self.owner killstreak_utility::killstreak_setmainvision(var_89271af7741deb82);
  self.currentvisionset = var_89271af7741deb82;
}

function choppergunner_handlemissilefire(thirdperson) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  var_c4a46a67a4b61181 = self.owner;
  var_c4a46a67a4b61181 notifyonplayercommand("shoot_missile", "+frag");
  self.missilefireside = undefined;
  missilecounter = 0;
  var_390f6405f49ed1c0 = 4;
  var_85cc0db7a1e0dc02 = getdvarint(@ "hash_52bf6045193decbf", 8);

  while(true) {
    var_c4a46a67a4b61181 waittill(#"shoot_missile", var_b8e2379deb5a344);

    if(self.infinite_chopper) {
      if(self.missilesleft == var_85cc0db7a1e0dc02) {
        childthread choppergunner_refillmissiles();
      }
    }

    missilecounter++;
    self.streakinfo.shots_fired++;

    if(missilecounter > var_390f6405f49ed1c0) {
      missilecounter = 1;
    }

    self.owner earthquakeforplayer(0.25, 0.4, self.turret.origin, 150);
    self.owner playRumbleOnEntity("damage_heavy");
    missilepod = self.mpod1;

    if(!isDefined(self.missilefireside) || self.missilefireside == "right") {
      self.missilefireside = "left";
      missilepod = self.mpod1;
    } else {
      self.missilefireside = "right";
      missilepod = self.mpod2;
    }

    var_15c82a8d238fe5f5 = self.turret.var_c8a15f1bbaf32456 ? self : missilepod;
    var_15c82a8d238fe5f5 thread choppergunner_firemissilefx(missilecounter);
    turretviewpos = self.turret gettagorigin(self.tags.missileorigin ?? "tag_pivot");
    var_4cad6d273c18f7d6 = anglesToForward(self.turret gettagangles(self.tags.missileforward ?? "tag_player"));
    missileorigin = missilepod.origin * (1, 1, 0) + (0, 0, turretviewpos[2]);
    missilestart = missileorigin + var_4cad6d273c18f7d6 * 100;
    missileend = missileorigin + var_4cad6d273c18f7d6 * 1000;
    targettracestart = self.owner getvieworigin();
    var_a51ec63ad16cfc41 = anglesToForward(self.owner getplayerangles());
    targettraceend = targettracestart + var_a51ec63ad16cfc41 * 50000;
    ignorelist = [self, self.turret, missilepod];
    targettrace = trace::ray_trace(targettracestart, targettraceend, ignorelist, trace::create_contents(1, 1, 0, 1, 0, 1, 0, 1, 1));
    fireposition = targettrace["position"];

    if(isDefined(var_b8e2379deb5a344)) {
      fireposition = var_b8e2379deb5a344;
    }

    debugmissile = getdvarint(@ "hash_a34a2f5a7d33e3bb", 0);

    if(debugmissile) {
      level thread debug_utility::drawline(missilestart, missileend, 10, (1, 1, 1));
      level thread debug_utility::drawsphere(missilestart, 20, 10, (0, 1, 0));
      level thread debug_utility::drawsphere(missileend, 20, 10, (1, 1, 0));
      level thread debug_utility::drawsphere(fireposition, 20, 10, (1, 0, 0));
    }

    missile_ref = "chopper_gunner_proj_mp";
    missile = weapon_utility::_magicbullet(makeweapon(missile_ref), missilestart, missileend, var_c4a46a67a4b61181);
    missile thread choppergunner_watchmissilestate(fireposition);
    missile thread choppergunner_watchexplosioninfluencepoint(self.owner);
    self notify(#"hash_a6a7db93ab9e51b0", missile);
    missile.streakinfo = self.streakinfo;
    self.missilesleft--;
    var_c4a46a67a4b61181 setclientomnvar("ui_killstreak_weapon_1_ammo", self.missilesleft);

    if(self.missilesleft == 0) {
      if(thirdperson) {
        missilecounter = 0;
        self.missilesleft = getdvarint(@ "hash_52bf6045193decbf", 8);
        var_c4a46a67a4b61181 setclientomnvar("<dev string:x164>", self.missilesleft);
        continue;
      }

      if(self.infinite_chopper) {
        self waittill(#"missiles_refilled");
        continue;
      }

      break;
    }
  }
}

function choppergunner_refillmissiles() {
  self endon(#"missiles_refilled");
  reload_duration = getdvarfloat(@ "hash_2f91da9928400cbd", 8);
  hostmigration::function_e4966571d4968fe9(reload_duration);
  self.missilesleft = getdvarint(@ "hash_52bf6045193decbf", 8);
  self.owner setclientomnvar("ui_killstreak_weapon_1_ammo", self.missilesleft);
  self notify(#"missiles_refilled");
}

function choppergunner_watchturretfire(thirdperson) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");

  while(true) {
    self.turret waittill(#"missile_fire", missile);
    self.owner earthquakeforplayer(0.15, 0.1, self.turret.origin, 150);
    missile.streakinfo = self.streakinfo;
    self.streakinfo.shots_fired++;
    missile thread choppergunner_watchexplosioninfluencepoint(self.owner);
  }
}

function choppergunner_firemissilefx(missileindex) {
  self endon(#"death");
  level endon(#"game_ended");
  self setscriptablepartstate("fire_missile_" + missileindex, "on", 0);
  wait 1;
  self setscriptablepartstate("fire_missile_" + missileindex, "off", 0);
}

function choppergunner_watchmissilestate(missiletargetpos) {
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(0.05);

  if(isDefined(self)) {
    self missile_settargetpos(missiletargetpos);
  }
}

function choppergunner_watchlifetime(thirdperson) {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  lifetime = self.lifetime;
  hostmigration::function_e4966571d4968fe9(lifetime);
  killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_leave", #"leave", 1, undefined, "pilot");
  thread choppergunner_leave(thirdperson);
}

function choppergunner_watchgameendleave(thirdperson) {
  self.owner endon(#"disconnect");
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");
  self endon(#"crashing");
  level utility::waittill_any("start_game_ended", "game_ended");

  if(self.owner && self.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self.owner[[var_32dbca3143d9c4a5]](self.streakinfo);
    }
  }

  thread choppergunner_leave(thirdperson);
}

function function_72ebf2213d77c3d6(thirdperson) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");

  if(thirdperson) {
    return;
  }

  chopperbasefov = 65;
  lerptime = 0.25;
  currentfov = chopperbasefov;
  var_410a4bdf33c3b252 = 30;
  timeheld = 0;
  playedvision = 0;
  self.owner setclientomnvar("ui_killstreak_zoom_fov", currentfov);

  while(true) {
    if(self.owner adsButtonPressed()) {
      timeheld += 0.05;

      if(timeheld >= lerptime) {
        timeheld = lerptime;
      }

      if(!playedvision) {
        self.owner killstreak_shared::function_8bd91ec764c0390b("killstreak_ads_shutter");
        playedvision = 1;
      }
    } else if(timeheld > 0) {
      timeheld -= 0.05;

      if(timeheld <= 0) {
        timeheld = 0;
      }

      if(playedvision) {
        playedvision = 0;
      }
    }

    if(timeheld >= 0) {
      timeperc = timeheld / lerptime * 100;
      currentfov = int(timeperc * (var_410a4bdf33c3b252 - chopperbasefov) / 100 + chopperbasefov);
    }

    self.owner setclientomnvar("ui_killstreak_zoom_fov", currentfov);
    wait 0.05;
  }
}

function choppergunner_watchownerexitaction(exitaction) {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  self.owner waittill(exitaction);

  if(exitaction == "player_fatal_death") {
    thread choppergunner_leave();
    return;
  }

  thread choppergunner_returnplayer(0, 0);
  thread choppergunner_explode();
}

function choppergunner_watchtargets() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_engage", #"engage", undefined, undefined, "pilot");
  hostmigration::function_e4966571d4968fe9(5);

  while(true) {
    visibletargets = [];

    foreach(player in level.players) {
      if(self.owner worldpointinreticle_circle(player.origin, 80, 100)) {
        if(level.teambased && player.team == self.team) {
          continue;
        }

        if(player == self.owner) {
          continue;
        }

        ignorelist = [self, self.turret];

        if(!killstreak_utility::streakcanseetarget(self.turret gettagorigin("tag_flash"), player gettagorigin("j_head"), ignorelist)) {
          continue;
        }

        if(isDefined(player.perks["specialty_noscopeoutline"])) {
          continue;
        }

        visibletargets = choppergunner_getnearbytargets(player);
        break;
      }

      wait 0.05;
    }

    if(visibletargets.size > 0 && visibletargets.size < 2) {
      killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_attack_single", #"spotted_single", undefined, undefined, "pilot");
    } else if(visibletargets.size >= 2) {
      killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_attack_multi", #"spotted_multi", undefined, undefined, "pilot");
    }

    wait randomintrange(5, 15);
  }
}

function choppergunner_getnearbytargets(maintarget) {
  nearplayers = utility::playersincylinder(maintarget.origin, 300);
  nearbytargets = [];

  foreach(player in nearplayers) {
    if(level.teambased && player.team != maintarget.team) {
      continue;
    }

    if(!level.teambased && player == self.owner) {
      continue;
    }

    nearbytargets[nearbytargets.size] = player;
  }

  return nearbytargets;
}

function function_801b864f1cad757a() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self.var_def1d41fdfcdaa7 = 0;
  self.var_5b044033d5ec9a1a = undefined;
  childthread choppergunner_watchkills();
  childthread function_8a9066bbcf56cac();
  missile_ref = "chopper_gunner_proj_mp";

  while(true) {
    if(self.var_def1d41fdfcdaa7 != 0) {
      wait 2;

      if(self.var_def1d41fdfcdaa7 >= 1 && self.var_5b044033d5ec9a1a == missile_ref) {
        killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_killconf_missile", #"hit_missile", undefined, undefined, "pilot");
      } else if(self.var_def1d41fdfcdaa7 == 1) {
        killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_killconf_single", #"hit", undefined, undefined, "pilot");
      } else if(self.var_def1d41fdfcdaa7 >= 2) {
        killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_killconf_multi", #"kill_multi", undefined, undefined, "pilot");
      }

      self.var_def1d41fdfcdaa7 = 0;
      self.var_5b044033d5ec9a1a = undefined;
      wait 1;
    }

    waitframe();
  }
}

function choppergunner_watchkills() {
  while(true) {
    self.owner waittill(#"update_rapid_kill_buffered", recentkills, var_95795539e2a8343);

    if(isDefined(recentkills) && isstring(var_95795539e2a8343)) {
      self.var_def1d41fdfcdaa7++;
      self.var_5b044033d5ec9a1a = var_95795539e2a8343;
    }
  }
}

function function_8a9066bbcf56cac() {
  while(true) {
    self.owner waittill(#"hash_2bb3f7d48675213e", recentkills, weaponname);

    if(isDefined(recentkills) && isstring(weaponname)) {
      self.var_def1d41fdfcdaa7++;
      self.var_5b044033d5ec9a1a = weaponname;
    }
  }
}

function choppergunner_leave(thirdperson) {
  self endon(#"death");
  self endon(#"crashing");
  thread choppergunner_returnplayer(0, thirdperson);
  self setscriptablepartstate(#"camera_turret", #"show", 0);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](0);
  }

  self clearlookatent();
  self notify(#"leaving");
  self.isleaving = 1;
  var_afb8f3b781e97c77 = 3;
  flightheightoffset = (0, 0, 1000);
  var_7de37a63fdf1b0f = self.origin + flightheightoffset;
  leavestart = undefined;
  leavegoal = undefined;
  leaveangles = undefined;

  while(var_afb8f3b781e97c77 > 0) {
    flightpath = killstreak_utility::function_9c51f918f2c46115(var_7de37a63fdf1b0f, self.angles, 400, 15000);

    if(isDefined(flightpath.end)) {
      leavestart = flightpath.start;
      leavegoal = flightpath.end;
      leaveangles = flightpath.angles;
      break;
    }

    var_7de37a63fdf1b0f += (0, 0, 1000);
    var_afb8f3b781e97c77--;
    wait 0.05;
  }

  if(!isDefined(leavegoal)) {
    thread choppergunner_explode();
    return;
  }

  turnspeed = 100;
  ascendspeed = 50;

  if(!self.var_17e473e12ced7138) {
    self setmaxpitchroll(0, 0);
    self setyawspeed(turnspeed, 50, 25, 0);
    self settargetyaw(leaveangles[1]);
  }

  function_3e34a839013adf4c(ascendspeed, 25);
  pathgoal = leavestart;
  function_b19eb54669cbc3fc(pathgoal, 1, 50, 1, 0);
  utility::waittill_any_timeout(3, "goal", "near_goal");
  failsafetime = 0;

  while(failsafetime < 2) {
    currentyaw = (0, self.angles[1], 0);
    yawdiff = leaveangles - currentyaw;

    if(abs(yawdiff[1]) < 5) {
      break;
    }

    failsafetime += level.framedurationseconds;
    waitframe();
  }

  if(!self.var_17e473e12ced7138) {
    self setmaxpitchroll(15, 15);
  }

  function_3e34a839013adf4c(150, self.accel);
  function_b19eb54669cbc3fc(leavegoal, 1, 1000, 1, 0);
  utility::waittill_any_timeout(10, "near_goal");
  self notify(#"gone");
  thread choppergunner_delete(0);
}

function choppergunner_getpathend() {
  halfdistance = 15000;
  yaw = self.angles[1];
  direction = (0, yaw, 0);
  endpoint = self.origin + anglesToForward(direction) * halfdistance;
  return endpoint;
}

function function_7507f1d05603b147(data) {
  if(!level.var_deb9d2b3de25799b) {
    return true;
  }

  var_2e92350940c6845e = level.sharedfuncs[#"killstreak"][#"getmodifieddamageusingdamagetuning"];

  if(!isDefined(var_2e92350940c6845e)) {
    return true;
  }

  data.damage = self[[var_2e92350940c6845e]](data.attacker, data.objweapon, data.meansofdeath, data.damage, self.maxhealth, self.streakinfo.bundle.var_20cb8f4e47f3353e, data);
  return true;
}

function function_81ad606a10168ec2(data) {
  type = data.meansofdeath;
  damage = data.damage;

  if(isDefined(self.owner) && self.owner isusingchoppergunner()) {
    var_44320290cb66d730 = "light";

    if(isexplosivedamagemod(type)) {
      if(ceil(damage / self.maxhealth) >= 0.33) {
        self.owner earthquakeforplayer(0.25, 0.2, self.turret.origin, 150);
        self.owner playRumbleOnEntity("damage_heavy");
        var_44320290cb66d730 = "heavy";
      } else {
        self.owner earthquakeforplayer(0.15, 0.15, self.turret.origin, 150);
        self.owner playRumbleOnEntity("damage_light");
      }
    }

    if(self.currentvisionset) {
      self.owner killstreak_shared::function_9fd22f7d1a941d8a(self.currentvisionset, var_44320290cb66d730);
    }
  }

  self.currenthealth -= damage;
  killstreak_utility::killstreak_updatedamagestate(self.currenthealth);
  return true;
}

function function_42794ce52e6f954d() {
  self setscriptablepartstate("body_damage_light", "on");
  self.owner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_light_damage", #"damage_light", undefined, undefined, "pilot");
}

function function_353597c52f63292e() {
  self setscriptablepartstate("body_damage_medium", "on");
  self.owner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_med_damage", #"damage_medium", undefined, undefined, "pilot");
}

function function_dc420b2e60aa0c0c() {
  self setscriptablepartstate("body_damage_heavy", "on");
  self.owner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_heavy_damage", #"damage_heavy", undefined, undefined, "pilot");
}

function choppergunner_handledeathdamage(data) {
  self.killedbyweapon = data.objweapon;
  thread function_d282f17a8baa6108(data.attacker, data.objweapon);
  return true;
}

function function_d282f17a8baa6108(attacker, killedbyweapon) {
  self endon(#"explode");
  thirdperson = 0;

  thirdperson = getdvarint(@ "hash_5053673c4770b74", 0);

  shouldcrash = 1;

  if(isDefined(self.owner) && self.owner isusingchoppergunner()) {
    thread choppergunner_returnplayer(shouldcrash, thirdperson);
  }

  if(shouldcrash) {
    function_e80653b547ad109d(self.interiorlighting);
    choppergunner_crash(150, killedbyweapon);
    function_2e3c300f4927b3d0(self.interiorlighting);
  }

  thread choppergunner_explode();
}

function choppergunner_crash(speed, weaponkilledby, var_efd6abd0ea217b3d) {
  self endon(#"explode");
  self.iscrashing = 1;
  self clearlookatent();
  self notify(#"crashing");
  self setscriptablepartstate("engine_explosion", "on", 0);
  self function_81aef1578a91f39e();

  if(!self.var_17e473e12ced7138) {
    self setmaxpitchroll(10, 50);
    self setneargoalnotifydist(100);
  }

  function_3e34a839013adf4c(speed, 20, 20);
  glassdamagestate = "missile_damage";

  if(weapon_utility::isbulletweapon(weaponkilledby)) {
    glassdamagestate = "bullet_damage";
  }

  self setscriptablepartstate("glass", glassdamagestate, 0);
  bundle = self.streakinfo.bundle;
  mindistance = bundle.var_9a34a6c279ea5695 ?? 500;
  maxdistance = bundle.var_9a5890c27a12a0eb ?? 4000;
  distance = randomintrange(mindistance, maxdistance);
  var_61f902b2dd6fc262 = choppergunner_findcrashposition(distance, bundle.crashzoffset ?? 1100);

  if(!isDefined(var_61f902b2dd6fc262)) {
    if(bundle.var_8ca30ca22499a703) {
      var_61f902b2dd6fc262 = choppergunner_findcrashposition(mindistance, bundle.crashzoffset ?? 1100);

      if(!isDefined(var_61f902b2dd6fc262)) {
        var_61f902b2dd6fc262 = self.origin - (0, 0, bundle.crashzoffset ?? 1100);
      }
    } else {
      return;
    }
  }

  if(var_efd6abd0ea217b3d) {
    sphere(var_61f902b2dd6fc262, 100, (0, 1, 0), 0, 500);
    line(self.origin, var_61f902b2dd6fc262, (0, 1, 0), 1, 0, 500);
  }

  killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_crash", #"destroyed", 1, undefined, "pilot");
  function_b19eb54669cbc3fc(var_61f902b2dd6fc262, 0, 100, 0, 1);
  thread choppergunner_spinout(speed, bundle.var_eb725408b25c95db ?? 35);
  crashanim = "pilot_missile_crash";

  if(weapon_utility::isbulletweapon(weaponkilledby)) {
    crashanim = "pilot_shot_crash";
  }

  var_45e172a5ebca97fa = self.tags.var_12165e3fbfa977db ?? "body_animate_jnt";
  thread animation::anim_single_solo(self.pilot, crashanim, var_45e172a5ebca97fa);

  if(bundle.var_437d79d0d4c77860) {
    self function_d2b8ee2e1275daaf(0);
    self vehphys_enablecollisioncallback(1);
    thread traceforanycollision();
    crashtime = bundle.var_59c1f28fba40f5b5 ?? 5;
    msg = utility::waittill_any_timeout(crashtime, "collision", "near_goal");
    self notify(#"hash_669f6dbdc46b829d");
    self function_d2b8ee2e1275daaf(1);
    self vehphys_enablecollisioncallback(0);
  }

  killstreak_utility::function_daa9374e3f6779a5(self.streakinfo.streakname, "pilot");
}

function private traceforanycollision() {
  self notify("e3446e50a1c4f492");
  self endon("e3446e50a1c4f492");
  self endon(#"traceforanycollision", #"death", #"hash_669f6dbdc46b829d");
  ignorelist = [self, self.turret];

  while(true) {
    currentpos = self.origin;
    velocity = self vehicle_getvelocity();
    testpos = currentpos + velocity * level.framedurationseconds;
    collisiontrace = trace::sphere_trace(currentpos, testpos, 250, ignorelist);

    if(isDefined(collisiontrace)) {
      if(collisiontrace["hittype"] != "hittype_none") {
        self notify(#"collision");
      }
    }

    waitframe();

    if(!isDefined(self)) {
      return;
    }
  }
}

function choppergunner_spinout(speed, acceleration) {
  self endon(#"death");
  yawspeed = 0;

  if(self.var_17e473e12ced7138) {
    self function_eb88c4e66edbc855("p2p", "turnYawDegrees", angleclamp(self.angles[1] - 90));

    while(true) {
      yawspeed += acceleration * level.framedurationseconds;
      self function_eb88c4e66edbc855("p2p", "turnYawSpeed", yawspeed);
      waitframe();
    }

    return;
  }

  self setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(self)) {
    self settargetyaw(self.angles[1] - speed * 0.6);
    wait 0.5;
  }
}

function choppergunner_findcrashposition(crashdist, crashzoffset) {
  crashstart = self.origin;
  crashoffset = (0, 0, crashzoffset);
  crashpos = undefined;
  jetforward = anglesToForward(self.angles);
  jetright = anglestoright(self.angles);

  if(getdvarint(@ "hash_f767cd931c8c9305", 0) > 0) {
    crashend = crashstart - (0, 0, crashzoffset);
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + jetforward * crashdist - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetforward * crashdist - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + jetright * crashdist - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetright * crashdist - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward + jetright) - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward - jetright) - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetright - jetforward) - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (-1 * jetforward - jetright) - crashoffset;

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  return crashpos;
}

function choppergunner_explode() {
  if(self.isexploding) {
    return;
  }

  self notify(#"explode");
  self.isexploding = 1;

  if(isDefined(self.owner)) {
    self radiusdamage(self.origin, 1000, 200, 200, self.owner, "MOD_EXPLOSIVE", "chopper_gunner_turret_ballistics_mp");
  }

  self setscriptablepartstate("explode", "on", 0);
  self setscriptablepartstate("explode_smoke", "on", 0);
  wait 0.35;
  thread choppergunner_delete(1);
}

function choppergunner_delete(wasdestroyed) {
  if(self.iscleaning) {
    return;
  }

  self.iscleaning = 1;

  if(utility::issharedfuncdefined(#"player", #"printgameaction")) {
    [[utility::getsharedfunc(#"player", #"printgameaction")]]("<dev string:x180>", self.owner);
  }

  self.streakinfo.expiredbydeath = istrue(wasdestroyed);
  self.owner killstreak_utility::recordkillstreakendstats(self.streakinfo);
  self stoploopsound();

  if(isDefined(self.pilot)) {
    self.pilot delete();
  }

  if(isDefined(self.firetarget)) {
    self.firetarget delete();
  }

  if(!self.turret.var_c8a15f1bbaf32456) {
    self.turret setentityowner(undefined);
    self.turret delete();
  }

  if(isDefined(self.mpod1)) {
    self.mpod1 setentityowner(undefined);
    self.mpod1 delete();
  }

  if(isDefined(self.mpod2)) {
    self.mpod2 setentityowner(undefined);
    self.mpod2 delete();
  }

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  if(self.owner) {
    self.owner.vehicle = undefined;
  }

  level.choppergunners = arrayremove(level.choppergunners, self);
  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function choppergunner_returnplayer(crashing, thirdperson) {
  streakinfo = self.streakinfo;
  namespace_9d8e359c3b1041e5::clearoobsharedfunc(self, 1);

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_2035c3300ee598c7")) {
    self thread[[utility::getsharedfunc(#"chopper_gunner", #"hash_2035c3300ee598c7")]](0);
  } else {
    choppergunner_updatetargetmarkergroups(0, streakinfo.bundle);
  }

  if(isDefined(level.var_fa0d180f4b71bc0e)) {
    thread[[level.var_fa0d180f4b71bc0e]](streakinfo);
  }

  var_c4a46a67a4b61181 = self.owner;

  if(!isDefined(var_c4a46a67a4b61181)) {
    return;
  }

  thread function_da837bd2386d4592(var_c4a46a67a4b61181, crashing, thirdperson, streakinfo);
  var_c4a46a67a4b61181 notify(#"hash_cb7ac9afa735aa");
  var_c4a46a67a4b61181 endon(#"disconnect");

  if(utility::issharedfuncdefined(#"game", #"disable_backpack_inventory")) {
    var_c4a46a67a4b61181[[utility::getsharedfunc(#"game", #"disable_backpack_inventory")]](0);
  }

  if(isDefined(level.heli_pilot_mesh)) {
    level.heli_pilot_mesh hide();
  }

  if(isDefined(self.playersfx)) {
    self.playersfx stoploopsound();
    self.playersfx delete();
  }

  choppergunner_lockedonremovedcallback();

  if(utility::issharedfuncdefined(#"chopper_gunner", #"hash_c69023575532af09")) {
    var_c4a46a67a4b61181[[utility::getsharedfunc(#"chopper_gunner", #"hash_c69023575532af09")]]();
  } else {
    var_c4a46a67a4b61181 clearclienttriggeraudiozone(0.5);
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });

  if(isDefined(var_c4a46a67a4b61181)) {
    if(!thirdperson) {
      var_c4a46a67a4b61181 val::set("chopperGunner", "allow_movement", 0);
      var_c4a46a67a4b61181 clearcinematicmotionoverride();
      var_c4a46a67a4b61181 player_utility::setthermalvision(0);
      function_fe2123dba85371ec(var_c4a46a67a4b61181);
      var_c4a46a67a4b61181 killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
      var_c4a46a67a4b61181 setclientomnvar("ui_apache_controls", 0);
      var_c4a46a67a4b61181 killstreak_utility::killstreak_setmainvision("");
      var_c4a46a67a4b61181 shellshock_utility_cpmp::_stopshellshock();
      function_f8b152a9556b2f05();

      if(crashing && self.var_77f78ab4bb4f422c) {
        wait 0.05;
        var_c4a46a67a4b61181 setclientomnvar("ui_apache_screens_state", 2);
        var_c4a46a67a4b61181 thread killstreak_utility::function_785239235d790099("80_instant_noscale");
        var_c4a46a67a4b61181 cameralinkTo(self.pilot, "tag_camera", 1, 1);
        var_c4a46a67a4b61181 playlocalsound("mp_killstreak_apache_death_plr");

        if(!self.isexploding) {
          self waittill(#"explode");
        }

        var_c4a46a67a4b61181 killstreak_utility::killstreak_setmainvision("killstreak_static");
        var_c4a46a67a4b61181 cameraunlink();
        wait 1;
        var_c4a46a67a4b61181 killstreak_utility::killstreak_setmainvision("");
      }

      var_c4a46a67a4b61181 val::group_reset("chopperGunnerUse");
      var_c4a46a67a4b61181 val::reset_all("chopperGunner");
      level thread killstreak_utility::restorekillstreakplayerangles(var_c4a46a67a4b61181);
      var_c4a46a67a4b61181 killstreak_utility::function_f1c03b279632ba1e();
      var_c4a46a67a4b61181 setclientomnvar("ui_apache_screens_state", 0);
      var_c4a46a67a4b61181 painvisionon();
      var_c4a46a67a4b61181 killstreak_shared::killstreak_restorenvgstate();
      var_c4a46a67a4b61181.usingchoppergunner = undefined;
    }
  }

  var_c4a46a67a4b61181 notify(#"chopperGunner_finished_crash_anim");
  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
}

function function_da837bd2386d4592(owner, crashing, thirdperson, streakinfo) {
  if(!crashing) {
    return;
  }

  self endon(#"explode");
  owner endon(#"disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  level endon(#"game_ended");
  self waittill(#"death");

  iprintln("<dev string:x1a1>");

  if(!thirdperson) {
    owner killstreak_utility::killstreak_setmainvision("killstreak_static");
    owner cameraunlink();
    owner killstreak_utility::killstreak_setmainvision("");
    level thread killstreak_utility::restorekillstreakplayerangles(owner);
    owner killstreak_utility::function_f1c03b279632ba1e();
    owner setclientomnvar("ui_apache_screens_state", 0);
    owner painvisionon();
    owner killstreak_shared::killstreak_restorenvgstate();
    owner.usingchoppergunner = undefined;
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
}

function choppergunner_watchearlyexit(thirdperson) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");

  if(utility::issharedfuncdefined(#"killstreak", #"allowridekillstreakplayerexit")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"allowridekillstreakplayerexit")]]("leaving");
  }

  self waittill(#"hash_8b2bd9da0e884a07");
  thread choppergunner_leave(thirdperson);
}

function choppergunner_handlemissiledetection(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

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
        missiletarget thread[[utility::getsharedfunc(#"flares", #"playfx")]](undefined, fxtagoverride);
      }

      missiletarget killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_flares", #"flares", undefined, undefined, "pilot");
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      if(utility::issharedfuncdefined(#"killstreak", #"hash_b5eddc2dc7204c48")) {
        missiletarget[[utility::getsharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48")]](player);
      }

      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      return;
    }

    waitframe();
  }
}

function isusingchoppergunner() {
  return isDefined(self.usingchoppergunner);
}

function choppergunner_watchexplosioninfluencepoint(owner) {
  owner endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"explode", position);
  owner notify(#"hash_f3ae6f13da906d48", position);

  if(utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"hash_eafb9a6b88def4ca", position, owner.team, owner);
  }
}

function choppergunner_empapplied(data) {
  if(isDefined(self)) {
    choppergunner_handledeathdamage(data);
  }
}

function function_47f7381f126f7ff2(probe_name) {
  lighting_info = spawnStruct();

  if(isent(probe_name)) {
    probe = getEnt(probe_name, #script_noteworthy);
  } else {
    probe = spawnStruct();

    self iprintln("<dev string:x1ec>");
  }

  lighting_info.probe = probe;
  var_fb2126a779c39960 = [];
  var_fb2126a779c39960["pos"] = probe.origin;
  var_fb2126a779c39960["rot"] = probe.angles;
  lighting_info.var_1bce669644d2d203 = var_fb2126a779c39960;
  return lighting_info;
}

function function_e80653b547ad109d(lighting_info) {
  if(!isent(lighting_info)) {
    return;
  }

  self.owner iprintln("<dev string:x254>");

  lighting_info.probe linkTo(self, "tag_origin", (109, 0, -62), (0, 0, 0));
}

function function_2e3c300f4927b3d0(lighting_info) {
  if(!isent(lighting_info)) {
    return;
  }

  self.owner iprintln("<dev string:x279>");

  lighting_info.probe unlink();
  lighting_info.probe.origin = lighting_info.var_1bce669644d2d203["pos"];
  lighting_info.probe.angles = lighting_info.var_1bce669644d2d203["rot"];
}

function function_3f99f2b5945fed8f() {
  turretweapon = "chopper_gunner_turret_ballistics_mp";
  return turretweapon;
}

function function_3964e2cd04789498(data) {
  self endon(#"death");
  self notify(#"hash_8dc47e77aac736f4");
  self endon(#"hash_8dc47e77aac736f4");
  self.owner endon(#"chopperGunner_finished_crash_anim");
  self.owner endon(#"exit_chopper_intro");
  thread function_a18c03cc875b3866();

  if(!isDefined(self.var_fd125a9888e9226e) && self.flaresreservecount > 0) {
    self.var_fd125a9888e9226e = gettime();

    if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
      [[utility::getsharedfunc(#"flares", #"reducereserves")]](self);
    }

    if(utility::issharedfuncdefined(#"flares", #"playfx")) {
      self thread[[utility::getsharedfunc(#"flares", #"playfx")]](undefined);
    }

    if(utility::issharedfuncdefined(#"flares", #"deploy")) {
      self[[utility::getsharedfunc(#"flares", #"deploy")]]();
    }

    if(utility::issharedfuncdefined(#"killstreak", #"hash_b5eddc2dc7204c48")) {
      self[[utility::getsharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48")]](data.attacker);
    }

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("emped_killstreak");
    }

    return;
  }

  if(self.flaresreservecount > 0 && self.var_fd125a9888e9226e <= gettime() - 10000) {
    self.var_fd125a9888e9226e = gettime();

    if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
      [[utility::getsharedfunc(#"flares", #"reducereserves")]](self);
    }

    if(utility::issharedfuncdefined(#"flares", #"playfx")) {
      self thread[[utility::getsharedfunc(#"flares", #"playfx")]](undefined);
    }

    if(utility::issharedfuncdefined(#"flares", #"deploy")) {
      self[[utility::getsharedfunc(#"flares", #"deploy")]]();
    }

    if(utility::issharedfuncdefined(#"killstreak", #"hash_b5eddc2dc7204c48")) {
      self[[utility::getsharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48")]](data.attacker);
    }

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("emped_killstreak");
    }
  }
}

function function_a18c03cc875b3866() {
  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "off");
  result = utility::waittill_any_ents_or_timeout_return(0.1, self.owner, "chopperGunner_finished_crash_anim", self.owner, "exit_chopper_intro", self, "death");

  if(result != "timeout" || !isalive(self)) {
    return;
  }

  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "on");
  result = utility::waittill_any_ents_or_timeout_return(0.05, self.owner, "chopperGunner_finished_crash_anim", self.owner, "exit_chopper_intro", self, "death");

  if(result != "timeout" || !isalive(self)) {
    return;
  }

  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "off");
  result = utility::waittill_any_ents_or_timeout_return(0.25, self.owner, "chopperGunner_finished_crash_anim", self.owner, "exit_chopper_intro", self, "death");

  if(result != "timeout" || !isalive(self)) {
    return;
  }

  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "on");
}

function function_3adffbd34d9ff189(choppergunner) {
  choppergunner endon(#"death");
  choppergunner endon(#"near_goal");

  while(true) {
    vehiclespeed = choppergunner vehicle_getspeed();
    self iprintln("<dev string:x2a0>" + vehiclespeed);
    wait 0.5;
  }
}

function function_3e61d70aeabde5b3() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self.owner notifyonplayercommand("<dev string:x2b1>", "<dev string:x2c4>");
  state = "<dev string:x2cd>";

  while(true) {
    var_365ab9759a17d92c = getdvarint(@ "hash_6dcbef72bd1fd758", 0);

    if(!var_365ab9759a17d92c) {
      waitframe();
      continue;
    }

    self.owner waittill(#"hash_324fa67f349daf6c");

    if(state == "<dev string:x2cd>") {
      state = "<dev string:x2d0>";
    } else {
      state = "<dev string:x2cd>";
    }

    self setscriptablepartstate("<dev string:x2d4>", state, 0);
  }
}

function function_2f712098557be2ca() {
  self endon(#"death");
  wait 10;
  data = damage_utility::packdamagedata(self.owner, self, 1, self.currentprimaryweapon, "<dev string:x2db>", self);
  function_3964e2cd04789498(data);
  wait 10;
  function_3964e2cd04789498(data);
}

function function_1b78ca2e1a266d39(thirdperson, streakinfo, origin, angles, var_f44bfe1ba4c8e282, var_71b6d3ea2af2208b) {
  bundle = streakinfo.bundle;
  spawndata = {
    #targetname: streakinfo.streakname, #modelname: bundle.var_bd2f60b1744ba88f ?? var_71b6d3ea2af2208b, #vehicletype: bundle.var_dcdf13c9876edf1b ?? var_f44bfe1ba4c8e282, #angles: angles, #origin: origin
  };
  var_17e473e12ced7138 = bundle.var_221eaa299ea33f73 ?? 0;

  if(var_17e473e12ced7138) {
    choppergunner = vehicle_tracking::spawn_vehicle(spawndata);
    choppergunner addcomponent("p2p");
  } else {
    if(!thirdperson) {
      spawndata.owner = self;
    }

    choppergunner = vehicle_tracking::spawn_helicopter(spawndata.owner, spawndata.origin, spawndata.angles, spawndata.vehicletype, spawndata.modelname);
  }

  choppergunner.var_17e473e12ced7138 = var_17e473e12ced7138;
  choppergunner.var_c8a15f1bbaf32456 = bundle.var_69932bf281e04309 ?? 0;
  choppergunner.tags = {
    #var_12165e3fbfa977db: bundle.var_c4cc2b8692cccd13, #missileforward: bundle.var_b2124c1d76e7fcbf, #missileorigin: bundle.var_7e8fec4141229264, #var_bf973a4d1cadadc9: bundle.var_536279728142411d, #var_795c9a23417e649c: bundle.var_f4a0483b32790ba8
  };
  choppergunner.var_77f78ab4bb4f422c = level.var_8564f62cdf263f2a.var_eb337d21e7025f01;
  return choppergunner;
}

function function_b19eb54669cbc3fc(goalpos, stopatgoal, var_5197ba25f206c925, var_33a7f54f64823521, goalheightenable) {
  if(self.var_17e473e12ced7138) {
    function_62998b8d900c5bd6(goalpos, stopatgoal, var_5197ba25f206c925, var_33a7f54f64823521, goalheightenable);
    return;
  }

  self setvehgoalpos(goalpos, stopatgoal);
}

function function_3e34a839013adf4c(speed, acceleration, deceleration) {
  if(self.var_17e473e12ced7138) {
    function_e37e82c2c3bb1d66(speed);
    return;
  }

  if(acceleration && !deceleration) {
    deceleration = acceleration / 2;
  }

  self vehicle_setspeed(speed, acceleration, deceleration);
}

function function_efaa50717db0db25() {
  if(self.turret.var_c8a15f1bbaf32456) {
    self.owner usevehicle(self, 0);
  } else {
    self.owner remotecontrolturret(self.turret);
    self.owner remotecontrolvehicle(self);
  }

  self.driver = self.owner;
  self.ispiloted = 1;
}

function function_f8b152a9556b2f05() {
  if(self.turret.var_c8a15f1bbaf32456) {
    if(self.owner isvehicleactive()) {
      self.owner leavevehicle();
    }
  } else {
    self.owner remotecontrolturretoff(self.turret);
    self.owner remotecontrolvehicleoff();
  }

  self.driver = undefined;
  self.ispiloted = 0;
}

function private function_16e3390b51f287b0() {
  assert(self hascomponent("<dev string:x2e9>"), "<dev string:x2ed>");
}

function private function_e37e82c2c3bb1d66(speedmph) {
  function_16e3390b51f287b0();
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speedmph));
}

function private function_62998b8d900c5bd6(goalpoint, stopatgoal, goaldistance, var_33a7f54f64823521, goalheightenable) {
  function_16e3390b51f287b0();
  self function_eb88c4e66edbc855("p2p", "reachGoal2DEnable", var_33a7f54f64823521);
  self function_eb88c4e66edbc855("p2p", "stopAtGoal", stopatgoal);
  self function_eb88c4e66edbc855("p2p", "stopAtGoalOscillationFrequency", 0.25);
  self function_eb88c4e66edbc855("p2p", "goalPoint", goalpoint);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", goaldistance);
  self function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightEnable", goalheightenable);
}

function private function_e4e8ed8e95386f4e(thirdperson, var_86a90d954d1c3b4b) {
  self endon(#"death");
  self endon(#"exit_chopper_intro");
  level endon(#"game_ended");

  if(thirdperson || self.var_77f78ab4bb4f422c) {
    return;
  }

  forwardangles = anglesToForward(self.angles);
  var_a836a0f340a7178e = self.origin - forwardangles * 1500 + (0, 0, 400);
  follower = spawn("script_model", var_a836a0f340a7178e);
  follower setModel("tag_origin");
  follower.angles = self.angles;
  follower linkTo(self);
  self.owner cameralinkTo(follower, "tag_origin", 0, 1);
  wait var_86a90d954d1c3b4b + 0.5;
  self.owner cameraunlink(follower);
  follower delete();
}