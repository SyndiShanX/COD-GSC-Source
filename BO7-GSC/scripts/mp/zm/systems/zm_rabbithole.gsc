/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_rabbithole.gsc
***************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\interaction.gsc;
#using script_49e4a4c208f44b76;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_128f3789a284c822;

function function_5b9514e060bb4725() {
  level endon(#"game_ended");
  waittillframeend();
  audio_utility::snd_transient_load("sat/zm_sat_rabbithole");
}

function function_d902352298809623(targetname) {
  map_name = game_utility::getmapname();
  struct = utility::getStruct(targetname, "targetname");

  if(isDefined(struct)) {
    model = spawn("script_model", struct.origin);
    model.angles = struct.angles;

    if(map_name && issubstr(map_name, "scarab")) {
      model setModel("reveal::sat_zm_toy_chest_rh_fxanim_wt");
    } else {
      model setModel("wood::sat_zm_toy_chest_rh_fxanim");
    }

    model utility::function_7c10ea82c1e305b8("anim", "close_fast");
    model utility::function_7c10ea82c1e305b8("fx", "off");
    return model;
  }
}

function function_7ac6524b2a12bd6c() {
  level endon(#"game_ended");
  utility::function_7c10ea82c1e305b8("anim", "open");
  wait 0.75;
  utility::function_7c10ea82c1e305b8("fx", "on");
  wait 3.85;
  level thread overlord::playconversation(hashcat(#"hash_54a757e830bdc5c", randomintrange(1, 5)));
}

function function_54d74ec10af36679(var_77ba42446c2bbef5 = undefined, var_678851079820a7da) {
  var_7b598c38f81740e0 = function_71fffd152d6f61be(var_77ba42446c2bbef5, var_678851079820a7da);
  playworldsound(var_7b598c38f81740e0.origin, #"hash_f3dc5e89d9d29de6");
  wait 1;

  if(isDefined(var_7b598c38f81740e0)) {
    var_7b598c38f81740e0 setscriptablepartstate("dissolve", "on");
    level thread function_71349526613a636e(var_7b598c38f81740e0);
  }

  wait 1;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("fx", "off");
  }

  wait 0.75;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("anim", "close");
  }

  wait 2.25;

  if(isDefined(self)) {
    playworldsound(self.origin + (0, 0, 25), #"hash_1ab02da3859bc0e2");
    thread utility::do_jitter(1.5, 3, 0.3, 0.3, 1);
  }

  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("anim", "open");
  }

  wait 0.8;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("fx", "on");
  }

  wait 2;

  if(isDefined(self)) {
    spawnoptions = common_item::function_65c7b093a7001815(self.origin + (0, 0, 15));
    common_item::function_577fe3f000fcb275(0.1, 3, %"hash_36d1362492c2b6d", spawnoptions);
  }

  var_b7d513eb9896c9b = function_14395f21cb8bcd9f();

  if(isDefined(var_b7d513eb9896c9b)) {
    model = function_dd0e13287397002f(var_b7d513eb9896c9b);
  }

  playworldsound(model.origin, #"hash_2e2cb2adf82920fa");
  var_34adee722eb8f529 = interaction::register_interact(model.origin + (0, 0, 20), 78, &function_3b460fbebc2ba4a4, &function_44fc9b523ef5d1ef);
  var_34adee722eb8f529.toy = model;

  if(isDefined(self)) {
    var_34adee722eb8f529.box = self;
  }
}

function private function_71349526613a636e(var_7b598c38f81740e0) {
  if(isDefined(var_7b598c38f81740e0)) {
    var_7b598c38f81740e0 moveTo(var_7b598c38f81740e0.origin + (0, 0, -13), 2);
  }

  var_7b598c38f81740e0 waittill(#"movedone");

  if(isDefined(var_7b598c38f81740e0)) {
    var_7b598c38f81740e0 delete();
  }
}

function private function_71fffd152d6f61be(item_name, angles = (0, 0, 0)) {
  var_4fd0c9c548c48ebc = self.origin + (0, 0, 12);
  var_7b598c38f81740e0 = spawn("script_model", var_4fd0c9c548c48ebc);
  var_7b598c38f81740e0.angles = angles;
  var_118d756d54495b97 = "string";

  if(isDefined(item_name)) {
    var_118d756d54495b97 = item_name;
  }

  var_a7d46318717ed4f2 = function_a3cfc7680c0edafd(var_118d756d54495b97);
  var_7b598c38f81740e0 setscale(var_a7d46318717ed4f2);
  var_7b598c38f81740e0 setModel(var_118d756d54495b97);
  return var_7b598c38f81740e0;
}

function private function_dd0e13287397002f(model_name) {
  var_b7d513eb9896c9b = spawn("script_model", self.origin);
  var_b7d513eb9896c9b.angles = self.angles + function_ad8d5c17ee174cd5(model_name);
  var_b7d513eb9896c9b setModel(model_name);
  var_b7d513eb9896c9b setscriptablepartstate("dissolve", "on");
  var_b7d513eb9896c9b moveTo(self.origin + (0, 0, 20), 1.5);
  var_b7d513eb9896c9b waittill(#"movedone");
  wait 0.1;
  var_b7d513eb9896c9b bobbing((0, 0, 1), 4, 3);
  return var_b7d513eb9896c9b;
}

function private function_a3cfc7680c0edafd(model_name) {
  switch (model_name) {
    case #"hash_dcfea6568c152aa4":
      return 8;
    case #"hash_f02b71ba2b34b0e3":
      return 4;
    default:
      return 1;
  }
}

function private function_ad8d5c17ee174cd5(model_name) {
  switch (model_name) {
    case #"hash_5b349b36d9056c52":
      return (0, 90, 0);
    case #"hash_2ac774280781065e":
      return (0, 90, 0);
    case #"hash_155ad9dc4da9efea":
    case #"hash_8a0d36027f61e70e":
      return (0, 90, 0);
    case #"hash_8e5d581d29fa458a":
      return (0, 90, 0);
    case #"hash_810684f748f773ec":
      return (10, 0, 0);
    default:
      return;
  }
}

function private function_438abc6d16635329(item_bundle) {
  var_4fd0c9c548c48ebc = self.origin + (0, 0, 24);
  item = spawn("item_drop", var_4fd0c9c548c48ebc);
  item setModel("com_t10_icon_drop");
  return item;
}

function private function_14395f21cb8bcd9f() {
  mapname = level.mapname;

  switch (mapname) {
    case #"hash_c22b93e5ab1ca835":
      return "ee_reveal::veh_sat_wc_truck_pluto_turret_small";
    case #"hash_a3b961ca8ff17958":
      return "ee_reveal::sat_zm_neptune_1_tiny";
    case #"hash_1957d230149ca5a8":
      return "ee_reveal::sat_zm_npc_sister_full";
    case #"hash_7df2a5f5c99cd50e":
      return "ee_reveal::sat_zm_triton_gtoy";
    case #"hash_775f1342bceb7a8":
      return "ee_reveal::sat_zm_phobos_tiny";
    case #"hash_9dcd979ffcf18d62":
      return "ee_reveal::sat_zm_npc_obsidian_tiny";
  }
}

function function_85eaee7552aadd2e() {
  mapname = level.mapname;
  mapname = getxhash(mapname);

  if(!level utility::flag("exfil_rh_vo")) {
    level utility::flag_set("exfil_rh_vo");
    level thread overlord::playconversation(hashcat(#"hash_9a497399f76cde74", randomintrange(1, 4)), level.var_5f8842f4d6881d5f);
  }

  switch (mapname) {
    case #"zm_sat_firefly":
      return #"hash_33247e43e074586c";
    case #"zm_sat_ruby":
      return #"hash_d8231004a6da13db";
    case #"zm_sat_mantis":
      return #"hash_40a87ea5e50a468b";
    case #"zm_sat_locust":
      return #"hash_58325bc2d2c7df55";
    case #"zm_sat_hornet":
      return #"hash_d9803c2cd329e3ab";
    case #"zm_sat_scarab":
      return #"hash_c4ee866a99e123b1";
  }
}

function function_371e201f30908295(players, map, struct) {
  level.var_448c93b3c4c348da = struct.origin + anglestoup(struct.angles) * 50 + anglesToForward(struct.angles) * 10;

  if(map == "zm_sat_firefly") {
    level.var_955933aa93471359 = utility::spawn_model("veh_sat_wc_truck_pluto_turret_small", level.var_448c93b3c4c348da, struct.angles);
  } else if(map == "zm_sat_ruby") {
    level.var_955933aa93471359 = utility::spawn_model("sat_zm_neptune_1_tiny", level.var_448c93b3c4c348da, struct.angles + (0, 90, 0));
  } else if(map == "zm_sat_mantis") {
    level.var_955933aa93471359 = utility::spawn_model("sat_zm_npc_sister_full", level.var_448c93b3c4c348da, struct.angles + (0, 90, 0));
  } else if(map == "zm_sat_locust") {
    level.var_955933aa93471359 = utility::spawn_model("sat_zm_triton_gtoy", level.var_448c93b3c4c348da, struct.angles + (0, 90, 0));
  } else if(map == "zm_sat_hornet") {
    level.var_955933aa93471359 = utility::spawn_model("sat_zm_phobos_tiny", level.var_448c93b3c4c348da, struct.angles);
  } else if(map == "zm_sat_scarab") {
    level.var_955933aa93471359 = utility::spawn_model("sat_zm_npc_obsidian_tiny", level.var_448c93b3c4c348da, struct.angles + (0, 90, 0));
  }

  level.var_955933aa93471359 thread function_8bacd3ca9120538d(1, 3);

  foreach(player in level.players) {
    if(arraycontains(players, player)) {
      if(player.var_e8b776e9698cb857) {
        level.var_955933aa93471359 showtoplayer(player);
        level.var_5f8842f4d6881d5f[level.var_5f8842f4d6881d5f.size] = player;
      }

      continue;
    }

    level.var_955933aa93471359 hidefromplayer(player);
  }
}

function function_3b460fbebc2ba4a4(player) {
  level utility::flag_set("rh_to_pic");

  foreach(player in level.players) {
    if(player.var_30a6c57505d1119b) {
      player.var_e8b776e9698cb857 = 1;
    }
  }

  level callback::add("zm_exfil_started", &function_53fdd6fbf4ea0fa9);
  playworldsound(self.toy.origin, #"hash_d8047720d352b10f");
  self.toy delete();
  self.box thread function_c85e88c33f0131fb();
  self delete();
}

function function_53fdd6fbf4ea0fa9(params) {
  level endon(#"game_ended");
  players = params.var_957e9d25e3f9e03;
  map = level.mapname;
  struct = params.s_exfil.var_d867cc41c15a2fd1;
  wait 2;
  level.var_5f8842f4d6881d5f = [];
  function_371e201f30908295(players, map, struct);
  level waittill(#"exfil_escape_step_start");
  var_8eed9ad62bdcb121 = level.var_448c93b3c4c348da + anglesToForward(struct.angles) * -7;
  wait 3;

  if(level.var_955933aa93471359) {
    level.var_955933aa93471359 notify(#"hash_a501c3fa3e534ad8");
    level.var_955933aa93471359 moveTo(var_8eed9ad62bdcb121, 3);
    wait 3;

    if(isDefined(level.var_955933aa93471359)) {
      level.var_955933aa93471359 delete();
    }
  }
}

function function_44fc9b523ef5d1ef(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_c85e88c33f0131fb() {
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("fx", "off");
  wait 1;
  utility::function_7c10ea82c1e305b8("anim", "close");
  wait 2.3;
  playworldsound(self.origin + (0, 0, 25), #"hash_e4901f268a047ef5");
  var_bf283c40045492cc = 50;
  var_5717e828fac0485a = 0.75;
  self moveTo(self.origin + (0, 0, var_bf283c40045492cc), var_5717e828fac0485a, var_5717e828fac0485a * 0.5, 0);
  wait var_5717e828fac0485a;
  utility::function_7c10ea82c1e305b8("leaving", "on");
  function_8e89e6d50a8269f2(3);
  utility::function_7c10ea82c1e305b8("leaving", "off");
  var_cdcdfb44acfdbf53 = 20000;
  var_7b2abf036d156341 = 5.5;
  target_origin = self.origin + (0, 0, var_cdcdfb44acfdbf53);
  self moveTo(target_origin, var_7b2abf036d156341, var_7b2abf036d156341 * 0.25, var_7b2abf036d156341 * 0.25);
  self waittill(#"movedone");
  level thread function_1c6c02f0af873754();

  if(isDefined(self)) {
    self delete();
  }
}

function private function_8e89e6d50a8269f2(duration_seconds) {
  self endon(#"death");
  end_time = gettime() + duration_seconds * 1000;
  var_a3f5b8ecd7aa03c1 = 45;
  var_517aa845a4d19b1a = 0.05;
  var_4e86d226b34439ca = self.angles;

  while(gettime() < end_time) {
    self.angles += (var_a3f5b8ecd7aa03c1, 0, 0);
    wait var_517aa845a4d19b1a;
  }

  self rotateTo(var_4e86d226b34439ca, 0.1);
  self waittill(#"rotatedone");
}

function function_8bacd3ca9120538d(bobspeed, height) {
  self endon(#"death");
  self endon(#"hash_a501c3fa3e534ad8");
  level endon(#"game_ended");
  self movez(height, 0.1);
  self waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    self movez(height * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    move_dir *= -1;
  }
}

function function_1c6c02f0af873754() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.var_4c33e1cd56ccc717 = getEnt("rh_col_coffin", "targetname");

  if(!isDefined(level.var_4c33e1cd56ccc717)) {
    return;
  }

  level.var_4c33e1cd56ccc717 connectpaths();
  level.var_4c33e1cd56ccc717 notsolid();
}

function function_b422525417f4cda2() {
  if(isDefined(level.var_4c33e1cd56ccc717)) {
    level.var_4c33e1cd56ccc717 disconnectPaths();
    level.var_4c33e1cd56ccc717 solid();
  }
}