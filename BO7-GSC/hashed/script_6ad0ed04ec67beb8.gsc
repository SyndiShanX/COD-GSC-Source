/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ad0ed04ec67beb8.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b969242744ac2fad;

function private autoexec __init__system__() {
  system::register(#"hash_3f02a7c0d0818301", #"zm_quest", undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  level thread function_4f3f711eb132a9a5();
  level thread namespace_128f3789a284c822::function_1c6c02f0af873754();

  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  level.var_a8470892f3c411e2 = zm_quest::get_quest(#"hash_3f02a7c0d0818301");
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("super_ee_save_check");
  level utility::flag_wait("scriptables_ready");

  if(level.var_e8b776e9698cb857) {
    level utility::flag_set("rh_to_pic");
    return;
  }

  level thread namespace_128f3789a284c822::function_5b9514e060bb4725();
  level._effect["zombie_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
  level._effect["zombie_impact_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
  level._effect["rh_sisters_spawn"] = loadfxasset("vfx_sat_zm_two_sisters_spawn");
  level thread function_1b75b0db46e2f3ef();
  level thread function_60543461c0dd9ff1();
  level thread function_3451b9dd3b6b9923();
  level callback::add("zm_exfil_success", &function_2ad62ff5a4a3948c);

  level thread function_a3e4faaafa91295();
}

function private function_b72167b0aebcd512() {}

function private on_player_connect(params) {
  if(zm_save::function_1dda3554974a999e()) {
    if(self.var_e8b776e9698cb857) {
      level.var_e8b776e9698cb857 = 1;
    }
  }

  level utility::flag_set("super_ee_save_check");
}

function function_1b75b0db46e2f3ef() {
  level endon(#"game_ended");
  var_1fb0e131c89db725 = utility::getStructArray("nail_item_1");
  var_aeed8c2ff147e9bf = ["sat_cin_zm_vig_fly_sisters_dance", "sat_cin_zm_vig_fly_sisters_chalk_both"];

  foreach(str_scene in var_aeed8c2ff147e9bf) {
    scene::add_scene_func(str_scene, &function_bdfe82a43bd1c0f9, "callback_play");
  }

  s_scene = utility::array_random(var_1fb0e131c89db725);
  str_scene = utility::array_random(var_aeed8c2ff147e9bf);
  str_shot = undefined;
  var_36e57d4373e38804 = utility::getfx("rh_sisters_spawn");
  playFX(var_36e57d4373e38804, s_scene.origin);
  playworldsound(s_scene.origin + (0, 0, 50), #"hash_9ec6172ab2934e51");
  s_scene.script_scenescriptbundle = str_scene;
  s_scene thread scene::play(undefined, str_shot);

  level thread utility::draw_circle(s_scene.origin, 48, (0, 1, 0), 1, 0, 999);

  s_scene waittill(#"rh_thanga_foun");
  wait 5;
  level thread function_cedcdf8845bf51c2();
}

function function_bdfe82a43bd1c0f9() {
  level endon(#"game_ended");
  a_ents = scene::get_entities();

  foreach(ent in a_ents) {
    ent.var_2fc3a5fb762afb6e = 1;
    ent setscriptablepartstate("reveal", "reveal_in");
  }

  if(utility::flag("rh_thanga_foun")) {
    return;
  }

  trigger = spawn("trigger_radius", self.origin, 0, 200, 100);

  while(trigger) {
    trigger waittill(#"trigger", player);

    if(isPlayer(player)) {
      break;
    }
  }

  trigger delete();
  self notify(#"rh_thanga_foun");
  level utility::flag_set("rh_thanga_foun");

  foreach(ent in a_ents) {
    ent setscriptablepartstate("reveal", "reveal_out");
  }

  wait 3;
  scene::stop();

  foreach(ent in a_ents) {
    ent delete();
  }
}

function function_cedcdf8845bf51c2() {
  s_scene = utility::getStruct("nail_item_2");
  str_scene = "sat_cin_zm_vig_fly_sisters_standing";
  str_shot = "idle_holding_hands";
  var_36e57d4373e38804 = utility::getfx("rh_sisters_spawn");
  playFX(var_36e57d4373e38804, s_scene.origin);
  playworldsound(s_scene.origin + (0, 0, 50), #"hash_9ec6172ab2934e51");
  s_scene.script_scenescriptbundle = str_scene;
  s_scene thread scene::play(undefined, str_shot);

  level thread utility::draw_circle(s_scene.origin, 48, (0, 1, 0), 1, 0, 999);

  level function_4c6fd75a278ee9b8();
  level utility::flag_wait("rh_box_d");
  a_ents = s_scene scene::get_entities();

  foreach(ent in a_ents) {
    ent setscriptablepartstate("reveal", "reveal_out");
  }

  wait 3;
  scene::stop();

  foreach(ent in a_ents) {
    ent delete();
  }

  level thread function_dc6a3d6c30c170f2();
}

function function_dc6a3d6c30c170f2() {
  level utility::flag_wait("rh_box_beamed");
  wait 1.25;
  s_scene = utility::getStruct("nail_item_3");
  str_scene = "sat_cin_zm_vig_fly_sisters_standing";
  str_shot = "idle_holding_hands";
  var_36e57d4373e38804 = utility::getfx("rh_sisters_spawn");
  playFX(var_36e57d4373e38804, s_scene.origin);
  playworldsound(s_scene.origin + (0, 0, 50), #"hash_9ec6172ab2934e51");
  s_scene.script_scenescriptbundle = str_scene;
  s_scene thread scene::play(undefined, str_shot);
  a_ents = s_scene scene::get_entities();

  foreach(ent in a_ents) {
    ent.var_2fc3a5fb762afb6e = 1;
    ent utility::function_7c10ea82c1e305b8("reveal", "invisible");
    ent setscriptablepartstate("reveal", "reveal_in");
  }

  level thread utility::draw_circle(s_scene.origin, 48, (0, 1, 0), 1, 0, 999);

  level utility::flag_wait("rh_thanga_s_com");
  a_ents = s_scene scene::get_entities();

  foreach(ent in a_ents) {
    ent setscriptablepartstate("reveal", "reveal_out");
  }

  wait 3;
  s_scene scene::stop();

  foreach(ent in a_ents) {
    ent delete();
  }
}

function function_4c6fd75a278ee9b8() {
  box = namespace_128f3789a284c822::function_d902352298809623("coffin_item_1");
  box utility::function_7c10ea82c1e305b8("firefly_fx", "on");
  box thread function_9a79e35e636baacb();
  level thread function_9cac8836c8152ce9(box);
  level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = box;
}

function function_9a79e35e636baacb() {
  level endon(#"game_ended");
  self endon(#"hash_18883f93a4d3250f");

  while(true) {
    self rotateYaw(360, 1);
    wait 1;
  }
}

function function_9cac8836c8152ce9(box) {
  level endon(#"game_ended");

  while(true) {
    if(box.var_3542eed684e39d18 == 1) {
      box notify(#"hash_18883f93a4d3250f");
      box delete();
      level thread function_7ed949530dc90a38();
      break;
    }

    wait 0.1;
  }
}

function function_7ed949530dc90a38() {
  level endon(#"game_ended");
  box = namespace_128f3789a284c822::function_d902352298809623("coffin_item_1");
  box thread function_9a79e35e636baacb();
  box utility::function_7c10ea82c1e305b8("firefly_fx", "on");
  waitframe();
  var_4494b157bab23380 = utility::getStruct("coffin_item_2");
  var_4494b457bab23a19 = utility::getStruct("coffin_item_3");
  wait 0.1;
  box utility::function_8001268940441423(box.origin, var_4494b457bab23a19.origin, var_4494b157bab23380.origin, 1.2, 1, 1);
  level utility::flag_set("rh_box_d");
  level.var_8f5b9b39683ccf7a = box;
  utility::registersharedfunc(#"dark_flare", #"hash_d3bbf1093b70aec7", &function_feb08b8a4e60b000);
}

function function_feb08b8a4e60b000(potential_enemies) {
  level endon(#"game_ended");

  foreach(enemy in potential_enemies) {
    if(isDefined(enemy["entity"])) {
      if(issubstr(enemy["entity"].model, "wood::sat_zm_toy_chest_rh_fxanim") && !level utility::flag("rh_box_beamed")) {
        level utility::flag_set("rh_box_beamed");
        wait 1.25;

        iprintlnbold("<dev string:x24>");

        enemy["entity"] utility::function_7c10ea82c1e305b8("firefly_fx", "ending");
        var_4494b357bab237e6 = utility::getStruct("coffin_item_4");
        enemy["entity"] moveTo(var_4494b357bab237e6.origin, 2.7);
        enemy["entity"] waittill(#"movedone");
        enemy["entity"] notify(#"hash_18883f93a4d3250f");
        enemy["entity"] rotateTo(var_4494b357bab237e6.angles, 0.2);
        enemy["entity"] waittill(#"rotatedone");
        level thread namespace_128f3789a284c822::function_b422525417f4cda2();
        enemy["entity"] namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
        level utility::flag_set("rh_thanga_s_com");
        level notify(#"rh_thanga_s_com");
        break;
      }
    }
  }
}

function private function_5ce64bf98b865f8c() {}

function function_60543461c0dd9ff1() {
  level endon(#"game_ended");
  level utility::flag_wait("rh_thanga_s_com");
  var_3cf76324ccb0bcbf = utility::getStructArray("lh44_item");
  var_3cf76324ccb0bcbf = arrayrandomize(var_3cf76324ccb0bcbf);
  var_3f6fd3f235ba7ea5 = utility::getStructArray("lh44_item_anim");
  level.var_52764d3bff130632 = utility::getStructArray("cl16_item");
  level.var_77dc1e771b8b8916 = 0;

  for(i = 1; i <= 3; i++) {
    var_8a0749328d8ebf3a = utility::array_random(var_3cf76324ccb0bcbf);
    var_20a60ee4509d97e0 = utility::spawn_model("t10_zm_phase_crystal_floor_quest_01", var_8a0749328d8ebf3a.origin, var_8a0749328d8ebf3a.angles);
    var_20a60ee4509d97e0 thread function_2a8980844ba5be11(var_8a0749328d8ebf3a, var_3f6fd3f235ba7ea5);
    var_8a0749328d8ebf3a thread function_f6d3acf86aca8610(var_20a60ee4509d97e0);
    level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = var_20a60ee4509d97e0;
    var_3cf76324ccb0bcbf = arrayremove(var_3cf76324ccb0bcbf, var_8a0749328d8ebf3a);
  }
}

function function_2a8980844ba5be11(var_46298d1b0ecbe31a, var_2997ddf126d0c8e1) {
  foreach(var_16af6624858ffa21 in var_2997ddf126d0c8e1) {
    if(var_46298d1b0ecbe31a.script_noteworthy == var_16af6624858ffa21.script_noteworthy) {
      self moveTo(var_16af6624858ffa21.origin, 1.4, 0.25, 0.35);
    }
  }
}

function function_f6d3acf86aca8610(var_d02ad6c664efd3e0) {
  level endon(#"game_ended");

  while(true) {
    if(var_d02ad6c664efd3e0.var_3542eed684e39d18 == 1) {
      var_d02ad6c664efd3e0 delete();
      var_20a60ee4509d97e0 = utility::spawn_model("t10_zm_phase_crystal_floor_quest_01", self.origin, self.angles);

      foreach(var_8729db45715e9fac in level.var_52764d3bff130632) {
        if(self.script_noteworthy == var_8729db45715e9fac.script_noteworthy) {
          var_20a60ee4509d97e0 moveTo(var_8729db45715e9fac.origin, 0.45);
          var_20a60ee4509d97e0 rotateTo(var_8729db45715e9fac.angles, 0.45);
          var_20a60ee4509d97e0 waittill(#"movedone");
          var_20a60ee4509d97e0.var_de1f673ce59cae92 = spawnscriptable("sat_firefly_rh_crystal", var_20a60ee4509d97e0.origin, var_20a60ee4509d97e0.angles);
          var_20a60ee4509d97e0.interact = interaction::register_interact(var_20a60ee4509d97e0.origin + (0, 0, 25), 60, &function_69825e281689b2f2, &function_1286743be7f758b6);
          var_20a60ee4509d97e0.interact.var_20a60ee4509d97e0 = var_20a60ee4509d97e0;
          break;
        }
      }
    }

    wait 0.1;
  }
}

function function_69825e281689b2f2(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(!player.var_1659ff9776cdbe24) {
    return;
  }

  if(self.var_20a60ee4509d97e0 utility::ent_flag("interacted")) {
    return;
  }

  self.var_20a60ee4509d97e0 utility::ent_flag_set("interacted");
  self.var_20a60ee4509d97e0.var_de1f673ce59cae92 utility::function_7c10ea82c1e305b8("spray effect", "on");
  wait 2;
  self.var_20a60ee4509d97e0.var_de1f673ce59cae92 utility::function_7c10ea82c1e305b8("beam", "on");
  wait 4;
  self.var_20a60ee4509d97e0.var_de1f673ce59cae92 utility::function_7c10ea82c1e305b8("death effect", "lrg");
  level.var_77dc1e771b8b8916++;
  level thread function_ca35a1721aa52b9b();
  self.var_20a60ee4509d97e0 delete();
  self delete();
}

function function_1286743be7f758b6(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_ca35a1721aa52b9b() {
  if(level.var_77dc1e771b8b8916 >= 3) {
    level utility::flag_set("rh_kal_don");
  }
}

function private function_95f3117eb4bd2f80() {}

function private function_4f3f711eb132a9a5() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.var_69e42e2885a61400 = getEnt("rh_col_rock", #targetname);

  if(!isDefined(level.var_69e42e2885a61400)) {
    return;
  }

  level.var_69e42e2885a61400 connectpaths();
  level.var_69e42e2885a61400 notsolid();
}

function function_3451b9dd3b6b9923() {
  level endon(#"game_ended");
  level utility::flag_wait("rh_kal_don");

  foreach(player in level.players) {
    player thread function_c473ef2ca3032767(0.5, 1);
  }

  level.var_53da962cd3dd49de = 1;
  level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 1, 1, undefined, 0, undefined, 1);
  wait 2.5;
  var_cd334f10192877a1 = utility::getStruct("mt_mo_1", "targetname");
  var_e4e101ecc68462ee = utility::getStruct("mt_mo_2", "targetname");
  mover = utility::spawn_model("tag_origin", var_cd334f10192877a1.origin, var_cd334f10192877a1.angles);
  level.var_14f4b68f6d81ce71 = spawnscriptable("sat_firefly_rh_meteor", var_cd334f10192877a1.origin, var_cd334f10192877a1.angles);
  level.var_14f4b68f6d81ce71 scriptablesetparententity(mover);
  mover moveTo(var_e4e101ecc68462ee.origin, 2.2);
  mover waittill(#"movedone");
  level.var_14f4b68f6d81ce71 setscriptablepartstate("meteor", "off");
  level.var_14f4b68f6d81ce71 setscriptablepartstate("impact", "on");
  earthquake(0.7, 2.5, var_e4e101ecc68462ee.origin, 3500);
  playrumbleonposition("heavy_1s", var_e4e101ecc68462ee.origin);
  var_e4774bf49b693d97 = utility::spawn_model("sat_zm_meteor_crystal_03", var_e4e101ecc68462ee.origin, var_e4e101ecc68462ee.angles);
  var_e4774bf49b693d97.interact = interaction::register_interact(var_e4774bf49b693d97.origin + (0, 0, 25), 60, &function_a8f75e60012957a9, &function_a1400a3065ef296f);
  var_e4774bf49b693d97.interact.var_e4774bf49b693d97 = var_e4774bf49b693d97;

  if(isDefined(level.var_69e42e2885a61400)) {
    level.var_69e42e2885a61400 disconnectPaths();
    level.var_69e42e2885a61400 solid();
  }

  wait 2;
  var_c5f49b60bdb62dbc = zone_manager::function_91bf10cdf9f58492(zone_manager::function_90e5c3e2272b0130(var_e4e101ecc68462ee.origin).zone_name);
  level thread overlord::playconversation(#"hash_70cf526498ac4e91", var_c5f49b60bdb62dbc);
  level thread overlord::playconversation(#"hash_92bf7dbcc4ee9da7", arrayremove(level.players, var_c5f49b60bdb62dbc));
  wait 30;
  level.var_53da962cd3dd49de = 0;
}

function function_a8f75e60012957a9(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(!player.var_1659ff9776cdbe24) {
    return;
  }

  if(self.var_e4774bf49b693d97 utility::flag("rh_interacted")) {
    return;
  }

  level utility::flag_set("rh_interacted");
  var_de1f673ce59cae92 = spawnscriptable("sat_firefly_rh_crystal", self.var_e4774bf49b693d97.origin + (0, -23, 0), (0, 0, -90));
  var_de1f673ce59cae92 utility::function_7c10ea82c1e305b8("spray effect", "on");
  wait 2;
  level waittill(#"on_round_end");
  playworldsound(var_de1f673ce59cae92.origin + (0, 0, 25), #"hash_d18f6a07c1cc0081");
  var_de1f673ce59cae92 utility::function_7c10ea82c1e305b8("death effect", "lrg");
  var_e4e101ecc68462ee = utility::getStruct("mt_mo_2", "targetname");
  var_e4774bf49b693d97 = utility::spawn_model("sat_zm_meteor_crystal_03_broken", var_e4e101ecc68462ee.origin, var_e4e101ecc68462ee.angles);
  level thread function_de0dc79e9f7baf01();
  level thread function_ad467a9e3a104c8e();
  self.var_e4774bf49b693d97 delete();
  self delete();
}

function function_a1400a3065ef296f(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_ad467a9e3a104c8e() {
  var_d0a12281e99bae1e = utility::getStruct("mt_item", "targetname");
  var_5407670c3d5c194d = spawn("script_model", var_d0a12281e99bae1e.origin);
  var_5407670c3d5c194d.angles = var_d0a12281e99bae1e.angles;
  var_5407670c3d5c194d setscale(8);
  var_5407670c3d5c194d setModel("vfx_mgl_crystal_tempest_shard_02_blue_firefly_rh");
  var_5407670c3d5c194d.interact = interaction::register_interact(var_d0a12281e99bae1e.origin + (0, 0, 30), 80, &function_97d4ca5bdf1a4985, &function_6f54b3e0c81c720b);
  var_5407670c3d5c194d.interact.var_5407670c3d5c194d = var_5407670c3d5c194d;
}

function function_97d4ca5bdf1a4985(player) {
  level utility::flag_set("rh_it_don");
  level thread function_ac5ddfc157a0c3fa();
  level thread overlord::playconversation(hashcat(#"hash_ea699a55361cff50", randomintrange(1, 4)));
  playworldsound(self.var_5407670c3d5c194d.origin + (0, 0, 25), #"hash_d8047720d352b10f");
  self.var_5407670c3d5c194d delete();
  self delete();
}

function function_de0dc79e9f7baf01() {
  wait 3;
  level.var_14f4b68f6d81ce71 freescriptable();
}

function function_6f54b3e0c81c720b(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_ac5ddfc157a0c3fa() {
  pos = utility::getStruct("coffin_item_4");
  var_331033bba66c316e = interaction::register_interact(pos.origin + (0, 0, 25), 60, &function_f684f7339938aee9, &function_14c6ecc66e319a72);
  var_331033bba66c316e.pos = pos;
}

function function_f684f7339938aee9(player) {
  if(level utility::flag("rh_it_don")) {
    self delete();
    level.var_8f5b9b39683ccf7a namespace_128f3789a284c822::function_54d74ec10af36679("vfx_mgl_crystal_tempest_shard_02_blue_firefly_rh");
    wait 1.25;
    level thread overlord::playconversation(#"hash_97a81112c825609a");
  }
}

function function_14c6ecc66e319a72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_2ad62ff5a4a3948c(params) {
  if(level utility::flag("rh_to_pic")) {
    level.var_e8b776e9698cb857 = 1;
    event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();

    foreach(player in params.var_957e9d25e3f9e03) {
      if(player.var_e8b776e9698cb857) {
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);

        if(player.var_4ad88eeba60b1ac && player.var_1bf107e8638f5574 && player.var_5388587ed7a9f314 && player.var_7fe31db612cd941a && player.var_27501a6cf23a6c06) {
          level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_8f4de46115e0d713", [player]);
        }
      }
    }
  }
}

function private function_c473ef2ca3032767(fade_out_time, fade_in_time, var_280fc6a5f41ac78 = "white") {
  self playsoundtoplayer("evt_mq_white_out", self);
  hud_util::fade_out(fade_out_time, var_280fc6a5f41ac78);
  hud_util::fade_in(fade_in_time, var_280fc6a5f41ac78);
}

function function_a3e4faaafa91295() {
  devgui::function_9082edeb5db93280("<dev string:x2f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a>", "<dev string:x4a>", &function_9966ceb4aa685940);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x54>", "<dev string:x54>", &function_3bc8b9fa869e4c5c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x63>", "<dev string:x63>", &function_644882eacddd8fbd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72>", "<dev string:x72>", &spawn_item);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7d>", "<dev string:x7d>", &function_9da4d44aa41f17fc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x86>", "<dev string:x86>", &function_e1dc40ab50f65ca8);
  devgui::function_77df7fe7dd273e10();
}

function function_9966ceb4aa685940() {
  function_cedcdf8845bf51c2();
}

function function_3bc8b9fa869e4c5c() {
  level utility::flag_set("<dev string:x96>");
}

function function_644882eacddd8fbd() {
  level utility::flag_set("<dev string:xa1>");
}

function spawn_item() {
  var_d0a12281e99bae1e = utility::getStruct("<dev string:xb1>", "<dev string:xb9>");
  var_5407670c3d5c194d = spawn("<dev string:xc4>", var_d0a12281e99bae1e.origin);
  var_5407670c3d5c194d.angles = var_d0a12281e99bae1e.angles;
  var_5407670c3d5c194d setscale(8);
  var_5407670c3d5c194d setModel("<dev string:xd1>");
}

function function_9da4d44aa41f17fc() {
  box = namespace_128f3789a284c822::function_d902352298809623("<dev string:x102>");
  level.players[0] setOrigin(box.origin + (30, 0, 0));
  wait 2;
  box namespace_128f3789a284c822::function_54d74ec10af36679("<dev string:xd1>");
}

function private function_e1dc40ab50f65ca8() {
  level utility::flag_set("<dev string:x110>");
  level thread namespace_128f3789a284c822::function_b422525417f4cda2();
  level.var_8f5b9b39683ccf7a = namespace_128f3789a284c822::function_d902352298809623("<dev string:x102>");
  level thread function_ac5ddfc157a0c3fa();
  wait 4;
  level.var_8f5b9b39683ccf7a namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
}

# /