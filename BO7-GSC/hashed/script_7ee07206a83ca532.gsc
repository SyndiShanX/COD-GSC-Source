/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ee07206a83ca532.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_315aa86810d944c;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4f7cbc7a2a2ba890;
#using scripts\common\anim;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\outofbounds;

#namespace namespace_e77037a743dd85d8;

function start(var_7874d79e3ff65bb0, var_418eec7606d72266, var_16c623c1071045d5, var_fe1ac3df122da8db, var_2e5955c92b3e8ee2, var_7327313b1d73e360, var_56c009b7ff2025b4, weapon_model, var_9593246a6e7bad36, var_9b6ec25b9e511c5b, var_d0812d53f902041f, var_2eb4a17fd8a5d98e, var_45d78a4bec2400d4, var_647cf261f573d7c3, var_294fc07a4fa518e, var_19b7e4d3b87878d4, var_86231b50f6a78392, var_4ff0569d91897290, player_weapon, var_f97807b5808d561b, var_7bc2a8cf7647b66b, var_8d92d02b8fbc7b39, var_39cf46d4646d8134, var_d6febfefd8e549a5) {
  level.onplayerconnect = &onplayerconnect;
  level.onplayerdisconnect = &onplayerdisconnect;
  level.modifyplayerdamage = var_fe1ac3df122da8db;
  level.var_178a5d26de1a42ca = {
    #var_d6febfefd8e549a5: var_d6febfefd8e549a5, #var_39cf46d4646d8134: var_39cf46d4646d8134, #var_8d92d02b8fbc7b39: var_8d92d02b8fbc7b39, #var_7bc2a8cf7647b66b: var_7bc2a8cf7647b66b, #var_f97807b5808d561b: var_f97807b5808d561b, #player_weapon: player_weapon, #var_4ff0569d91897290: var_4ff0569d91897290, #var_86231b50f6a78392: var_86231b50f6a78392, #var_19b7e4d3b87878d4: var_19b7e4d3b87878d4, #var_294fc07a4fa518e: var_294fc07a4fa518e, #var_647cf261f573d7c3: var_647cf261f573d7c3, #var_45d78a4bec2400d4: var_45d78a4bec2400d4, #var_2eb4a17fd8a5d98e: var_2eb4a17fd8a5d98e, #var_d0812d53f902041f: var_d0812d53f902041f, #var_9b6ec25b9e511c5b: var_9b6ec25b9e511c5b, #var_9593246a6e7bad36: var_9593246a6e7bad36, #weapon_model: weapon_model, #var_56c009b7ff2025b4: var_56c009b7ff2025b4, #var_7327313b1d73e360: var_7327313b1d73e360, #var_2e5955c92b3e8ee2: var_2e5955c92b3e8ee2, #var_fe1ac3df122da8db: var_fe1ac3df122da8db, #var_16c623c1071045d5: var_16c623c1071045d5, #var_418eec7606d72266: var_418eec7606d72266, #var_7874d79e3ff65bb0: var_7874d79e3ff65bb0
  };
  level.var_c353408e1112dca = getdvarint(@ "hash_dfc28ba505e748e6", 0);
  level._effect["vfx_muzzle_flash"] = loadfxasset(level.var_178a5d26de1a42ca.var_39cf46d4646d8134 ?? "vfx_t10_core_weapons_muz_ar_able18");
  level._effect["swim_exit_water"] = loadfxasset(level.var_178a5d26de1a42ca.var_7bc2a8cf7647b66b ?? "vfx_iw9_core_swimming_swim_exit_water_screen");
  level._effect["swim_enter_water"] = loadfxasset(level.var_178a5d26de1a42ca.var_8d92d02b8fbc7b39 ?? "vfx_iw9_core_swimming_swim_submerge_bubbles_2");
  [[var_16c623c1071045d5]]();

  if(!namespace_ea83ef75335221dd::function_1213863ac8d76692()) {
    function_54c3798923acad54();
    level.var_7718711414cd6c5b = [[var_7874d79e3ff65bb0]]();
    namespace_ea83ef75335221dd::function_6ab87ad1143eed0b(level.var_7718711414cd6c5b);
  }
}

function function_c8ae0e55058400d6() {
  return animation::get_scr_animlength("flyby_cam", "mp_vm_benchmark");
}

function private onplayerconnect(player) {
  if(isbot(player)) {
    return;
  }

  player endon(#"disconnect");
  thread function_92dd64e788a3774e(player);
  player waittill(#"spawned");

  if(!namespace_ea83ef75335221dd::function_1213863ac8d76692()) {
    [[level.var_178a5d26de1a42ca.var_418eec7606d72266]](player);
    thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 0);
    player utility::ent_flag_wait("loading_over");
    player utility::hidehudenable();
    player.team = "allies";
    player.sessionstate = "playing";
    player.safefromnuke = 1;
    player disableweapons();
    player lerpfovscalefactor(0, 0);
    outofbounds::enableoobimmunity(player);
    level.player = player;
    thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1.5);
    benchmark_start(player);
  } else {
    player thread function_6115141f6bfa117f();
  }

  thread namespace_ea83ef75335221dd::function_5417055af82bab24(player);
}

function private function_6115141f6bfa117f() {
  self endon(#"disconnect");
  wait 1;

  if(level.prematchallowfunc) {
    self[[level.prematchallowfunc]](1);
  }
}

function private benchmark_start(player) {
  player endon(#"disconnect");

  namespace_ea83ef75335221dd::function_e921e44aeeb73adb(player);

  level utility::flag_set("benchmark_start");

  if(namespace_ea83ef75335221dd::isdevbuild() && getdvarint(@ "hash_a6580d9de6607747", 0) == 1) {
    namespace_ea83ef75335221dd::function_87f27a2fe82b85da(0, 1);
    wait 1;
    namespace_ea83ef75335221dd::function_2544b8c262fb0f68();
    return;
  }

  thread function_6a0bf2b123990fd0(player);
  thread namespace_ea83ef75335221dd::function_424726511ca50e8a(player, level.var_7718711414cd6c5b);
}

function private onplayerdisconnect(player) {
  var_16b0da908752b6d4 = getaiarray();

  if(!gamelogic_mp::function_45db3a140da5f4b1(player) && var_16b0da908752b6d4 && var_16b0da908752b6d4.size > 0) {
    foreach(agent in var_16b0da908752b6d4) {
      agent agent_utils::despawnagent();
    }
  }

  player lerpfovscalefactor(1, 0);
  namespace_ea83ef75335221dd::function_f9d0dfe3ff7db515();
}

function private function_92dd64e788a3774e(player) {
  player endon(#"disconnect");

  while(true) {
    player waittill(#"luinotifyserver", msg, value);

    if(msg == "versus_done") {
      player utility::ent_flag_set("loading_over");
      break;
    }
  }
}

#using_animtree("script_model");

function private function_6a0bf2b123990fd0(player) {
  player endon(#"disconnect");
  starting_origin = getdvarvector(@ "hash_b9eb2905496c9a49", level.var_178a5d26de1a42ca.var_2e5955c92b3e8ee2 ?? getclosestpointonnavmesh((0, 0, 0)));
  starting_angles = getdvarvector(@ "hash_c6265673c0f0dbd7", level.var_178a5d26de1a42ca.var_7327313b1d73e360 ?? (0, 0, 0));
  starting_node = utility::spawn_tag_origin(starting_origin, starting_angles);
  player setOrigin(starting_node.origin);
  player setplayerangles(starting_node.angles);
  player playerhide();

  if(isanimation(level.var_178a5d26de1a42ca.var_9593246a6e7bad36)) {
    var_2850c83e44ce1406 = getanimname(level.var_178a5d26de1a42ca.var_9593246a6e7bad36);
    level.scr_animtree["player_rig"] = #animtree;
    level.scr_animname["player_rig"]["mp_vm_benchmark"] = var_2850c83e44ce1406;
    level.scr_anim["player_rig"]["mp_vm_benchmark"] = level.var_178a5d26de1a42ca.var_9593246a6e7bad36;
    level.scr_eventanim["player_rig"]["mp_vm_benchmark"] = % "mp_vm_benchmark";
    level.scr_viewmodelanim["player_rig"]["mp_vm_benchmark"] = var_2850c83e44ce1406;
  } else {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(level.var_178a5d26de1a42ca.var_56c009b7ff2025b4) || !modelexists(level.var_178a5d26de1a42ca.var_56c009b7ff2025b4)) {
    assertmsg("<dev string:x4d>");
    return;
  }

  player_rig = spawn("script_model", starting_node.origin);
  player_rig.animname = "player_rig";
  player_rig setModel(level.var_178a5d26de1a42ca.var_56c009b7ff2025b4);
  player_rig.angles = starting_node.angles;
  player_rig useanimtree(#animtree);
  player_weapon = function_c0af9afe4efc1ad2(player_rig);

  if(isDefined(player_weapon)) {
    setomnvar("ui_benchmark_gun_model_ent", player_weapon);
  }

  function_e64409e068b0e08f();

  if(!level.var_c353408e1112dca) {
    flyby_cam = spawn("script_model", starting_node.origin);
    flyby_cam.animname = "flyby_cam";
    flyby_cam setModel(level.var_178a5d26de1a42ca.var_56c009b7ff2025b4);
    flyby_cam.angles = starting_node.angles;
    flyby_cam useanimtree(#animtree);
    flyby_cam hideallparts();
    var_3db3cad511806fd3 = namespace_ea83ef75335221dd::function_50caa57b4077d26f(level.var_178a5d26de1a42ca.var_86231b50f6a78392, level.var_178a5d26de1a42ca.var_4ff0569d91897290, 1, level.var_178a5d26de1a42ca.var_294fc07a4fa518e, level.var_178a5d26de1a42ca.var_19b7e4d3b87878d4);
    player.animname = "flyby_cam";
    player playerlinktoabsolute(flyby_cam, "tag_player");
    starting_node animation::anim_first_frame_solo(flyby_cam, "mp_vm_benchmark");
    starting_node thread animation::anim_single_solo(flyby_cam, "mp_vm_benchmark");
    fade_out_time = level.fade_out_time ?? 0.5;
    wait function_c8ae0e55058400d6() - fade_out_time;
    namespace_ea83ef75335221dd::function_1575e6db0bcbad11(0.5);
    wait fade_out_time;

    if(isDefined(var_3db3cad511806fd3)) {
      var_3db3cad511806fd3 agent_utils::despawnagent();
    }

    namespace_ea83ef75335221dd::function_157210286b7849ce(1);
  }

  player.animname = "player_rig";
  player playerlinktoabsolute(player_rig, "tag_player");
  starting_node animation::anim_first_frame_solo(player_rig, "mp_vm_benchmark");

  if(isanimation(level.var_178a5d26de1a42ca.var_9b6ec25b9e511c5b)) {
    player_rig animation::anim_first_frame_solo(player_weapon, "mp_vm_benchmark", "j_gun");
    player_rig thread animation::anim_single_solo(player_weapon, "mp_vm_benchmark", "j_gun");
  }

  starting_node thread animation::anim_single_solo(player_rig, "mp_vm_benchmark");
}

function private function_c0af9afe4efc1ad2(player_rig) {
  if(!isDefined(level.var_178a5d26de1a42ca.weapon_model) || !modelexists(level.var_178a5d26de1a42ca.weapon_model)) {
    assertmsg("<dev string:x8a>");
    return;
  }

  if(isanimation(level.var_178a5d26de1a42ca.var_9b6ec25b9e511c5b)) {
    level.scr_animtree["player_weapon"] = #animtree;
    level.scr_anim["player_weapon"]["mp_vm_benchmark"] = level.var_178a5d26de1a42ca.var_9b6ec25b9e511c5b;
    level.scr_animname["player_weapon"]["mp_vm_benchmark"] = getanimname(level.var_178a5d26de1a42ca.var_9b6ec25b9e511c5b);
    level.scr_eventanim["player_weapon"]["mp_vm_benchmark"] = % "mp_vm_benchmark";
  } else {
    assertmsg("<dev string:xc0>");
  }

  player_weapon = spawn("script_model", (0, 0, 0));
  player_weapon setModel(level.var_178a5d26de1a42ca.weapon_model);
  player_weapon useanimtree(#animtree);
  player_weapon.animname = "player_weapon";
  player_weapon linkTo(player_rig, "j_gun", (0, 0, 0), (0, 0, 0));
  return player_weapon;
}

function function_7cdd735564992994(player, custom_struct) {
  if(!isDefined(custom_struct.var_40feaa3798294c9)) {
    assertmsg("<dev string:xe9>");
    return;
  }

  thread namespace_ea83ef75335221dd::function_e1dbf0f401a5e201(custom_struct.var_40feaa3798294c9, level.var_178a5d26de1a42ca.var_2eb4a17fd8a5d98e, level.var_178a5d26de1a42ca.var_45d78a4bec2400d4, level.var_178a5d26de1a42ca.var_647cf261f573d7c3);
}

function function_9055a9e9904536bc(player, custom_struct) {
  if(!isDefined(custom_struct.sequence_func)) {
    assertmsg("<dev string:x129>");
    return;
  }

  thread namespace_6826532b84b72321::function_f79179c6b5c2f11d(player, [[custom_struct.sequence_func]]());
}

function private function_e64409e068b0e08f() {
  animation::addnotetrack_customfunction("player_weapon", "player_fire_kill", &namespace_ea83ef75335221dd::function_db2483a05fc6044, "mp_vm_benchmark");
  animation::addnotetrack_customfunction("player_weapon", "player_fire", &namespace_ea83ef75335221dd::function_9e1d9ebec2036990, "mp_vm_benchmark");
  animation::addnotetrack_customfunction("player_rig", "player_enter_water", &namespace_ea83ef75335221dd::function_2c03773097b86c22, "mp_vm_benchmark");
  animation::addnotetrack_customfunction("player_rig", "player_surface_water", &namespace_ea83ef75335221dd::function_c1c32536f7a7b08d, "mp_vm_benchmark");
  animation::addnotetrack_customfunction("player_rig", "player_exit_water", &namespace_ea83ef75335221dd::playerexitwater, "mp_vm_benchmark");
}

function private function_54c3798923acad54() {
  if(isanimation(level.var_178a5d26de1a42ca.var_d0812d53f902041f)) {
    var_2850c83e44ce1406 = getanimname(level.var_178a5d26de1a42ca.var_d0812d53f902041f);
    level.scr_animtree["flyby_cam"] = #animtree;
    level.scr_anim["flyby_cam"]["mp_vm_benchmark"] = level.var_178a5d26de1a42ca.var_d0812d53f902041f;
    level.scr_animname["flyby_cam"]["mp_vm_benchmark"] = var_2850c83e44ce1406;
    level.scr_eventanim["flyby_cam"]["mp_vm_benchmark"] = "mp_vm_benchmark";
    level.scr_viewmodelanim["flyby_cam"]["mp_vm_benchmark"] = var_2850c83e44ce1406;
    return;
  }

  level.var_c353408e1112dca = 1;
}