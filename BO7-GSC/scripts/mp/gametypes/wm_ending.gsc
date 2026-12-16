/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\wm_ending.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_9c80f03799b1fbc;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_paths;
#using scripts\mp\ai_mp_controller;

#namespace wm_ending;

function init() {
  level.var_86bbc7d0be1ace54 = 1;
}

function function_4e85d388752f31a3(func_attackers, func_defenders) {
  level.var_63e9b5349b59e57d = func_attackers;
  level.var_cb15537dde51f001 = func_defenders;
}

function function_dca7aa9f3fa57193(winner) {
  level.var_745e643a4920d7d8 = 1;

  if(winner == game["defenders"]) {
    cinematic_func = level.var_cb15537dde51f001;
  } else {
    cinematic_func = level.var_63e9b5349b59e57d;
  }

  if(!isDefined(cinematic_func)) {
    cinematic_func = &function_282fe63fda676f90;
  }

  camera = [[cinematic_func]]();
  intermission_ents = getEntArray("mp_global_intermission", #classname);

  foreach(ent in intermission_ents) {
    ent.origin = camera.origin;
    ent.angles = camera.angles;
  }
}

function ending_viewing_players_setup(animstruct, var_c9c41548d4af4a4e, var_2aa9b7bd4decf874) {
  level.brspawnplayersending = 1;
  level notify(#"hash_bcd7948d1417bc21");

  foreach(player in level.players) {
    if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
      continue;
    }

    player function_e19ccf4da1a61ba7(animstruct.origin);
    player utility::hidehudenable();
    player setcinematicmotionoverride("disabled");
    player setclientomnvar("ui_hide_hud", 1);

    if(isDefined(player.sessionstate)) {
      if(player.sessionstate == "intermission") {
        player player::updatesessionstate("spectator");
      }

      if(player.sessionstate == "spectator") {
        player setspectatedefaults(animstruct.cam.origin, animstruct.cam.angles);
        player spawn(animstruct.cam.origin, animstruct.cam.angles);
        continue;
      }

      player setOrigin(animstruct.origin + (0, 0, 100));
    }
  }

  foreach(player in level.players) {
    if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
      continue;
    }

    camtag = "tag_player";
    linkent = animstruct.cam;

    if(isDefined(var_2aa9b7bd4decf874)) {
      camtag = var_2aa9b7bd4decf874;
    }

    if(isDefined(var_c9c41548d4af4a4e)) {
      linkent = var_c9c41548d4af4a4e;
    }

    player cameralinkTo(linkent, camtag, 1, 1);
    player playerlinkTo(animstruct.cam, "tag_player");
    player playerhide();
  }
}

#using_animtree("script_model");

function create_cam() {
  model = spawn("script_model", self.origin);
  model setModel("tag_origin");
  model forcenetfieldhighlod(1);
  model useanimtree(#animtree);
  model.animname = "endingCam";
  return model;
}

function function_282fe63fda676f90() {
  animstruct = spawnStruct();
  animstruct.angles = (0, 0, 0);
  animstruct.origin = (0, 0, 0);
  animstruct.cam = animstruct create_cam();
  animstruct.cam.angles = animstruct.angles;
  ending_viewing_players_setup(animstruct);
  animstruct.cam movez(128, 4, 0.3);
  wait 3;
  return animstruct.cam;
}

function function_381ff4943e4535f4() {
  level.mercymatchending_time = 5;
  animstruct = utility::getStruct("wm_st_c_ending_cam_attackers", "targetname");
  animstruct.cam = animstruct create_cam();
  animstruct.cam.angles = animstruct.angles;
  ending_viewing_players_setup(animstruct);
  wm_missile_st_c = getEnt("wm_missile_st_c", #targetname);
  wm_missile_st_c movez(4096, 3, 0.3);
  animstruct.cam movez(2048, 4, 0.3);
  wait 4;

  foreach(player in level.players) {
    thread game_utility::fadetoblackforplayerkeepui(player, 1, 1);
  }

  wait 1;
  setomnvarforallclients("post_game_state", 12);

  foreach(player in level.players) {
    thread game_utility::fadetoblackforplayerkeepui(player, 0, 1);
  }

  wait 5;
  wait 6;
  return animstruct.cam;
}

function function_1d049dd706c91e2e() {
  struct = utility::getStructArray("mp_jup_dam_heli_spawn", "targetname")[0];
  spawndata = spawnStruct();
  spawndata.origin = struct.origin;
  spawndata.angles = struct.angles;
  endstruct = spawnStruct();
  endstruct.origin = struct.origin + (0, 100, 0);
  endstruct.angles = struct.angles;
  vehicle = vehicle::spawn("veh9_blima", spawndata);
  vehicle setscriptablepartstate("running_lights", "on");
  vehicle.animname = "blima";
  vehicle.path_start_info = spawnStruct();
  vehicle.path_start_info.speed = 85;
  vehicle thread vehicle_paths::vehicle_paths_helicopter(endstruct);
  animstruct = utility::getStruct("attackers_fail_outro_cam_1", "targetname");
  animstruct.cam = animstruct create_cam();
  animstruct.cam.angles = animstruct.angles;
  sam_struct = utility::getStruct("samsite_loc_cinematic", "targetname");
  turret = samsite::function_5772afed0d0a7557(sam_struct, "military_samsite_01_rig_skeleton_war_mode_mp");
  samsite::function_e223076ba8697313(turret);
  missile_fired = turret.missile1;
  turret.target_entity = vehicle;
  turret settargetentity(turret.target_entity);
  ending_viewing_players_setup(animstruct);
  animstruct.cam movez(128, 10, 0.3);
  wait 2;
  turret thread samsite::function_c6f769c78c2e9b12();
  wait 1;
  struct = utility::getStruct("attackers_fail_outro_cam_2", "targetname");
  animstruct.cam.origin = struct.origin;
  animstruct.cam.angles = struct.angles;
  wait 1.25;
  playFX(utility::getfx("veh_jup_razorback_explosion"), missile_fired.origin, anglesToForward(missile_fired.angles), anglestoup(missile_fired.angles));
  missile_fired hide();
  vehicle vehphys_crash();
  vehicle setscriptablepartstate("engine", "on");
  vehicle setscriptablepartstate("damageHeavy", "lowSpeed");
  vehicle setscriptablepartstate("damageEngine", "explode");
  wait 3.5;
  return animstruct.cam;
}

function spawninfilvehicle(struct) {
  spawnpos = struct.origin;
  spawnang = struct.angles;
  model = "veh9_mil_air_heli_blima_mp";
  vehicleassetname = "veh9_mil_air_heli_blima_physics_mp";
  vehicle = spawnVehicle(model, "wmHeliOutro", vehicleassetname, spawnpos, spawnang);
  vehicle.animname = "blima";
  vehicle setCanDamage(0);

  if(vehicle vehicle_isphysveh()) {
    vehicle function_d2b8ee2e1275daaf(1);
    vehicle vehphys_forcekeyframedmotion();
  } else {
    vehicle notsolid();
  }

  vehicle hidepart("tag_main_rotor_blade_01");
  vehicle hidepart("tag_main_rotor_blade_02");
  vehicle hidepart("tag_main_rotor_blade_03");
  vehicle hidepart("tag_main_rotor_blade_04");
  vehicle hidepart("tag_tail_rotor_blade_01");
  vehicle hidepart("tag_tail_rotor_blade_02");
  vehicle hidepart("tag_tail_rotor_blade_03");
  vehicle hidepart("tag_tail_rotor_blade_04");
  return vehicle;
}

function function_731f473342cf25bb(animstruct) {
  animstruct = utility::getStructArray("wm_attackers_win_camera", "targetname")[0];
  animstruct.cam = animstruct create_cam();
  animstruct.cam.angles = animstruct.angles;
  ending_viewing_players_setup(animstruct);
  ai_mp_controller::init();
  setDvar(@ "scr_starsystem", 0);

  foreach(player in level.players) {
    thread game_utility::fadetoblackforplayerkeepui(player, 1, 0);
  }

  while(!isDefined(level.agentarray) || level.agentarray.size == 0) {
    waitframe();
  }

  while(!isDefined(level.var_71a38c386291491e)) {
    waitframe();
  }

  while(!isDefined(level.players) || level.players.size == 0) {
    waitframe();
  }

  level.var_df336712f37ebfc0 = 1;
  level.var_fe60ebaf5e21a892 = 1;
  setDvar(@ "scr_heliverticaloffset", 2000);
  ai_mp_controller::function_73f5a63cb36c4c7(["reinforcements"]);
  heli_struct = utility::getStructArray("attacker_reinforcements_goal", "targetname")[0];
  level.gamemodebundle.var_73b2e4fedf5cd267 = 1;
  level.var_6c24585cf7e38ab9 = "pmc";
  agents_heli = undefined;

  if(level.var_5261767313e4e145) {
    agents_heli = [[utility::getsharedfunc(#"heli", #"requestReinforcements")]](6, heli_struct.origin, "high", "reinforcements", "debug", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, %"hash_5b1746f66e66db96");
  }

  if(!isDefined(agents_heli)) {
    return 0;
  }

  foreach(player in level.players) {
    thread game_utility::fadetoblackforplayerkeepui(player, 0, 1);
  }

  vehicle = agents_heli[0].vehicle;
  up = -250;
  left = -250;
  animstruct.cam linkTo(vehicle, "tag_origin", (up, left, 0), (0, 30, 0));
  wait 4;
  up = 75;
  left = -175;
  animstruct.cam unlink();
  animstruct.cam linkTo(vehicle, "tag_origin", (up, left, -70), (0, 110, 0));
  wait 10;
  animstruct.cam unlink();
  nextcam = utility::getStruct("wm_attackers_win_camera_2", "targetname");
  animstruct.cam.origin = nextcam.origin;
  animstruct.cam.angles = nextcam.angles;
  animstruct.cam movex(128, 20);
  wait 14;
  return animstruct.cam;
}