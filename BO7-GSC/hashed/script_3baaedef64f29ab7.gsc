/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3baaedef64f29ab7.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_21f6168ac622f17e;
#using script_2bf5529af94c9a0;
#using scripts\common\hud_util;
#using scripts\common\save;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\mp_agent;

#namespace namespace_60d9b3cbf41663fe;

function function_2483b121e333ef42() {}

function function_4b3fd3d4202ec8f8() {
  coop::function_dd1f5272db910886("sat_gemini_intro_antechamber", {
    #timeout: 55, #flag: "flag_gemini_intro_igc_complete"});
}

function function_fceaec8de110530e() {}

function function_feef0debc2d0f945() {}

function function_b4dbb2fd9f18d56f() {
  level endon(#"OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  activity_instance = self;
  animnode = utility::getStruct("sat_cin_gem_cabin_interior", "targetname");
  animnode thread scene::play(undefined, "moment1");
  waitframe();
  var_385866d7cc3ecdec = animnode scene::get_entity("alex_mem");
  level notify(#"hash_323ddea58a826636", level.players[0].team, [var_385866d7cc3ecdec]);
  utility::flag_wait("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");
  utility::flag_wait("flag_transit_fx_complete");
  animnode scene::stop();
  animnode scene::cleanup();
  function_b4dbb3fd9f18d7a2();
}

function function_b4dbb3fd9f18d7a2() {
  level endon(#"OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  activity_instance = self;
  animnode = utility::getStruct("sat_cin_gem_cabin_interior", "targetname");
  animnode thread scene::play(undefined, "moment2");
  waitframe();
  var_385866d7cc3ecdec = animnode scene::get_entity("alex_color");
  level notify(#"hash_323ddea58a826636", level.players[0].team, [var_385866d7cc3ecdec]);
}

function function_e69924b8c42425bd(var_fa22d0bbbc3e3065) {
  animnode = utility::getStruct("sat_cin_gem_cabin_capture_point_monitors_" + var_fa22d0bbbc3e3065, "targetname");
  animnode thread scene::play(undefined, "idle_start");
}

function function_5896811a3fcd56ae(var_fa22d0bbbc3e3065) {
  animnode = utility::getStruct("sat_cin_gem_cabin_capture_point_monitors_" + var_fa22d0bbbc3e3065, "targetname");
  animnode scene::stop();
  animnode scene::cleanup();
}

function function_ebedec484bba1d7e(var_fa22d0bbbc3e3065, shot_num) {
  shot_name = "shot_" + shot_num;
  scene_name = "sat_cin_gem_cabin_capture_point_" + var_fa22d0bbbc3e3065;
  animnode = utility::getStruct(scene_name, "targetname");

  if(isDefined(animnode)) {
    animnode scene::stop();
    animnode scene::cleanup();
    animnode thread scene::play(undefined, shot_name);

    if(shot_num == 1) {
      function_72f9fa7b28c29621(animnode);
    }

    if(shot_num == 2) {
      function_72f9fa7b28c29621(animnode);

      if(var_fa22d0bbbc3e3065 == "memory01") {
        var_57b3fa4eb64deb8c = utility::getStruct("sat_cin_gem_cabin_capture_point_monitors_memory01", "targetname");
        var_57b3fa4eb64deb8c scene::play(undefined, "path_2");
        var_57b3fa4eb64deb8c thread scene::play(undefined, "idle_end_3");
      }
    }

    if(shot_num == 3) {
      function_72f9fa7b28c29621(animnode);

      if(var_fa22d0bbbc3e3065 == "memory04") {
        utility::exploder("vfx_cabin_chimney_fire");
        wait 3.5;
      } else {
        wait 11;
      }

      wait 2;
      function_f9584ca9e9ff1987();

      if(utility::flag("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE")) {
        thread function_90d639e056bfd892();
      }

      var_24de0c4121762f28 = 1;

      while(var_24de0c4121762f28 <= 3) {
        var_5f81aced2f5d2e51 = utility::getStruct("cabin_center_struct", "targetname");
        earthquake(randomfloatrange(0.1, 0.175), randomfloatrange(0.4, 0.5), var_5f81aced2f5d2e51.origin, 300);
        playrumbleonposition("artillery_rumble_light", var_5f81aced2f5d2e51.origin);
        isleft = randomint(2);

        if(isleft) {
          var_ec17f5361cdb1c12 = randomintrange(1, 10);
          var_8e0d193026f2ec25 = "e_cabin_exit_screen_l" + var_ec17f5361cdb1c12;
        } else {
          var_da83c2a57231025f = randomintrange(1, 8);
          var_8e0d193026f2ec25 = "e_cabin_exit_screen_r" + var_da83c2a57231025f;
        }

        current_state = function_781f3df044bf48f2(var_8e0d193026f2ec25, "targetname");

        if(isDefined(current_state)) {
          if(current_state == "kagan") {
            function_d988510d954aa7d6(var_8e0d193026f2ec25, "targetname", var_fa22d0bbbc3e3065);
            var_71815dc2a6a865b = int(var_fa22d0bbbc3e3065[7]);
            save::function_1c77864e253647fc().var_a3ca35c5620cd80c[var_71815dc2a6a865b][save::function_1c77864e253647fc().var_a3ca35c5620cd80c[var_71815dc2a6a865b].size] = var_8e0d193026f2ec25;
            var_24de0c4121762f28 += 1;
          }
        }

        wait randomfloatrange(0.25, 0.5);
      }

      wait 5;
      function_72f9fa7b28c29621(animnode);
      animnode scene::stop();
      animnode scene::cleanup();
    }
  }
}

function function_ae926e8ad8d5062() {
  level utility::flag_wait("flag_cabin_barrage_flood_begin");
  var_9498424596754b4f = function_acc43dc147944b55("sn_cabin_exit_screen", "script_noteworthy");

  foreach(screen in var_9498424596754b4f) {
    if(screen getscriptableparthasstate("screen", "kagan")) {
      screen setscriptablepartstate("screen", "kagan");
    }

    wait 0.2;
  }
}

function function_f9584ca9e9ff1987() {
  var_cb12be9f77db49a4 = utility::getStruct("sat_cin_gem_cabin_interior", "targetname");
  var_6482479baf7a9f29 = var_cb12be9f77db49a4.scenedata.sceneroot scene::get_entity("alex_mem");

  if(isDefined(var_6482479baf7a9f29)) {
    var_6482479baf7a9f29 hide();
    waitframe();

    if(isDefined(var_6482479baf7a9f29)) {
      var_6482479baf7a9f29 show();
    }

    wait 0.5;

    if(isDefined(var_6482479baf7a9f29)) {
      var_6482479baf7a9f29 hide();
    }

    waitframe();

    if(isDefined(var_6482479baf7a9f29)) {
      var_6482479baf7a9f29 show();
    }

    waitframe();

    if(isDefined(var_6482479baf7a9f29)) {
      var_6482479baf7a9f29 hide();
    }

    waitframe();

    if(isDefined(var_6482479baf7a9f29)) {
      var_6482479baf7a9f29 show();
    }
  }
}

function function_72f9fa7b28c29621(animnode) {
  waitframe();

  if(isDefined(animnode)) {
    var_d12e01290cd2c4e5 = animnode.scenedata.sceneroot scene::get_entity("david");
    var_ab0ed7b43cdd777f = animnode.scenedata.sceneroot scene::get_entity("alex");

    if(isDefined(var_d12e01290cd2c4e5)) {
      var_f1bc84eec0475064 = var_d12e01290cd2c4e5 gettagorigin("J_SpineUpper");

      if(isDefined(var_ab0ed7b43cdd777f)) {
        var_2e4f7d83491a7676 = var_ab0ed7b43cdd777f gettagorigin("J_SpineUpper");
        var_33b2d9ad02e1eaf9 = ((var_f1bc84eec0475064[0] + var_2e4f7d83491a7676[0]) / 2, (var_f1bc84eec0475064[1] + var_2e4f7d83491a7676[1]) / 2, (var_f1bc84eec0475064[2] + var_2e4f7d83491a7676[2]) / 2);
      } else {
        var_33b2d9ad02e1eaf9 = var_f1bc84eec0475064;
      }
    } else {
      var_33b2d9ad02e1eaf9 = animnode.origin;
    }

    playFX(level._effect["memory_cradle_dissipate_1"], var_33b2d9ad02e1eaf9);
    level notify(#"hash_323ddea58a826636", level.players[0].team, [var_d12e01290cd2c4e5, var_ab0ed7b43cdd777f]);
  }
}

function function_90d639e056bfd892() {
  animnode = utility::getStruct("sat_cin_gem_cabin_interior", "targetname");
  var_6482479baf7a9f29 = animnode.scenedata.sceneroot scene::get_entity("alex_mem");

  if(isDefined(var_6482479baf7a9f29)) {
    var_afb881460a65a72d = var_6482479baf7a9f29 gettagorigin("J_SpineUpper");
    waitframe();
    playFX(level._effect["conceal_mist_1"], var_afb881460a65a72d);
    wait 0.5;
  }

  utility::flag_set("flag_transit_fx_complete");
}

function function_726ff0a78381177c() {
  animnode = utility::getStruct("sat_cin_gem_cabin_capture_point_memory04", "targetname");

  if(isDefined(animnode)) {
    animnode thread scene::play(undefined, "shot_3");
    createnavrepulsor("sat_cin_gem_cabin_capture_point_memory04" + "_repulsor", 0, animnode.origin, 50);

    if(!isDefined(level.var_492a62fa4feeaff3)) {
      level.var_492a62fa4feeaff3 = [];
    }

    level.var_492a62fa4feeaff3[level.var_492a62fa4feeaff3.size] = "sat_cin_gem_cabin_capture_point_memory04" + "_repulsor";
  }
}

function function_3c2213f6d95e7249() {
  var_9db52a30fc7a094e = 1;

  while(var_9db52a30fc7a094e <= 3) {
    scene_name = "sat_cin_gem_cabin_capture_point_memory0" + var_9db52a30fc7a094e;
    animnode = utility::getStruct(scene_name, "targetname");

    if(isDefined(animnode)) {
      animnode thread scene::play(undefined, "shot_3");
      createnavrepulsor(scene_name + "_repulsor", 0, animnode.origin, 50);

      if(!isDefined(level.var_492a62fa4feeaff3)) {
        level.var_492a62fa4feeaff3 = [];
      }

      level.var_492a62fa4feeaff3[level.var_492a62fa4feeaff3.size] = scene_name + "_repulsor";
    }

    var_9db52a30fc7a094e += 1;
  }
}

function function_ec29754525c1de62() {
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[1] = [];
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[2] = [];
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[3] = [];
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[4] = [];
  function_d988510d954aa7d6("sn_cabin_exit_screen", "script_noteworthy", "kagan");
}

function function_21c9e40d5c20c5da() {
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[1] = [];
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[2] = [];
  save::function_1c77864e253647fc().var_a3ca35c5620cd80c[3] = [];
  function_d988510d954aa7d6("sn_cabin_exit_screen", "script_noteworthy", "kagan");

  foreach(var_33ba41fa118d49ff in save::function_1c77864e253647fc().var_a3ca35c5620cd80c[4]) {
    if(isDefined(var_33ba41fa118d49ff)) {
      function_d988510d954aa7d6(var_33ba41fa118d49ff, "targetname", "memory04");
    }
  }
}

function function_6babdc48cee69335() {
  function_d988510d954aa7d6("sn_cabin_exit_screen", "script_noteworthy", "kagan");
  var_6d54ce75a99dcf54 = [1, 2, 3, 4];

  foreach(var_71815dc2a6a865b in var_6d54ce75a99dcf54) {
    foreach(var_33ba41fa118d49ff in save::function_1c77864e253647fc().var_a3ca35c5620cd80c[var_71815dc2a6a865b]) {
      if(isDefined(var_33ba41fa118d49ff)) {
        var_fa22d0bbbc3e3065 = "memory0" + var_71815dc2a6a865b;
        function_d988510d954aa7d6(var_33ba41fa118d49ff, "targetname", var_fa22d0bbbc3e3065);
      }
    }
  }
}

function function_a974af795d487a10() {}

function function_e176d21ff78c394e() {
  level utility::flag_wait("OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  var_2f5da18ca77fd591 = ["sat_cin_gem_cabin_interior", "sat_cin_gem_cabin_capture_point_memory01", "sat_cin_gem_cabin_capture_point_memory02", "sat_cin_gem_cabin_capture_point_memory03", "sat_cin_gem_cabin_capture_point_memory04"];

  foreach(scene_name in var_2f5da18ca77fd591) {
    animnode = utility::getStruct(scene_name, "targetname");

    if(isDefined(animnode)) {
      animnode scene::stop();
      animnode scene::cleanup();
    }
  }
}

function function_d478e7dd31b2c66c() {}

function function_faa67b2e7f82331a() {
  thread function_be46e087ed9e17ec("sat_cin_gem_zmb_sdlr_takedown01", "e_prison_zmb_sdlr_takedown_zombie01", "e_prison_zmb_sdlr_takedown_zombie02");
  thread function_be46e087ed9e17ec("sat_cin_gem_zmb_sdlr_takedown01_3", "e_prison_zmb_sdlr_takedown_3_zombie01", "e_prison_zmb_sdlr_takedown_3_zombie02");
  thread function_be46e087ed9e17ec("sat_cin_gem_zmb_sdlr_takedown01_4", "e_prison_zmb_sdlr_takedown_4_zombie01", undefined);
}

function function_be46e087ed9e17ec(targetname, var_9426a039d066ed12, var_26fcb6d7b61e1475) {
  var_a278da0514a13beb = [];

  if(isDefined(var_9426a039d066ed12)) {
    zombie01 = function_1f511c659db6beaf("zombie01", var_9426a039d066ed12, "sat_spawner_zombie_base_sm_friend");
    zombie01.ignoreme = 1;
    var_a278da0514a13beb[var_a278da0514a13beb.size] = zombie01;
  }

  if(isDefined(var_26fcb6d7b61e1475)) {
    zombie02 = function_1f511c659db6beaf("zombie02", var_26fcb6d7b61e1475, "sat_spawner_zombie_base_sm_friend");
    zombie02.ignoreme = 1;
    var_a278da0514a13beb[var_a278da0514a13beb.size] = zombie02;
  }

  if(var_a278da0514a13beb.size == 0) {
    return;
  }

  animnode = utility::getStruct(targetname, "targetname");
  animnode scene::function_26e9262444e640fb(animnode, "grunt_fire", "grunt_soldier");
  animnode scene::function_26e9262444e640fb(animnode, "weapon_unlink", "grunt_soldier");
  animnode childthread function_197b363286de2722("grunt_fire", "weapon_unlink");
  animnode scene::play(var_a278da0514a13beb);

  foreach(zombie in var_a278da0514a13beb) {
    zombie.allowdeath = 1;
    zombie.ignoreme = 0;
    function_93472d1aa865b3d(zombie);
  }
}

function function_197b363286de2722(var_561ef61b40cd7546, var_fa033c1b560b915b) {
  animnode = self;
  animnode waittill(var_561ef61b40cd7546);

  for(var_26d90de20d9240d4 = undefined; !isDefined(var_26d90de20d9240d4); var_26d90de20d9240d4 = animnode scene::get_entity("prop_wpn")) {}

  fire_rate = randomintrange(6, 12);
  i = 0;

  while(i <= fire_rate) {
    playFXOnTag(level._effect["vfx_sat_core_weapons_muz_ar"], var_26d90de20d9240d4, "tag_flash");
    i++;
    wait randomfloatrange(0, 0.6);
  }

  animnode waittill(var_fa033c1b560b915b);
  var_26d90de20d9240d4 unlink();
}

function function_d2d62306b039f4e8() {
  foreach(player in level.players) {
    player thread hud_util::fade_out(0, "white");
    level utility::flag_wait("flag_gemini_cabin_exit_igc_complete");
    player thread hud_util::fade_in(1, "white");
  }
}

function function_d90053228ff20554(var_39ae44a13ef5cd04 = 0.3) {
  foreach(player in level.players) {
    player thread function_47cc67625e9a5c55(var_39ae44a13ef5cd04);
  }
}

function private function_47cc67625e9a5c55(var_39ae44a13ef5cd04) {
  self allowmovement(0);
  self setdemeanorviewmodel("relaxed", "sat_ges_demeanor_relaxed_gundown_gem");
  wait var_39ae44a13ef5cd04;
  self allowmovement(1);
  self setdemeanorviewmodel("normal");
  currentweapon = self getcurrentweapon();

  if(!isDefined(currentweapon) || isnullweapon(currentweapon)) {
    if(isDefined(self.primaryweapons[0])) {
      inventory_utility::_switchtoweaponimmediate(self.primaryweapons[0]);
      return;
    }

    inventory_utility::_switchtoweaponimmediate(self.var_cc1262e66dbb1c79);
  }
}

function function_93472d1aa865b3d(var_ea616919227739f) {
  s_underground_breakable_barrier_01 = utility::getStruct("s_underground_breakable_barrier_01", "targetname");
  var_3f29c07af2f6e5e1 = utility::getStructArray("s_underground_breakable_barrier_01_att_point", "targetname");
  var_bb4c566ae5fb39a5 = getEnt("v_minecarts_soldiers_center", #targetname);
  var_ea616919227739f.attractor = var_ea616919227739f zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_underground_breakable_barrier_01, 1, 2500, 1, undefined, undefined, 0, undefined, 1);
  zombie_attractor_manager::function_a46b4b348405aec3(var_ea616919227739f.attractor, var_3f29c07af2f6e5e1);
  utility::flag_wait("flag_underground_barrier_01_opened");
  var_ea616919227739f zombie_attractor_manager::function_dcfb4c31f1d97cd2(s_underground_breakable_barrier_01);
  var_ea616919227739f function_dd3b2de3b28ea995(0, var_bb4c566ae5fb39a5);
}

function function_48d06e75c2be0143(var_ddbf287e41d23aa3) {
  door_left = getEnt("e_underground_cart_door_l", #targetname);
  door_right = getEnt("e_underground_cart_door_r", #targetname);
  door_clip = getEntArray("e_underground_cart_door_clip", #targetname);
  var_8292cda5bdb0f339 = getEntArray("e_underground_cart_door_clip_outer", #targetname);
  zombie01 = function_1f511c659db6beaf("zombie01", "slot_1", "sat_spawner_zombie_base_sm_friend");
  zombie02 = function_1f511c659db6beaf("zombie02", "slot_2", "sat_spawner_zombie_base_sm_friend");
  zombie03 = function_1f511c659db6beaf("zombie03", "slot_3", "sat_spawner_zombie_base_sm_friend");
  zombie04 = function_1f511c659db6beaf("zombie04", "slot_4", "sat_spawner_zombie_base_sm_friend");
  door_left.animname = "door_left";
  door_right.animname = "door_right";
  var_7b4b8530ea8bd61e = [zombie01, zombie02, zombie03, zombie04, door_left, door_right];
  animnode = utility::getStruct("sat_cin_gem_prison_horde_takedown_barricade", "targetname");
  animnode thread scene::play(var_7b4b8530ea8bd61e, "loop");

  if(isDefined(door_clip.size > 0)) {
    foreach(clip in door_clip) {
      clip disconnectPaths();
    }
  }

  if(var_8292cda5bdb0f339.size > 0) {
    foreach(clip in var_8292cda5bdb0f339) {
      clip disconnectPaths();
    }
  }

  utility::flag_wait_all("flag_underground_completed", "flag_prison_underground_soldiers_defeated");
  level thread function_3a7e75d644a65801(door_clip, 5);
  level thread function_3a7e75d644a65801(var_8292cda5bdb0f339, 9);
  wait var_ddbf287e41d23aa3;
  utility::flag_set("flag_underground_barrier_01_opened");
  animnode scene::play(var_7b4b8530ea8bd61e, "exit");

  if(isDefined(zombie01)) {
    zombie01.allowdeath = 1;
  }

  if(isDefined(zombie02)) {
    zombie02.allowdeath = 1;
  }

  if(isDefined(zombie03)) {
    zombie03.allowdeath = 1;
  }

  if(isDefined(zombie04)) {
    zombie04.allowdeath = 1;
  }

  utility::flag_set("flag_underground_barrier_01_scene_complete");
}

function function_3a7e75d644a65801(var_f3cdd59f4ee57b9b, n_delay) {
  wait n_delay;

  if(var_f3cdd59f4ee57b9b.size > 0) {
    foreach(clip in var_f3cdd59f4ee57b9b) {
      clip connectpaths();
      clip delete();
    }
  }
}

function function_5532680730d3b31c() {}

function function_851e601bc3ae7892() {
  coop::function_dd1f5272db910886("sat_gemini_exfil", {
    #var_6365704237b3e0fc: "black", #countdown: 0, #timeout: 13, #flag: "flag_gemini_exfil_igc_complete"});
}

function function_aeae71492a407d74() {}

function function_cb9480378a489439(var_1861bb0ab1c8aef6, struct_angles, var_cf74e78593bc6943) {
  animnode = spawnStruct();
  animnode.origin = var_1861bb0ab1c8aef6;
  animnode.angles = struct_angles;
  animnode scene::set_scriptbundle(var_cf74e78593bc6943);
  return animnode;
}

function function_1f511c659db6beaf(anim_name, var_88200202b7a1d7ef, aitype) {
  if(isDefined(var_88200202b7a1d7ef)) {
    spawn_struct = utility::getStruct(var_88200202b7a1d7ef, "targetname");
  } else {
    spawn_struct = spawnStruct();
    spawn_struct.origin = (0, 0, 0);
  }

  if(isDefined(spawn_struct)) {
    var_ea616919227739f = mp_agent::spawnnewagentaitype(aitype, spawn_struct.origin, spawn_struct.angles, level.players[0].team);

    if(isDefined(var_ea616919227739f)) {
      var_ea616919227739f namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b();
      var_ea616919227739f.allowdeath = 0;
      var_ea616919227739f.animname = anim_name;
    } else {
      println("<dev string:x24>");
    }
  } else {
    println("<dev string:x5c>");
  }

  return var_ea616919227739f;
}

function function_acc43dc147944b55(var_e05019293aa77c31, var_6e5d7c646cbe3c61) {
  if(var_6e5d7c646cbe3c61 == "targetname") {
    var_a631634dbbb93ca5 = getscriptablearray(var_e05019293aa77c31, #targetname);
    var_4e210c59337060c = getentitylessscriptablearray(var_e05019293aa77c31, #targetname);
    var_9498424596754b4f = arraycombine(var_a631634dbbb93ca5, var_4e210c59337060c);
  } else {
    var_a631634dbbb93ca5 = getscriptablearray(var_e05019293aa77c31, #script_noteworthy);
    var_4e210c59337060c = getentitylessscriptablearray(var_e05019293aa77c31, #script_noteworthy);
    var_9498424596754b4f = arraycombine(var_a631634dbbb93ca5, var_4e210c59337060c);
  }

  return var_9498424596754b4f;
}

function function_d988510d954aa7d6(var_e05019293aa77c31, var_6e5d7c646cbe3c61, var_7aa2c63db4b96592) {
  var_9498424596754b4f = function_acc43dc147944b55(var_e05019293aa77c31, var_6e5d7c646cbe3c61);

  foreach(screen in var_9498424596754b4f) {
    if(screen getscriptableparthasstate("screen", var_7aa2c63db4b96592)) {
      screen setscriptablepartstate("screen", var_7aa2c63db4b96592);
    }
  }
}

function function_781f3df044bf48f2(var_e05019293aa77c31, var_6e5d7c646cbe3c61) {
  var_9498424596754b4f = function_acc43dc147944b55(var_e05019293aa77c31, var_6e5d7c646cbe3c61);

  foreach(screen in var_9498424596754b4f) {
    return screen getscriptablepartstate("screen", 1);
  }
}