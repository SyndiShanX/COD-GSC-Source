/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_374203d4d751df0e.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b8dca71c39ebba14;

function private autoexec __init__system__() {
  system::register(#"hash_2a933f1e86a62240", undefined, undefined, &init);
}

function private init() {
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

  level thread namespace_128f3789a284c822::function_5b9514e060bb4725();
  level._effect[#"hash_b4d6fd80f6640464"] = loadfxasset("vfx_sat_zm_hornet_pink_soul_charge_trail");
  level._effect[#"hash_32df2ed2835204fa"] = loadfxasset("vfx_sat_zm_hornet_pink_soul_charge_trail_impact");
  level._effect[#"hash_9e06fc5cff3f666c"] = loadfxasset("vfx_sat_levels_zm_hornet_super_ee_toy_chest_amb");
  level._effect[#"hash_654d9343ea94c59d"] = loadfxasset("vfx_sat_levels_zm_hornet_super_ee_toy_chest_smk");
  level thread callback::add("cb_storm_spawned", &function_acf150e1f656da4);
  level callback::add("tree_storm_started", &function_b9b2020e18f409db);
  function_871eb15e0f3709b3();
}

function private on_player_connect(params) {
  if(zm_save::function_1dda3554974a999e()) {
    if(self.var_e8b776e9698cb857) {
      level.var_e8b776e9698cb857 = 1;
    }
  }

  level utility::flag_set("super_ee_save_check");
}

function function_871eb15e0f3709b3() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("super_ee_save_check");

  if(level.var_e8b776e9698cb857) {
    level utility::flag_set("rh_to_pic");
    return;
  }

  level.var_9db4d679c2330f54 = namespace_128f3789a284c822::function_d902352298809623("tb_start");
  level.var_9db4d679c2330f54 utility::function_7c10ea82c1e305b8("snd_idle_rattle", "on");
  level.var_9db4d679c2330f54 utility::function_7c10ea82c1e305b8("anim", "close");
  playFXOnTag(level._effect[#"hash_9e06fc5cff3f666c"], level.var_9db4d679c2330f54, "tag_origin");
  level.var_9db4d679c2330f54 thread function_699e9a53ac28d6be(0.75, 4);
  level.var_c0179b8b2dbf283d = utility::getStruct("cb_radius", "targetname");
  var_7b78ee11bb181012 = utility::getStruct("f_nest", "targetname");
  nest = spawn("script_model", var_7b78ee11bb181012.origin);
  nest.angles = var_7b78ee11bb181012.angles;
  nest setscale(10);
  nest setModel("periph_bird_nest_02");
  function_114ee65d4e3a24d2();
}

function function_114ee65d4e3a24d2() {
  var_deacbc68928205a2 = utility::getStruct("ch_roll", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_deacbc68928205a2);
  level.var_9810dcac412c1b5f = result.path;
  level.var_54fc63f60b44b0a0 = result.last_angles;
  level.var_b66a702539eff27c = utility::getStruct("pg_first_flight_start", "script_noteworthy");
  result = function_9de4d6e42a18df6(level.var_b66a702539eff27c);
  level.var_285c5a0c9c150793 = result.path;
  level.var_851a84b69d24bf24 = result.last_angles;
  level.var_f8706f6ba2935f87 = utility::getStruct("ft_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(level.var_f8706f6ba2935f87);
  level.var_eae8b39c7f9229e5 = result.path;
  level.var_6e30cde13eee35f2 = result.last_angles;
  level.var_fc1686cefcb855f9 = utility::getStruct("st_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(level.var_fc1686cefcb855f9);
  level.var_8099370f7472c363 = result.path;
  level.var_85270d72d3ece794 = result.last_angles;
  level.var_3f35ecd976359a46 = utility::getStruct("tht_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(level.var_3f35ecd976359a46);
  level.var_bcf314ebecd262ee = result.path;
  level.var_2d03ae610de605e3 = result.last_angles;
  var_2b415576483a8ba4 = utility::getStruct("fnt_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_2b415576483a8ba4);
  level.var_99ae531ba7fd2e17 = result.path;
  level.var_2357bf2e7991da58 = result.last_angles;
  var_cd6b43febc83871e = utility::getStruct("ft_return_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_cd6b43febc83871e);
  level.var_73f1884c94bb20a6 = result.path;
  level.var_ea9dd628fb6998bb = result.last_angles;
  var_2772e605241ecdc = utility::getStruct("st_return_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_2772e605241ecdc);
  level.var_da637fea2752e3a8 = result.path;
  level.var_3d5b287af647fc21 = result.last_angles;
  var_6f5a3c7514d5a009 = utility::getStruct("tt_return_path", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_6f5a3c7514d5a009);
  level.var_ec67eb96c99a2b6f = result.path;
  level.var_f8bb73ec1c1c1350 = result.last_angles;
  var_d0e4758e72aede36 = utility::getStruct("pg_ft_failure", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_d0e4758e72aede36);
  level.var_ae522ec45ca9f25a = result.path;
  level.var_2b8ed3563e698d3f = result.last_angles;
  var_8d0dfb65c1abb2c = utility::getStruct("pg_perch_start_failed", "script_noteworthy");
  result = function_9de4d6e42a18df6(var_8d0dfb65c1abb2c);
  level.var_be2f681a578c8fd4 = result.path;
  level.var_e7e19f4a08d5a09d = result.last_angles;
}

function function_699e9a53ac28d6be(bobspeed, height) {
  self endon(#"death");
  self endon(#"hash_97086f57dd051369");
  level endon(#"game_ended");
  var_fa4972d870c3e4ba = bobspeed * 0.25;
  var_b050cfa7acd8ff56 = bobspeed * 0.5;

  while(isDefined(self)) {
    self movez(height * 0.5, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    self movez(height, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    self movez(height * 1.5 * -1, var_b050cfa7acd8ff56, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
  }
}

function function_acf150e1f656da4(params) {
  var_208ae20e78ac46e5 = utility::function_148a680721859842(params.position, level.var_c0179b8b2dbf283d.origin, 100, 200);

  if(var_208ae20e78ac46e5) {
    level.var_9db4d679c2330f54 notify(#"hash_97086f57dd051369");
    stopFXOnTag(level._effect[#"hash_9e06fc5cff3f666c"], level.var_9db4d679c2330f54, "tag_origin");
    level thread function_ef8e054bfb8f40db();
    level thread callback::remove("cb_storm_spawned", &function_acf150e1f656da4);
  }
}

function function_ef8e054bfb8f40db() {
  level endon(#"game_ended");
  level.var_7b5137ff6c7eabb3 = utility::getStruct("final_tb", "script_noteworthy");
  wait 1;
  playworldsound(level.var_9db4d679c2330f54.origin, #"hash_e4901f268a047ef5");
  var_fa4972d870c3e4ba = 1.5;
  level.var_9db4d679c2330f54 rotateby((0, 1440, 0), 3, var_fa4972d870c3e4ba);
  wait 2.5;
  level thread function_1bf83dd6a18b22cf(level.var_7b5137ff6c7eabb3);
  level thread overlord::playconversation(hashcat(#"hash_4480b2d59e32cd95", randomintrange(1, 9)));
  level.var_9db4d679c2330f54 utility::function_2159dd4196ff4b81(level.var_9810dcac412c1b5f, 3.5, 0, 0, 0, 1, 1, 1);
  playFXOnTag(level._effect[#"hash_654d9343ea94c59d"], level.var_9db4d679c2330f54, "tag_origin");
  level.var_9db4d679c2330f54 utility::function_7c10ea82c1e305b8("snd_idle_rattle", "off");
  level.var_9db4d679c2330f54 utility::function_7c10ea82c1e305b8("anim", "open_fast");
  level.var_9db4d679c2330f54 utility::function_7c10ea82c1e305b8("fx", "on");
  namespace_128f3789a284c822::function_b422525417f4cda2();

  if(!level callback::exists("tree_storm_ended", &function_700e188752da22be)) {
    level callback::add("tree_storm_ended", &function_700e188752da22be);
  }

  level utility::flag_set("box_rolled");
  function_7fff219219f4476d();
}

function private function_9de4d6e42a18df6(start_struct) {
  var_d00b944707343dc9 = [start_struct.origin];

  while(start_struct.target) {
    start_struct = utility::getStruct(start_struct.target, "targetname");
    var_d00b944707343dc9[var_d00b944707343dc9.size] = start_struct.origin;
  }

  return {
    #last_angles: start_struct.angles, #path: var_d00b944707343dc9
  };
}

function function_1bf83dd6a18b22cf(struct) {
  var_fa4972d870c3e4ba = 0.875;
  var_8ac18424f90f7e12 = struct.angles + (0, 1440, 0);
  level.var_9db4d679c2330f54 rotateTo(var_8ac18424f90f7e12, 3.5, var_fa4972d870c3e4ba);
}

function function_7fff219219f4476d() {
  level.var_1e995d652db61cb3 = utility::spawn_model("sat_zm_raven_base_fxanim", utility::getStruct("pg_box_start").origin, utility::getStruct("pg_box_start").angles);
  level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("anim", "fly");
  level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("vfx", "on");
  playworldsound(level.var_1e995d652db61cb3.origin, #"hash_8893bd14cda17934");
  var_d471e1d0eadcec25 = utility::getStruct("pg_inactive_point", "targetname");
  level.var_1e995d652db61cb3 moveTo(var_d471e1d0eadcec25.origin, 1.5);
  wait 1.5;

  if(!level utility::flag("starting_tree_triggered")) {
    level utility::flag_set("flight_failed");
    level thread function_f2cd4bc10b510fc3();
  } else if(level utility::flag("starting_tree_triggered")) {
    var_2507853f87e521e3 = utility::getStruct("pg_perch_start", "script_noteworthy");
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_285c5a0c9c150793, 4, 1, level.var_851a84b69d24bf24);
    level.var_1e995d652db61cb3 rotateTo(var_2507853f87e521e3.angles, 0.1);
    level utility::flag_set("pf_first_stop");
    level.var_1e995d652db61cb3.id = "fp_path";
    wait 5;
    level thread function_27e6fa3e278f7595();
  }

  level thread overlord::playconversation(hashcat(#"hash_63572e8b279c1b4f", randomintrange(1, 4)));
  wait 1;

  if(level.var_ce1470413371c515 && level.var_ce1470413371c515.targetname == "zone_second_bailey_tree" && level utility::flag("starting_tree_triggered")) {
    level.var_1e995d652db61cb3 thread function_7e2d377b7d86c222(level.var_eae8b39c7f9229e5, 10, 1, level.var_6e30cde13eee35f2);
    level.var_1e995d652db61cb3.id = "ft_path";
    level thread function_c9db42ef48369314();
    level utility::flag_set("pf_second_stop");
  }
}

function function_7e2d377b7d86c222(var_d00b944707343dc9, speed, perch = 1, angles) {
  level utility::flag_set("pg_inflight");
  level.var_1e995d652db61cb3 thread function_b45eb40502431ebd(angles, speed);
  level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("anim", "fly");
  level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("vfx", "on");
  utility::function_2159dd4196ff4b81(var_d00b944707343dc9, speed, 1, 1, 0, 1, 1, 1);
  level utility::flag_clear("pg_inflight");
  level notify(#"hash_f5457899acd6365b");

  if(perch == 1) {
    level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("anim", "perch");
    level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("vfx", "off");
  }
}

function function_b45eb40502431ebd(angles, speed) {
  self rotateTo(angles, speed);
}

function function_f2cd4bc10b510fc3() {
  level endon(#"game_ended");
  level endon(#"hash_3ebcbdf845bda157");
  level.var_1e995d652db61cb3.id = undefined;

  while(!level utility::flag("starting_tree_triggered")) {
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_ae522ec45ca9f25a, 4, 0, level.var_2b8ed3563e698d3f);
  }
}

function function_c9db42ef48369314() {
  if(!level utility::flag("first_flight_vo")) {
    level utility::flag_set("first_flight_vo");
    level thread overlord::playconversation(hashcat(#"hash_10b2bfacf500c70c", randomintrange(1, 3)));
    return;
  }

  level thread overlord::playconversation(hashcat(#"hash_9e1256a3eb9e8b3d", randomintrange(1, 9)));
}

function function_b9b2020e18f409db(params) {
  tree = params.tree;

  if(!level callback::exists("tree_storm_ended", &function_700e188752da22be)) {
    level callback::add("tree_storm_ended", &function_700e188752da22be);
  }

  if(level utility::flag("pg_wait_flight")) {
    return;
  }

  if(tree.targetname != "zone_main_keep_tree" && !level utility::flag("box_rolled")) {
    level utility::flag_set("pg_wait_flight");
    level utility::flag_set("flight_failed");
    return;
  }

  foreach(var_f6f96163bcc5370 in level.var_e713f539f4109aec.var_e40bea69fbfbed9f) {
    if(var_f6f96163bcc5370.var_c50f749e8cfd5137 && !var_f6f96163bcc5370.var_93d1cc32428929a7) {
      return;
    }
  }

  if(tree.targetname == "zone_main_keep_tree" && !level utility::flag("starting_tree_triggered")) {
    level utility::flag_set("starting_tree_triggered");
  }

  if(tree.targetname == "zone_main_keep_tree" && level utility::flag("starting_tree_triggered") && level utility::flag("flight_failed")) {
    level utility::flag_clear("flight_failed");
    level utility::flag_set("starting_tree_triggered");
    level utility::flag_set("pf_first_stop");
    level notify(#"hash_3ebcbdf845bda157");
    wait 1;
    var_2507853f87e521e3 = utility::getStruct("pg_perch_start", "script_noteworthy");

    if(level.var_1e995d652db61cb3) {
      level.var_1e995d652db61cb3 moveTo(var_2507853f87e521e3.origin, 2);
      level utility::flag_clear("pg_inflight");
      wait 2;
      level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("anim", "perch");
      level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("vfx", "off");
      level.var_1e995d652db61cb3.id = "fp_path";
    }

    if(level.var_ce1470413371c515 && level.var_ce1470413371c515.targetname == "zone_second_bailey_tree" && level utility::flag("pf_first_stop")) {
      level.var_1e995d652db61cb3 thread function_7e2d377b7d86c222(level.var_eae8b39c7f9229e5, 10, 1, level.var_6e30cde13eee35f2);
      level.var_1e995d652db61cb3.id = "ft_path";
      level thread function_c9db42ef48369314();
      level utility::flag_set("pf_second_stop");
    }
  }

  if(level utility::flag("pf_first_stop")) {
    wait 2;

    while(level utility::flag("pg_inflight")) {
      wait 1;
    }

    level thread function_27e6fa3e278f7595();
    function_96d7ac9758a2a081(tree);
  }
}

function function_700e188752da22be(params) {
  if(level utility::flag("pg_inflight")) {
    level waittill(#"hash_f5457899acd6365b");
  }

  level notify(#"hash_5b43a7c806373ac9");
  level callback::remove("tree_storm_ended", &function_700e188752da22be);
  level utility::flag_clear("pf_second_stop");
  level utility::flag_clear("pf_third_stop");
  level utility::flag_clear("pf_fourth_stop");
  level utility::flag_clear("pf_first_stop");
  level utility::flag_clear("starting_tree_triggered");
  level utility::flag_clear("pg_wait_flight");
}

function function_27e6fa3e278f7595() {
  level endon(#"game_ended");
  level endon(#"hash_3ac6e9be1604cfb");
  level waittill(#"hash_5b43a7c806373ac9");

  if(!level utility::flag("tree_failure_vo")) {
    level utility::flag_set("tree_failure_vo");
    level thread overlord::playconversation(hashcat(#"hash_597a41ee2fa8108d", randomintrange(1, 3)));
  }

  if(level.var_1e995d652db61cb3.origin == level.var_f5945aa4561dd7b5.origin) {
    return;
  } else if(level.var_1e995d652db61cb3.id == "fp_path") {
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_be2f681a578c8fd4, 4, 0, level.var_e7e19f4a08d5a09d);
  } else if(level.var_1e995d652db61cb3.id == "ft_path") {
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_73f1884c94bb20a6, 10, 0, level.var_ea9dd628fb6998bb);
  } else if(level.var_1e995d652db61cb3.id == "st_path") {
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_da637fea2752e3a8, 10, 0, level.var_3d5b287af647fc21);
  } else if(level.var_1e995d652db61cb3.id == "tht_path") {
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_ec67eb96c99a2b6f, 10, 0, level.var_f8bb73ec1c1c1350);
  } else {
    if(!level.var_1e995d652db61cb3) {
      return;
    }

    level.var_1e995d652db61cb3 waittill(#"stop_curve");

    if(level.var_1e995d652db61cb3.origin == level.var_f5945aa4561dd7b5.origin) {
      return;
    } else if(level.var_1e995d652db61cb3.id == "ft_path") {
      level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_73f1884c94bb20a6, 10, 0, level.var_ea9dd628fb6998bb);
    } else if(level.var_1e995d652db61cb3.id == "st_path") {
      level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_da637fea2752e3a8, 10, 0, level.var_3d5b287af647fc21);
    } else if(level.var_1e995d652db61cb3.id == "tht_path") {
      level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_ec67eb96c99a2b6f, 10, 0, level.var_f8bb73ec1c1c1350);
    }
  }

  level thread function_f2cd4bc10b510fc3();
  level utility::flag_set("flight_failed");
  level utility::flag_clear("pf_second_stop");
  level utility::flag_clear("pf_third_stop");
  level utility::flag_clear("pf_fourth_stop");
  level utility::flag_clear("pf_first_stop");
  level utility::flag_clear("starting_tree_triggered");
  level utility::flag_clear("pg_wait_flight");
}

function function_96d7ac9758a2a081(tree) {
  if(tree.targetname == "zone_second_bailey_tree") {
    if(level utility::flag("pf_first_stop") && !level utility::flag("pf_second_stop")) {
      level.var_1e995d652db61cb3 thread function_7e2d377b7d86c222(level.var_eae8b39c7f9229e5, 10, 1, level.var_6e30cde13eee35f2);
      level.var_1e995d652db61cb3.id = "ft_path";
      level thread function_c9db42ef48369314();
      level utility::flag_set("pf_second_stop");
      level.var_1e995d652db61cb3 waittill(#"stop_curve");

      if(level.var_ce1470413371c515.targetname == "zone_third_bailey_tree") {
        level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_8099370f7472c363, 10, 1, level.var_85270d72d3ece794);
        level.var_1e995d652db61cb3.id = "st_path";
        level utility::flag_set("pf_third_stop");
      }
    } else {
      level notify(#"hash_5b43a7c806373ac9");
    }

    return;
  }

  if(tree.targetname == "zone_third_bailey_tree") {
    if(level utility::flag("pf_second_stop") && !level utility::flag("pf_third_stop")) {
      level.var_1e995d652db61cb3 thread function_7e2d377b7d86c222(level.var_8099370f7472c363, 10, 1, level.var_85270d72d3ece794);
      level.var_1e995d652db61cb3.id = "st_path";
      level utility::flag_set("pf_third_stop");
      level.var_1e995d652db61cb3 waittill(#"stop_curve");

      if(level.var_ce1470413371c515.targetname == "zone_broken_turrets_tree") {
        level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_bcf314ebecd262ee, 10, 1, level.var_2d03ae610de605e3);
        level.var_1e995d652db61cb3.id = "tht_path";
        level utility::flag_set("pf_fourth_stop");

        if(level thread callback::remove("cb_storm_spawned", &function_228125d2faba4004)) {
          level thread callback::add("cb_storm_spawned", &function_228125d2faba4004);
        }
      }
    } else {
      level notify(#"hash_5b43a7c806373ac9");
    }

    return;
  }

  if(tree.targetname == "zone_broken_turrets_tree") {
    if(level utility::flag("pf_third_stop") && !level utility::flag("pf_fourth_stop")) {
      level.var_1e995d652db61cb3 thread function_7e2d377b7d86c222(level.var_bcf314ebecd262ee, 10, 1, level.var_2d03ae610de605e3);
      level.var_1e995d652db61cb3.id = "tht_path";
      level utility::flag_set("pf_fourth_stop");

      if(level thread callback::remove("cb_storm_spawned", &function_228125d2faba4004)) {
        level thread callback::add("cb_storm_spawned", &function_228125d2faba4004);
      }

      return;
    }

    level notify(#"hash_5b43a7c806373ac9");
  }
}

function function_228125d2faba4004(params) {
  var_41ceaa74258f977f = utility::getStruct("cb_t_t", "targetname");
  level.var_f5945aa4561dd7b5 = utility::getStruct("fn_br_pt", "script_noteworthy");
  level notify(#"hash_3ac6e9be1604cfb");
  level callback::remove("tree_storm_ended", &function_700e188752da22be);
  level callback::remove("tree_storm_started", &function_b9b2020e18f409db);
  var_208ae20e78ac46e5 = utility::function_148a680721859842(params.position, var_41ceaa74258f977f.origin, 700, 500);

  if(var_208ae20e78ac46e5 && level utility::flag("pf_fourth_stop")) {
    level thread callback::remove("cb_storm_spawned", &function_228125d2faba4004);
    level.var_1e995d652db61cb3 function_7e2d377b7d86c222(level.var_99ae531ba7fd2e17, 10, 1, level.var_2357bf2e7991da58);
    level.var_1e995d652db61cb3 rotateTo(level.var_f5945aa4561dd7b5.angles, 0.1);
    level.var_1e995d652db61cb3 utility::function_7c10ea82c1e305b8("vfx", "off");
    function_d888691cd68ef656(level.var_f5945aa4561dd7b5);
  }
}

function function_d888691cd68ef656(struct) {
  var_3dee2992a19ad1a1 = utility::getStruct("tpc_f_p", "targetname");
  var_754d0edb4bfe156c = utility::getStruct("tpc_m_p", "targetname");
  level.var_6d2d6283c0a475b4 = spawn("script_model", struct.origin);
  level.var_6d2d6283c0a475b4.angles = struct.angles;
  level.var_6d2d6283c0a475b4 setModel("sat_zm_origami_crane");
  level.var_6d2d6283c0a475b4 hudoutlineenable("outline_depth_orange");
  wait 2;
  level.var_6d2d6283c0a475b4 playsoundonmovingent(#"hash_e63147ca67132f64");
  playFXOnTag(level._effect[#"hash_b4d6fd80f6640464"], level.var_6d2d6283c0a475b4, "tag_origin");
  waitframe();
  level.var_6d2d6283c0a475b4 utility::function_8001268940441423(struct.origin, var_3dee2992a19ad1a1.origin, var_754d0edb4bfe156c.origin, 5, 1, 1);
  stopFXOnTag(level._effect[#"hash_b4d6fd80f6640464"], level.var_6d2d6283c0a475b4, "tag_origin");
  playFXOnTag(level._effect[#"hash_32df2ed2835204fa"], level.var_6d2d6283c0a475b4, "tag_origin");
  playworldsound(level.var_6d2d6283c0a475b4.origin + (0, 0, 25), #"hash_87dfa661a671fb08");
  zm_quest::function_91f9590e98d57ff6(var_3dee2992a19ad1a1.origin, &function_5b79c559993eed2, &function_851c146b4db9eaca, "small");
}

function function_851c146b4db9eaca(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_5b79c559993eed2(player) {
  playworldsound(level.var_6d2d6283c0a475b4.origin + (0, 0, 25), #"uin_zm_common_pickup_item_paper");
  self freescriptable();
  level.var_6d2d6283c0a475b4 delete();
  level utility::flag_set("toy_picked_up");
  function_ac5ddfc157a0c3fa();
}

function function_ac5ddfc157a0c3fa() {
  var_331033bba66c316e = interaction::register_interact(level.var_7b5137ff6c7eabb3.origin + (0, 0, 25), 60, &function_f684f7339938aee9, &function_14c6ecc66e319a72);
  var_331033bba66c316e.pos = level.var_1f67f2977f7ca8c0;
}

function function_f684f7339938aee9(player) {
  self delete();
  level thread overlord::playconversation(hashcat(#"hash_206be448fe49442b", randomintrange(1, 3)));
  level.var_9db4d679c2330f54 thread namespace_128f3789a284c822::function_54d74ec10af36679("sat_zm_origami_crane", (0, 90, 0));
  level callback::add("zm_exfil_success", &function_cf25da101db108b3);
  level thread function_af7c0169a8e958dd(player);
}

function function_af7c0169a8e958dd(player) {
  level endon(#"game_ended");
  level waittill(#"rh_to_pic");
  wait 2;
  level thread overlord::playconversation(hashcat(#"hash_bf912a38c873c12a", randomintrange(1, 4)));
  wait 20;
  namespace_128f3789a284c822::function_1c6c02f0af873754();
}

function function_14c6ecc66e319a72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_cf25da101db108b3(params) {
  if(utility::flag("rh_to_pic")) {
    event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();

    foreach(player in params.var_957e9d25e3f9e03) {
      if(player.var_e8b776e9698cb857) {
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);

        if(player.var_11f0a190160021dd && player.var_1bf107e8638f5574 && player.var_5388587ed7a9f314 && player.var_7fe31db612cd941a && player.var_27501a6cf23a6c06) {
          level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_8f4de46115e0d713", [player]);
        }
      }
    }
  }
}