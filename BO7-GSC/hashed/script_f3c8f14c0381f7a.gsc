/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f3c8f14c0381f7a.gsc
*********************************************/

#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_410b54b9533e5a00;

function private autoexec __init__system__() {
  system::register(#"hash_89fc0090c0f4410f", undefined, &function_128310687dc8fd4f, undefined);
}

function function_128310687dc8fd4f() {
  level thread function_913244f0f581644c();
}

function function_913244f0f581644c() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_ae163a412bc4f163", &function_d2be768ee2df4fde, &function_b7ddfa41ad37dafd, &function_d1e8707990948d77, &function_10d9037598090239);
}

function function_d1e8707990948d77() {
  if(utility::issharedfuncdefined("hornet_assault_round", #"hash_511c2d953fa53255")) {
    return !utility::callsharedfunc("hornet_assault_round", #"hash_511c2d953fa53255", "zone_lava_garden_a");
  }
}

function function_10d9037598090239() {
  if(!function_d1e8707990948d77()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/DISABLED_MSG", #type: "HINT_NOBUTTON"};
  }
}

function function_d2be768ee2df4fde() {
  level callback::add("on_relic_challenge_objective_updated", &function_844c88a2f29c8a08);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level callback::add("on_round_start", &on_round_start);
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;
  level.var_65cedb384457695e.var_3bc08f51893973a = 1;
  level.var_65cedb384457695e.var_5633fa3bad23e21b = "sat_zm_relic_purple";
  level utility::flag_set("mq_step_36_complete");

  if(level.var_d24f252481caf90d.var_50e36264d8e1128a) {
    level.var_d24f252481caf90d.var_50e36264d8e1128a delete();
  }

  level.var_41aad01d46c3f9cc = getomnvar("ui_was_savegame_loaded_this_round") ?? 0;
  setomnvar("ui_was_savegame_loaded_this_round", 1);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_b7ddfa41ad37dafd() {
  level callback::remove("on_relic_challenge_objective_updated", &function_844c88a2f29c8a08);
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level callback::remove("on_round_start", &on_round_start);
  level.var_b3d685cfbac74242 = undefined;
  setomnvar("ui_was_savegame_loaded_this_round", level.var_41aad01d46c3f9cc);
  level.var_41aad01d46c3f9cc = undefined;
  wait 1;

  iprintlnbold("<dev string:x5b>");
}

function private on_round_start(params) {
  if(level.var_65cedb384457695e) {
    setomnvar("ui_was_savegame_loaded_this_round", 1);
  }
}

function private on_zombie_ai_spawned(params) {
  wait 1;

  if(self && isalive(self)) {
    var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
    round_number = zm_round_logic::function_c00961f92fc28240();
    round_number = maxint(round_number, var_1c3d219b34d9181b);
    var_8c2db094245b0cd1 = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_88a2e48792cee5a4 ?? 0;
    zombie_utils::function_b9f07a39b299f9d6(round_number, 1);
    zombie_utils::function_b9f07a39b299f9d6(round_number + var_8c2db094245b0cd1, 0);

    if(!isDefined(self.var_13518fb33ec73cc)) {
      self.var_13518fb33ec73cc = round_number;
    }
  }
}

function private function_844c88a2f29c8a08(params) {
  level thread function_2ea0a632a87a0345();
  waitframe();

  switch (level.var_65cedb384457695e.var_3a04ef2068c13fc9) {
    case 1:
      level function_d7728c7ac25b477a();
      break;
    case 2:
      level function_9f7924d2b579df90();
      break;
    case 3:
      level function_218cbd23e2ed5fca();
      break;
    case 4:
      level function_4a2b1b73623a33d1();
      break;
    case 5:
      level function_95efd0dc3c39296a();
      break;
    case 6:
      level function_fe2c1a16d7971acc();
      break;
    default:
      break;
  }
}

function private function_d7728c7ac25b477a() {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level.var_aa68f0927495c6f6.var_73ea3303cf6b3ada = "ar_sec3";
  var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
  round_number = zm_round_logic::function_c00961f92fc28240();
  round_number = maxint(round_number, var_1c3d219b34d9181b);
  level.var_b3d685cfbac74242 = round_number;
  wait 5;
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_800c32584de16273 = #"hash_c870eabe9bdde807";
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, var_800c32584de16273);
  wait 2;
  level callback::add("hornet_assault_round_ended", &function_fc8e0c84b7ba7983);
  level callback::callback("force_assault_round_start");
}

function private function_fc8e0c84b7ba7983(params) {
  if(level callback::exists("hornet_assault_round_ended", &function_fc8e0c84b7ba7983)) {
    level callback::remove("hornet_assault_round_ended", &function_fc8e0c84b7ba7983);
  }

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 1) {
    if(params.b_success) {
      namespace_280f87ba3e1aae8a::function_6c96f35bc477937b(1, 1);
      return;
    }

    if(!isDefined(params.b_success) && level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 1) {
      namespace_280f87ba3e1aae8a::function_6c96f35bc477937b(1, 1);
      return;
    }

    level thread namespace_280f87ba3e1aae8a::function_7a3ab9a462873d15(undefined, 0);
  }
}

function private function_9f7924d2b579df90() {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_1c1045bc5f007321");

  if(utility::issharedfuncdefined(#"hash_8e7d5fde8d2988ea", #"hash_d30bb13aeefc1502")) {
    level thread utility::callsharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_d30bb13aeefc1502");
  }

  foreach(player in level.players) {
    player playlocalsound(#"hash_3a6f936f234c0772");
  }

  level callback::add(#"hash_1c0d5271eaecb02d", &function_398f9cf82ac5bbe4);
  level thread function_c148eb85b6dfb3df("_ring2_falling_rocks_abom_activate", 30);

  if(!isDefined(level.var_8a96c80267039e14)) {
    level.var_8a96c80267039e14 = [];
  }

  time = 30;
  level thread function_6bcea3fe31e60432([], time, 2, level.var_8a96c80267039e14);
  struct = utility::getStruct("crf_z_rng_2", "targetname");

  if(struct) {
    struct.scriptable = spawnscriptable(%"sat_zm_cr_hold_point", struct.origin, struct.angles);
    struct.scriptable = interaction::function_2558ae94964fd952(struct.scriptable, &function_c87181909e4c695a);
    struct.scriptable utility::function_7c10ea82c1e305b8("base", "Usable");
    struct.scriptable.var_94d1ab5da995e573 = 0;
    level.var_8a96c80267039e14[level.var_8a96c80267039e14.size] = struct.scriptable;
  }
}

function private function_c87181909e4c695a(player) {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");

  if(self.var_94d1ab5da995e573) {
    return;
  }

  self.var_929a3ff666a99dac = 1;
  self.var_94d1ab5da995e573 = 1;
  utility::function_7c10ea82c1e305b8("base", "Activated");
  level thread function_2ea0a632a87a0345();
  waitframe();
  var_18608180abc142e8 = [];
  var_18608180abc142e8["zone_third_bailey_west_b"] = 1;
  var_18608180abc142e8["zone_third_bailey_east_b"] = 1;
  var_18608180abc142e8["zone_third_bailey_east_a"] = 1;
  var_18608180abc142e8["zone_third_bailey_west_a"] = 1;
  level thread function_6bcea3fe31e60432(var_18608180abc142e8, 1, 2, level.var_8a96c80267039e14);
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring2_falling_rocks_abom_activate");
  zm_quest::function_9f49b2a045ece8ae(1, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  wait 0.5;
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 0;
  level thread function_c148eb85b6dfb3df("_ring2_falling_rocks_abom_kills");
  var_aab8aa5595fdfa30 = utility::getStructArray("crf_rng_2_flame", "targetname");
  level thread function_98d7d7957ae0e748(var_aab8aa5595fdfa30, level.var_8a96c80267039e14);
  wait 2;
  var_b019719ed237b270 = utility::getStructArray("crf_z_rng_2_abom_spawn", "targetname");
  var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
  round_number = zm_round_logic::function_c00961f92fc28240();
  round_number = maxint(round_number, var_1c3d219b34d9181b);

  foreach(struct in var_b019719ed237b270) {
    zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_abom_hvt", struct, round_number, "elite");
    zombie callback::add(#"on_ai_killed", &function_e93411e09da493b0);
    wait 2;
  }

  iprintlnbold("<dev string:x90>");
}

function private function_e93411e09da493b0(params) {
  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 != 2) {
    return;
  }

  if(!isDefined(level.var_65cedb384457695e.var_25287fcf0b20f31b)) {
    level.var_65cedb384457695e.var_25287fcf0b20f31b = 0;
  }

  level.var_65cedb384457695e.var_6151b55be5bf27cc = 2;
  level.var_65cedb384457695e.var_25287fcf0b20f31b++;
  var_ac59acecbb5adb61 = level.var_65cedb384457695e.var_25287fcf0b20f31b;
  var_184ab040ca3c70a2 = level.var_65cedb384457695e.var_6151b55be5bf27cc;
  var_e4f9c7ba1ee3e69e = var_ac59acecbb5adb61 / var_184ab040ca3c70a2;
  var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
  var_e4f9c7ba1ee3e69e *= 100;
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring2_falling_rocks_abom_kills");
  zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

  if(var_ac59acecbb5adb61 >= var_184ab040ca3c70a2) {
    if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 2) {
      namespace_280f87ba3e1aae8a::function_6c96f35bc477937b(1, 1);
      level thread function_398f9cf82ac5bbe4();
    }
  }
}

function private function_398f9cf82ac5bbe4(params) {
  foreach(scriptable in level.var_8a96c80267039e14) {
    if(scriptable) {
      scriptable freescriptable();
    }
  }

  level.var_8a96c80267039e14 = function_5713d46873b29625(level.var_8a96c80267039e14);
  function_2d68e3feb1a013b0("_ring2_falling_rocks_abom_activate");
  function_2d68e3feb1a013b0("_ring2_falling_rocks_abom_kills");

  if(level callback::exists(#"hash_1c0d5271eaecb02d", &function_398f9cf82ac5bbe4)) {
    level callback::remove(#"hash_1c0d5271eaecb02d", &function_398f9cf82ac5bbe4);
  }

  foreach(player in level.players) {
    player utility::function_7c10ea82c1e305b8("relic_trial_fog", "off");
  }
}

function function_2ea0a632a87a0345() {
  level notify(#"hash_d613de70387424f0");
  waitframe();

  foreach(player in level.players) {
    player utility::function_7c10ea82c1e305b8("relic_trial_fog", "off");
  }
}

function private function_218cbd23e2ed5fca() {
  level callback::add(#"hash_1c0d5271eaecb02d", &function_398f9df82ac5be17);
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;
  level thread function_c148eb85b6dfb3df("_ring3_peeks_push_activate", 30);

  if(!isDefined(level.var_5b7b1c63a431a14b)) {
    level.var_5b7b1c63a431a14b = [];
  }

  level.var_65cedb384457695e.var_2f330fac4b35e941 = [];
  level thread function_6bcea3fe31e60432([], 30, 3, level.var_5b7b1c63a431a14b);

  for(i = 0; i < 21; i++) {
    var_8597e590f80cdb28 = utility::getStruct("crf_z_rng_3_mrp_point_" + i, "targetname");

    if(var_8597e590f80cdb28) {
      level.var_65cedb384457695e.var_2f330fac4b35e941[level.var_65cedb384457695e.var_2f330fac4b35e941.size] = var_8597e590f80cdb28.origin;
    }
  }

  path = level.var_65cedb384457695e.var_2f330fac4b35e941;
  spawn_point = utility::getStruct("crf_z_rng_3_mrp_point_0", "targetname");

  if(spawn_point) {
    spawn_point.scriptable = spawnscriptable(%"sat_zm_cr_hold_point", spawn_point.origin, spawn_point.angles);
    spawn_point.scriptable = interaction::function_2558ae94964fd952(spawn_point.scriptable, &function_d269187988d743e7);
    spawn_point.scriptable utility::function_7c10ea82c1e305b8("base", "Usable");
    spawn_point.scriptable.var_94d1ab5da995e573 = 0;
    spawn_point.scriptable.path = path;
    spawn_point.scriptable.var_686824aa53847c7d = utility::spawn_model("tag_origin", spawn_point.origin, spawn_point.angles);
    spawn_point.scriptable utility::scriptable_setparententity(spawn_point.scriptable.var_686824aa53847c7d);
    level.var_65cedb384457695e.var_935bd244299357fc = spawn_point.scriptable;
  }
}

function private function_d269187988d743e7(player) {
  self notify(#"hash_59cb649ba7dbd626");
  self endon(#"hash_59cb649ba7dbd626");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");

  if(self.var_94d1ab5da995e573) {
    return;
  }

  self.var_929a3ff666a99dac = 1;
  self.var_94d1ab5da995e573 = 1;
  utility::function_7c10ea82c1e305b8("base", "Activated_no_move");
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring3_peeks_push_activate");
  zm_quest::function_9f49b2a045ece8ae(1, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  level thread function_2ea0a632a87a0345();
  wait 0.5;
  level thread function_c148eb85b6dfb3df("_ring3_peeks_push_goal");
  time = 90;
  thread function_63ed7d64bda9eb5b();
  self.var_686824aa53847c7d thread utility::function_2159dd4196ff4b81(self.path, time, 1, 0, 0, 0.5, 0.5, 1);
  self.var_686824aa53847c7d thread function_4d19d6c8c7ae2e19();
  self.var_686824aa53847c7d thread function_7828da26bbb52cf4();

  iprintlnbold("<dev string:xac>");

  foreach(var_5fb4fe43f49ba675 in self.path) {
    var_9e9bcd3c5818482a = getclosestpointonnavmesh(var_5fb4fe43f49ba675) - (0, 0, 15);
    var_e3b4c8e844639905 = spawnscriptable(%"sat_zm_cr_point_edge", var_9e9bcd3c5818482a);
    level.var_5b7b1c63a431a14b[level.var_5b7b1c63a431a14b.size] = var_e3b4c8e844639905;
    wait 0.1;
  }
}

function private function_63ed7d64bda9eb5b() {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"death");
  max_dist = distance2dsquared(self.origin, self.path[20]);

  while(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 3) {
    wait 1;

    if(!self) {
      return;
    }

    current_dist = distance2dsquared(self.origin, self.path[20]);
    var_e4f9c7ba1ee3e69e = current_dist / max_dist;
    var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
    var_e4f9c7ba1ee3e69e *= 100;
    var_e4f9c7ba1ee3e69e = 100 - var_e4f9c7ba1ee3e69e;
    level function_6aaaffb6ce496d78(var_e4f9c7ba1ee3e69e);

    if(var_e4f9c7ba1ee3e69e > 3 && !self.var_66e4b3424417cbde) {
      self.var_66e4b3424417cbde = 1;
    }

    if(self.var_66e4b3424417cbde && var_e4f9c7ba1ee3e69e <= 0) {
      level thread namespace_280f87ba3e1aae8a::function_7a3ab9a462873d15(undefined, 0);
    }

    var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
    var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring3_peeks_push_goal");
    level zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  }
}

function private function_6aaaffb6ce496d78(var_e4f9c7ba1ee3e69e) {
  if(!level.var_65cedb384457695e.var_288a9ab97f25604) {
    level.var_65cedb384457695e.var_288a9ab97f25604 = [];
    level.var_65cedb384457695e.var_288a9ab97f25604[0] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[1] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[5] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[8] = ["zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[15] = ["zombie_ghoul", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[30] = ["zombie_ghoul", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[35] = ["zombie_spawn", "zombie_ghoul"];
    level.var_65cedb384457695e.var_288a9ab97f25604[45] = ["zombie_ghoul", "zombie_ghoul", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[50] = ["zombie_ghoul", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[60] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[70] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[75] = ["zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[80] = ["zombie_ghoul", "zombie_ghoul_hvt"];
    level.var_65cedb384457695e.var_288a9ab97f25604[81] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[85] = ["zombie_ghoul"];
    level.var_65cedb384457695e.var_288a9ab97f25604[86] = ["zombie_ghoul", "zombie_ghoul", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[89] = ["zombie_ghoul", "zombie_ghoul", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[90] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[92] = ["zombie_ghoul", "zombie_ghoul_hvt", "zombie_ghoul_hvt", "zombie_hellhound"];
    level.var_65cedb384457695e.var_288a9ab97f25604[95] = ["zombie_spawn", "zombie_hellhound", "zombie_hellhound", "zombie_hellhound"];
  }

  foreach(key, var_7f4b97117cf67989 in level.var_65cedb384457695e.var_288a9ab97f25604) {
    if(var_e4f9c7ba1ee3e69e >= key && level.var_65cedb384457695e.var_288a9ab97f25604[key]) {
      level.var_65cedb384457695e.var_288a9ab97f25604[key] = undefined;

      if(var_7f4b97117cf67989[0] == "zombie_spawn") {
        level thread function_aadc89d4bc755ca4();
        continue;
      }

      foreach(subclass in var_7f4b97117cf67989) {
        var_2e0dff307c75de20 = subclass;
        var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
        round_number = zm_round_logic::function_c00961f92fc28240();
        round_number = maxint(round_number, var_1c3d219b34d9181b);
        var_de48a45b1c40e0e4 = zone_spawner::function_6776c0f9111aaf8f(var_2e0dff307c75de20, undefined, 1);
        zombie = level thread namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c(var_2e0dff307c75de20, var_de48a45b1c40e0e4, round_number);
      }
    }
  }
}

function private function_aadc89d4bc755ca4() {
  self notify(#"hash_1fc549f11913f109");
  self endon(#"hash_1fc549f11913f109");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 3) {
    level.var_65cedb384457695e.var_1c47584a404d3e80 = 0;
  }

  wait 45;

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 3) {
    level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;
  }
}

function private function_4d19d6c8c7ae2e19() {
  self notify(#"hash_9f5b80b29bab323f");
  self endon(#"hash_9f5b80b29bab323f");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");

  while(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 3) {
    players = getplayersinradius(self.origin, 225);

    if(players.size > 0) {
      self.var_3b0701f0112a13fe = 1;
    } else {
      self.var_3b0701f0112a13fe = -0.8;
    }

    wait 0.5;
  }
}

function private function_7828da26bbb52cf4() {
  self notify(#"hash_6611f91d4c49a6fd");
  self endon(#"hash_6611f91d4c49a6fd");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self waittill(#"stop_curve");

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 3) {
    namespace_280f87ba3e1aae8a::function_6c96f35bc477937b(1, 1);
  }

  level function_398f9df82ac5be17();
}

function private function_3aa52f997c68d381() {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"death");
  wait 2;

  if(self && isalive(self)) {
    var_77d36e81a6f92b70 = "run";

    if(issubstr(self.subclass, "zombie_base")) {
      chance = 75;

      if(chance) {
        var_77d36e81a6f92b70 = "sprint";
      } else {
        var_77d36e81a6f92b70 = "run";
      }

      utility::callsharedfunc(#"zombie_utils", #"setmovespeed", var_77d36e81a6f92b70, "relic_challenge", 9);
    }
  }
}

function private function_398f9df82ac5be17(params) {
  utility::clearsharedfunc(#"relics", #"hash_b2dd3117e28e0ada");

  if(level callback::exists(#"hash_1c0d5271eaecb02d", &function_398f9df82ac5be17)) {
    level callback::remove(#"hash_1c0d5271eaecb02d", &function_398f9df82ac5be17);
  }

  foreach(scriptable in level.var_5b7b1c63a431a14b) {
    if(scriptable) {
      scriptable freescriptable();
    }
  }

  if(params.var_c5acdbec60b34aab == 0) {
    if(level.var_65cedb384457695e.var_935bd244299357fc) {
      level.var_65cedb384457695e.var_935bd244299357fc freescriptable();
    }
  }

  foreach(player in level.players) {
    player utility::function_7c10ea82c1e305b8("relic_trial_fog", "off");
  }

  level.var_5b7b1c63a431a14b = function_5713d46873b29625(level.var_5b7b1c63a431a14b);
  function_2d68e3feb1a013b0("_ring3_peeks_push_activate");
  function_2d68e3feb1a013b0("_ring3_peeks_push_goal");
}

function private function_4a2b1b73623a33d1() {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level callback::add(#"hash_1c0d5271eaecb02d", &function_398f9af82ac5b77e);
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;
  level.var_c7eafa733421267e = [];
  level thread function_c148eb85b6dfb3df("_ring4_orion_kills");
  wait 2;

  foreach(player in level.players) {
    player thread function_d698e22b176538af();
  }

  if(level.var_65cedb384457695e.var_935bd244299357fc) {
    spawnorigin = level.var_65cedb384457695e.var_935bd244299357fc.origin + (0, 0, 40);
    spawnangles = level.var_65cedb384457695e.var_935bd244299357fc.angles;
    common_item::function_e08da1075e1758ef("weapon", &function_6f3540b51af7902b);
    level callback::add(#"player_item_pickup", &function_de45879b7dd577b0);
    level.var_65cedb384457695e.var_13c444c9c68b22d4 = {
      #spawnangles: spawnangles, #spawnorigin: spawnorigin, #weapon: function_ba8c1d5fa204bd45(spawnorigin, spawnangles)
    };
    var_be1024dafa17d644 = spawnscriptable(%"hash_5b6f5948cd2a3b5a", spawnorigin, spawnangles);
    level.var_c7eafa733421267e[level.var_c7eafa733421267e.size] = level.var_65cedb384457695e.var_935bd244299357fc;
    level.var_c7eafa733421267e[level.var_c7eafa733421267e.size] = var_be1024dafa17d644;
  }

  wait 5;
  utility::registersharedfunc(#"relics", #"hash_b2dd3117e28e0ada", &function_4d27ca5d77ad4d26);
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 0;
  var_b019719ed237b270 = utility::getStructArray("crf_z_rng_4_orion_spawn", "targetname");
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_c221c63aa4ddfeb0);

  foreach(struct in var_b019719ed237b270) {
    level thread function_c2c25c515c6dd3d(struct);
    wait 2;
  }
}

function private function_c2c25c515c6dd3d(spawnstruct) {
  var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
  round_number = zm_round_logic::function_c00961f92fc28240();
  round_number = maxint(round_number, var_1c3d219b34d9181b);
  zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_orion", spawnstruct, round_number, "special");

  if(zombie) {
    zombie callback::add(#"on_ai_killed", &function_a0028a72164abd68);
  }
}

function private function_ba8c1d5fa204bd45(origin, angles) {
  var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_me_elnath_ultra");
  spawnoptions = common_item::function_bc5ff2958b71a708(origin, angles);
  spawnoptions.var_545526f5ef64607 = 4;
  spawnoptions.critical = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  Katana = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);
  level.var_c7eafa733421267e[level.var_c7eafa733421267e.size] = Katana;
  return Katana;
}

function private function_6f3540b51af7902b(params) {
  waittillframeend();

  if(params.spawnoptions.spawningentity && isPlayer(params.spawnoptions.spawningentity)) {
    if(params.item.weaponobj.basename == "sat_me_elnath_mp") {
      common_item::function_869d7676e359a627(params.item);
    }
  }
}

function private function_de45879b7dd577b0(params) {
  if(params.item == level.var_65cedb384457695e.var_13c444c9c68b22d4.weapon) {
    origin = level.var_65cedb384457695e.var_13c444c9c68b22d4.spawnorigin;
    angles = level.var_65cedb384457695e.var_13c444c9c68b22d4.spawnangles;
    wait 0.1;

    if(!level.var_65cedb384457695e.var_13c444c9c68b22d4.weapon) {
      level.var_65cedb384457695e.var_13c444c9c68b22d4.weapon = function_ba8c1d5fa204bd45(origin, angles);
    }
  }
}

function private function_d698e22b176538af() {
  self notify(#"hash_dba4edf4e2cba0c6");
  self endon(#"hash_dba4edf4e2cba0c6");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"death_or_disconnect");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  if(isPlayer(self)) {
    zm_utility::function_d47920bb0d5fa327("relicchallenge_peeks_ring4");
    zm_utility::function_92275a9d3969d91d(1, 1, 0, 1, 1, 1, 1);
    var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_me_elnath");
    var_6828becb300b1c44 = item_weapon::function_e3101668a21a4237(var_8a61d4195b4b6e64);
    weapon = weapon::buildweapon(var_8a61d4195b4b6e64.baseweapon, var_6828becb300b1c44.attachments);
    self giveweapon(weapon);
    weapon::function_b4c9549dee5d0fc5(weapon);
    self switchtoweapon(weapon);
    var_f053459cfbfb9e3 = utility::callsharedfunc(#"pack_a_punch", #"pap_weapon", weapon, 3);
    item_weapon::function_40e1cbd0e1f47d1a(var_f053459cfbfb9e3, 5);
  }
}

function private function_eb65bf0431884920() {
  self notify(#"hash_29d9cdb19c92b8f4");
  self endon(#"hash_29d9cdb19c92b8f4");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"death_or_disconnect");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  zm_utility::function_663d59490abc834f();
}

function private function_c221c63aa4ddfeb0(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;

  if(self.subclass == "zombie_orion") {
    if(dmg_struct.objweapon.basename == "sat_me_elnath_mp" && player.var_9606da20c1b52a78) {
      namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    } else {
      idamage = 0;
      namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
    }
  }

  return idamage;
}

function private function_a0028a72164abd68(params) {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_632654f6513efa6c");

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 != 4) {
    return;
  }

  if(!isDefined(level.var_65cedb384457695e.var_a41e6d983e048f41)) {
    level.var_65cedb384457695e.var_a41e6d983e048f41 = 0;
  }

  level.var_65cedb384457695e.var_d83c14453870d600 = 4;
  level.var_65cedb384457695e.var_a41e6d983e048f41++;
  var_ac59acecbb5adb61 = level.var_65cedb384457695e.var_a41e6d983e048f41;
  var_184ab040ca3c70a2 = level.var_65cedb384457695e.var_d83c14453870d600;
  var_e4f9c7ba1ee3e69e = var_ac59acecbb5adb61 / var_184ab040ca3c70a2;
  var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
  var_e4f9c7ba1ee3e69e *= 100;
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring4_orion_kills");
  zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

  if(var_ac59acecbb5adb61 >= var_184ab040ca3c70a2) {
    if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 4) {
      namespace_280f87ba3e1aae8a::function_6c96f35bc477937b(1, 1);
      level thread function_398f9af82ac5b77e();
      return;
    }
  }

  wait 3;
  var_b019719ed237b270 = utility::getStructArray("crf_z_rng_4_orion_spawn", "targetname");
  level thread function_c2c25c515c6dd3d(var_b019719ed237b270[0]);
}

function private function_4d27ca5d77ad4d26() {
  wait 2;

  if(self && isalive(self)) {
    var_77d36e81a6f92b70 = "run";

    if(issubstr(self.subclass, "zombie_base")) {
      chance = 40;

      if(chance) {
        var_77d36e81a6f92b70 = "sprint";
      } else {
        var_77d36e81a6f92b70 = "run";
      }

      utility::callsharedfunc(#"zombie_utils", #"setmovespeed", var_77d36e81a6f92b70, "relic_challenge", 9);
    }
  }
}

function private function_398f9af82ac5b77e(params) {
  level notify(#"hash_632654f6513efa6c");
  level utility::clearsharedfunc(#"relics", #"hash_b2dd3117e28e0ada");
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");

  if(level callback::exists(#"hash_1c0d5271eaecb02d", &function_398f9af82ac5b77e)) {
    level callback::remove(#"hash_1c0d5271eaecb02d", &function_398f9af82ac5b77e);
  }

  if(level callback::exists(#"player_item_pickup", &function_de45879b7dd577b0)) {
    level callback::remove(#"player_item_pickup", &function_de45879b7dd577b0);
  }

  foreach(scriptable in level.var_c7eafa733421267e) {
    if(scriptable) {
      scriptable freescriptable();
    }
  }

  level.var_c7eafa733421267e = function_5713d46873b29625(level.var_c7eafa733421267e);

  foreach(player in level.players) {
    player thread function_eb65bf0431884920();
  }

  foreach(player in level.players) {
    player utility::function_7c10ea82c1e305b8("relic_trial_fog", "off");
  }

  function_2d68e3feb1a013b0("_ring4_orion_kills");
}

function private function_95efd0dc3c39296a() {
  level callback::add(#"hash_1c0d5271eaecb02d", &function_398f9bf82ac5b9b1);
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;
  level thread function_c148eb85b6dfb3df("_ring5_activate", 30);
  level thread utility::callsharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_a3b5e79a2097cdf9", "zone_main_bailey_d");

  if(!isDefined(level.var_314b13203ad8d55)) {
    level.var_314b13203ad8d55 = [];
  }

  time = 30;
  level thread function_6bcea3fe31e60432([], time, 5, level.var_314b13203ad8d55);
  struct = utility::getStruct("crf_z_rng_5", "targetname");

  if(struct) {
    struct.scriptable = spawnscriptable(%"sat_zm_cr_hold_point", struct.origin, struct.angles);
    struct.scriptable = interaction::function_2558ae94964fd952(struct.scriptable, &function_94955adf43d7fd1);
    struct.scriptable utility::function_7c10ea82c1e305b8("base", "Usable");
    struct.scriptable.var_94d1ab5da995e573 = 0;
    level.var_314b13203ad8d55[level.var_314b13203ad8d55.size] = struct.scriptable;
  }
}

function private function_94955adf43d7fd1(player) {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_f314fc2e89d7eccd");

  if(self.var_94d1ab5da995e573) {
    return;
  }

  level thread function_2ea0a632a87a0345();
  waitframe();

  if(!isDefined(level.var_65cedb384457695e.var_4d8921ec69b211ad)) {
    level.var_65cedb384457695e.var_4d8921ec69b211ad = 0;
  }

  if(!isDefined(level.var_65cedb384457695e.var_f05969d4d9c7dddf)) {
    level.var_65cedb384457695e.var_f05969d4d9c7dddf = 0;
  }

  self.var_929a3ff666a99dac = 1;
  self.var_94d1ab5da995e573 = 1;
  utility::function_7c10ea82c1e305b8("base", "Activated");
  var_18608180abc142e8 = [];
  var_18608180abc142e8["zone_main_bailey_d"] = 1;
  var_18608180abc142e8["zone_main_bailey_b"] = 1;
  var_18608180abc142e8["zone_main_bailey_a"] = 1;
  var_18608180abc142e8["zone_main_bailey_c"] = 1;
  level thread function_6bcea3fe31e60432(var_18608180abc142e8, 1, 5, level.var_314b13203ad8d55);
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring5_activate");
  zm_quest::function_9f49b2a045ece8ae(1, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  wait 0.5;
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 0;
  level thread function_c148eb85b6dfb3df("_ring5_ghoul_kills");
  var_aab8aa5595fdfa30 = utility::getStructArray("crf_rng_5_flame", "targetname");
  level thread function_98d7d7957ae0e748(var_aab8aa5595fdfa30, level.var_314b13203ad8d55);
  wait 2;
  level thread function_24b582a7008fd051();

  iprintlnbold("<dev string:xc8>");
}

function private function_24b582a7008fd051() {
  self notify(#"hash_7ec4b8aae4fb588e");
  self endon(#"hash_7ec4b8aae4fb588e");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_f314fc2e89d7eccd");

  while(level.var_65cedb384457695e.var_4d8921ec69b211ad < 4 && level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 5) {
    if(level.var_65cedb384457695e.var_f05969d4d9c7dddf < 2) {
      var_de48a45b1c40e0e4 = zone_spawner::function_6776c0f9111aaf8f("zombie_ghoul_hvt", undefined, 1);
      var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
      round_number = zm_round_logic::function_c00961f92fc28240();
      round_number = maxint(round_number, var_1c3d219b34d9181b);
      zombie = namespace_280f87ba3e1aae8a::function_fcc576ce75ae207c("zombie_ghoul_hvt", var_de48a45b1c40e0e4, round_number, "special");
      level.var_65cedb384457695e.var_f05969d4d9c7dddf++;

      if(zombie) {
        zombie callback::add(#"on_ai_killed", &function_8f34a74814e7adf);
      }
    }

    wait 3;
  }
}

function private function_8f34a74814e7adf(params) {
  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 != 5) {
    return;
  }

  level.var_65cedb384457695e.var_e3f9cc6f211249c4 = 4;
  level.var_65cedb384457695e.var_4d8921ec69b211ad++;
  level.var_65cedb384457695e.var_f05969d4d9c7dddf--;
  var_ac59acecbb5adb61 = level.var_65cedb384457695e.var_4d8921ec69b211ad;
  var_184ab040ca3c70a2 = level.var_65cedb384457695e.var_e3f9cc6f211249c4;
  var_e4f9c7ba1ee3e69e = var_ac59acecbb5adb61 / var_184ab040ca3c70a2;
  var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
  var_e4f9c7ba1ee3e69e *= 100;
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring5_ghoul_kills");
  zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

  if(var_ac59acecbb5adb61 >= var_184ab040ca3c70a2) {
    if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 5) {
      namespace_280f87ba3e1aae8a::function_6c96f35bc477937b(1, 1);
      level thread function_398f9bf82ac5b9b1();
    }
  }
}

function private function_398f9bf82ac5b9b1(params) {
  level notify(#"hash_f314fc2e89d7eccd");

  if(level callback::exists(#"hash_1c0d5271eaecb02d", &function_398f9bf82ac5b9b1)) {
    level callback::remove(#"hash_1c0d5271eaecb02d", &function_398f9bf82ac5b9b1);
  }

  foreach(scriptable in level.var_314b13203ad8d55) {
    if(scriptable) {
      scriptable freescriptable();
    }
  }

  level.var_314b13203ad8d55 = function_5713d46873b29625(level.var_314b13203ad8d55);
  function_2d68e3feb1a013b0("_ring5_activate");
  function_2d68e3feb1a013b0("_ring5_ghoul_kills");

  foreach(player in level.players) {
    player utility::function_7c10ea82c1e305b8("relic_trial_fog", "off");
  }

  utility::callsharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_b1637e4daf0e7578", "zone_main_bailey_d");
}

function private function_fe2c1a16d7971acc() {
  level callback::add(#"hash_1c0d5271eaecb02d", &function_398f98f82ac5b318);
  level thread function_c148eb85b6dfb3df("_ring6_activate");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"relic_complete");
  level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;

  if(!isDefined(level.var_e0f1325b6f382958)) {
    level.var_e0f1325b6f382958 = [];
  }

  struct = utility::getStruct("crf_z_rng_6", "targetname");

  if(struct) {
    struct.scriptable = spawnscriptable(%"hash_e14f6fb777c63dc", struct.origin, struct.angles + (0, -90, 0));
    struct.scriptable = interaction::function_2558ae94964fd952(struct.scriptable, &function_19399fcf0cc4f5c6, undefined, undefined);
    struct.scriptable utility::function_7c10ea82c1e305b8("base", "Usable");
    struct.scriptable.var_94d1ab5da995e573 = 0;
    level.var_e0f1325b6f382958[level.var_e0f1325b6f382958.size] = struct.scriptable;
  }
}

function private function_19399fcf0cc4f5c6(player) {
  level endon(#"game_ended");

  if(self.var_94d1ab5da995e573) {
    return;
  }

  self.var_929a3ff666a99dac = 1;
  self.var_94d1ab5da995e573 = 1;
  utility::function_7c10ea82c1e305b8("base", "Activated");
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_ring6_activate");
  zm_quest::function_9f49b2a045ece8ae(1, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  level thread namespace_280f87ba3e1aae8a::function_834b256c06132a78(level.var_65cedb384457695e.var_596590136b015a9e);
  wait 1;

  foreach(player in level.players) {
    player playsoundevent(%"sndevent_teleportation_player_2d");
  }

  wait 3;
  level.var_7a0e1cc5121e500d = 0;
  var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
  round_number = zm_round_logic::function_c00961f92fc28240();
  round_number = maxint(round_number, var_1c3d219b34d9181b);
  level thread utility::callsharedfunc(#"hash_2e016233ad60f72", #"start_boss_fight", round_number);
  wait 5;
  level thread function_c148eb85b6dfb3df("_ring6_final", 666);
  level thread function_6bcea3fe31e60432([], 666, 6, level.var_e0f1325b6f382958);

  iprintlnbold("<dev string:xe4>");
}

function private function_398f98f82ac5b318(params) {
  if(level callback::exists(#"hash_1c0d5271eaecb02d", &function_398f98f82ac5b318)) {
    level callback::remove(#"hash_1c0d5271eaecb02d", &function_398f98f82ac5b318);
  }

  foreach(scriptable in level.var_e0f1325b6f382958) {
    if(scriptable) {
      scriptable freescriptable();
    }
  }

  level.var_e0f1325b6f382958 = function_5713d46873b29625(level.var_e0f1325b6f382958);
  function_2d68e3feb1a013b0("_ring6_activate");
  function_2d68e3feb1a013b0("_ring6_final");
  level thread function_2ea0a632a87a0345();
}

function private function_c148eb85b6dfb3df(step_name, timer) {
  level endon(#"game_ended");
  wait 1;
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, step_name);
  zm_quest::function_cd1f2fee4749fb0a(1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_9f49b2a045ece8ae(0, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

  if(timer) {
    zm_quest::function_612a9ad0db22c29c(timer * 1000, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  }
}

function private function_2d68e3feb1a013b0(step_name) {
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, step_name);
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
}

function private function_6bcea3fe31e60432(var_18608180abc142e8, time, var_62a6b384c0358219, var_ae24ae53d8a1ceb) {
  self notify(#"hash_d5540d20d6acf661");
  self endon(#"hash_d5540d20d6acf661");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_d613de70387424f0");
  wait time + 6;

  while(level.var_65cedb384457695e.var_3a04ef2068c13fc9 == var_62a6b384c0358219) {
    foreach(player in level.players) {
      if(!isPlayer(player)) {
        continue;
      }

      zone = player zone_manager::get_current_zone();

      if(zone.script_zone_name && var_18608180abc142e8[zone.script_zone_name]) {
        player utility::function_7c10ea82c1e305b8("relic_trial_fog", "off");
        continue;
      }

      if(!player val::get("freezecontrols")) {
        player utility::function_7c10ea82c1e305b8("relic_trial_fog", "on");
        player dodamage(25, player.origin, player, player, "MOD_UNKNOWN");
      }
    }

    wait 1;
  }
}

function private function_98d7d7957ae0e748(var_8cbc5bcddd60888d, var_ae24ae53d8a1ceb) {
  if(var_8cbc5bcddd60888d.size > 0) {
    foreach(struct in var_8cbc5bcddd60888d) {
      wait 0.1;
      point = struct.origin;
      var_9e9bcd3c5818482a = getclosestpointonnavmesh(point) - (0, 0, 15);
      struct.scriptable = spawnscriptable(%"sat_zm_cr_point_edge", var_9e9bcd3c5818482a, struct.angles);
      var_ae24ae53d8a1ceb[var_ae24ae53d8a1ceb.size] = struct.scriptable;
    }
  }
}