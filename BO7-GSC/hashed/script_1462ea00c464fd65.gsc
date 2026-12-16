/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1462ea00c464fd65.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_rocker.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_jump_cs.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_22e9e2817f6ff811;

function private autoexec __init__system__() {
  system::register(#"hash_88a1e98ce23c387c", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_5887a7cc08cc193e", 1)) {
    return;
  }

  namespace_a6b88ac0cf623fc8::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_3ac691e9a9b8025 = zm_quest::get_quest(#"hash_48fe39864a04eedd");
  zm_quest::register_quest_step(#"hash_48fe39864a04eedd", #"hash_87017534a4d72f20", &function_4e03f041d555a4ff, &function_4663f788a0b25a62);
  function_3228e1e8a3feee63();
  level zm_save::function_1f44a48caae2acbf();
  level.var_3ac691e9a9b8025 thread zm_quest::start_quest(#"hash_48fe39864a04eedd");

  function_bbecf23170ccb534();
}

function private function_4e03f041d555a4ff(b_skipped, var_97787b06ac7d7c0f) {
  level.var_3ac691e9a9b8025.var_51ceb27be5ad76da = level zm_quest::function_73720cdf21c3cfd7(#"hash_48fe39864a04eedd", #"hash_ceb71db41fce625c") ?? 0;
  level callback::add("on_round_start", &on_round_start);
  level thread function_673012b5e0807654();
  level thread function_81eb7bf43ec17c43();
  level waittill(#"hash_61053a94ee16dfd4");
}

function private function_4663f788a0b25a62(b_skipped, var_97787b06ac7d7c0f) {}

function private on_round_start(params) {
  wait randomintrange(20, 60);

  if(params.roundnumber >= 9 && params.roundnumber % 3 == 0) {
    rock = namespace_6e941f41ff03e967::function_49a6f3d88d8f4381("rkr_bt");
  }
}

function private function_3228e1e8a3feee63() {
  var_91bed5636f5f050d = getnoentvolumearray("jp_secvol", "targetname");
  level.var_3ac691e9a9b8025.var_ac4d45b94bf855d = arraysort(var_91bed5636f5f050d, undefined, &function_bdb8effb5902f6d9);
  var_5366117d7fb19440 = utility::getStructArray("jp_prp", "targetname");
  level.var_3ac691e9a9b8025.var_976b290c85c78470 = [];

  for(i = 0; i < 4; i++) {
    level.var_3ac691e9a9b8025.var_976b290c85c78470[i] = [];
  }

  foreach(prop in var_5366117d7fb19440) {
    switch (prop.groupid) {
      case #"hash_b4f94489f5ad4399":
        level.var_3ac691e9a9b8025.var_976b290c85c78470[0][level.var_3ac691e9a9b8025.var_976b290c85c78470[0].size] = prop;
        break;
      case #"hash_b4f94189f5ad3ee0":
        level.var_3ac691e9a9b8025.var_976b290c85c78470[1][level.var_3ac691e9a9b8025.var_976b290c85c78470[1].size] = prop;
        break;
      case #"hash_b4f94289f5ad4073":
        level.var_3ac691e9a9b8025.var_976b290c85c78470[2][level.var_3ac691e9a9b8025.var_976b290c85c78470[2].size] = prop;
        break;
      case #"hash_b4f94789f5ad4852":
        level.var_3ac691e9a9b8025.var_976b290c85c78470[3][level.var_3ac691e9a9b8025.var_976b290c85c78470[3].size] = prop;
        break;
    }
  }

  var_29aaa1cca8867f54 = utility::getStructArray("jp_kma", "targetname");
  level.var_3ac691e9a9b8025.Komainu = [];

  foreach(struct in var_29aaa1cca8867f54) {
    level.var_3ac691e9a9b8025.Komainu[level.var_3ac691e9a9b8025.Komainu.size] = struct;
  }

  level.var_3ac691e9a9b8025.var_c2c8c340a0966252 = utility::getStructArray("jp_kma_end", "targetname");
  level.var_3ac691e9a9b8025.var_e138ba9e35c679eb = 0;

  foreach(struct in level.var_3ac691e9a9b8025.var_c2c8c340a0966252) {
    struct.var_6bca1ec7c00c2f9 = 0;
  }

  level.var_3ac691e9a9b8025.var_3bfd1ad32ac1f2be = utility::getStruct("jp_return", "targetname");
}

function private function_bdb8effb5902f6d9(item1, item2) {
  return int(item1.script_noteworthy) < int(item2.script_noteworthy);
}

function private function_673012b5e0807654() {
  level.var_3ac691e9a9b8025.var_f7d62f38873555bf = [];

  for(i = 0; i < 4; i++) {
    level.var_3ac691e9a9b8025.var_f7d62f38873555bf[i] = 0;
  }

  for(i = 0; i < level.var_3ac691e9a9b8025.var_ac4d45b94bf855d.size; i++) {
    level.var_3ac691e9a9b8025.var_ac4d45b94bf855d[i] thread function_bd3d38c29d6abe22(i);
  }
}

function private function_81eb7bf43ec17c43() {
  level endon(#"game_ended");
  [trigger] = getnoentvolumearray("jp_dis_plach", "targetname");
  var_6b84daaef51f2c47 = getEnt("rky_pc_bm", "targetname");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent) && isalive(ent) && !isDefined(ent.var_f3375f58fe986a8d)) {
      ent thread function_71a3b7ca24da7c56(var_6b84daaef51f2c47);
    }
  }
}

function private function_71a3b7ca24da7c56(var_6b84daaef51f2c47) {
  self notify(#"hash_bccbe76202531ed2");
  self endon(#"hash_bccbe76202531ed2");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f7de223073091144");
  level endon(#"game_ended");

  while(true) {
    while(!self isonground()) {
      wait 0.1;
    }

    ground_ent = self getgroundentity();

    if(ground_ent && ground_ent == var_6b84daaef51f2c47) {
      val::set("jp_on_rock", "ignoreme", 1);
      self.var_40ecaafdee9445f1 = 1;
      self.var_d850a8005d90a474 = 1;
      self.var_89ff21882a827bae = 1;
    } else if(!isDefined(self.var_1256becff881d56e)) {
      val::reset("jp_on_rock", "ignoreme");
      self.var_40ecaafdee9445f1 = undefined;
      self.var_d850a8005d90a474 = undefined;
      self.var_89ff21882a827bae = undefined;
      return;
    }

    wait 4;
  }
}

function private function_bd3d38c29d6abe22(n_index) {
  level endon(#"game_ended");
  var_e7e8d3d43a4d3cd5 = level.var_3ac691e9a9b8025.var_ac4d45b94bf855d.size - 1;

  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(!isDefined(player.var_757ccdd90a574cd8)) {
      player.var_757ccdd90a574cd8 = [];
    }

    var_4601e225fac0e0bd = player.var_757ccdd90a574cd8.size;

    if(n_index != var_4601e225fac0e0bd) {
      continue;
    }

    player.var_757ccdd90a574cd8[player.var_757ccdd90a574cd8.size] = n_index;

    if(n_index == 0 && !player.var_ae118624d30a0fe5) {
      player notify(#"hash_f7de223073091144");
      player.var_ae118624d30a0fe5 = self;
      var_f518001a55f3ed70 = function_3d59e7b705eaf197(n_index);
      player.var_1256becff881d56e = gettime() + var_f518001a55f3ed70 * 1000;
      player val::set("jp_on_rock", "ignoreme", 1);
      player.var_40ecaafdee9445f1 = 1;
      player.var_d850a8005d90a474 = 1;
      player.var_89ff21882a827bae = 1;
      player zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
      player zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
      player zm_quest::function_612a9ad0db22c29c(var_f518001a55f3ed70 * 1000, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
      player thread function_5ab3dea565de9356();
      player thread function_2111eb7c9f47e52();
      player thread function_a531a22d38de57fc();
      player thread function_114da2b9aa3bc85c();
      player thread function_a14371d1f33bd98a();
    } else {
      player.var_ae118624d30a0fe5 = self;
      var_f518001a55f3ed70 = function_3d59e7b705eaf197(n_index);
      player.var_1256becff881d56e += var_f518001a55f3ed70 * 1000;
      var_c0bb4f23bd82854c = player.var_1256becff881d56e - gettime();

      if(var_c0bb4f23bd82854c < 0) {
        var_c0bb4f23bd82854c = 0;
      }

      player zm_quest::function_612a9ad0db22c29c(var_c0bb4f23bd82854c, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
      player playsoundtoplayer("evt_success_stinger", player);
    }

    if(n_index < level.var_3ac691e9a9b8025.Komainu.size) {
      struct = level.var_3ac691e9a9b8025.Komainu[n_index];
      level.var_3ac691e9a9b8025.Komainu[n_index].sbl = spawnscriptable(%"zm_sat_hornet_komainu", struct.origin, struct.angles);
    }

    if(n_index >= 1) {
      var_b43e36c2fd90bef2 = n_index - 1;

      if(var_b43e36c2fd90bef2 < level.var_3ac691e9a9b8025.Komainu.size) {
        level.var_3ac691e9a9b8025.Komainu[var_b43e36c2fd90bef2].sbl utility::function_32b24db3127bff40("base", "ready_alt");
      }
    }

    if(n_index == var_e7e8d3d43a4d3cd5) {
      player playsoundtoplayer("evt_ee_complete_success_stinger", player);
      player zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
      player notify(#"hash_ae674e23055f2f53");
      player function_769aafd3d9289772(1);
      level thread function_9fad22591b22801b(player);
      function_549e3b3bf26e0b43();
      continue;
    }

    if(n_index < 4 && !level.var_3ac691e9a9b8025.var_f7d62f38873555bf[n_index]) {
      level.var_3ac691e9a9b8025.var_f7d62f38873555bf[n_index] = 1;
      thread function_d3f9ed2c46cafd18(n_index);
    }
  }
}

function private function_769aafd3d9289772(var_89dbfa31775e99cd) {
  self.var_757ccdd90a574cd8 = undefined;
  self.var_ae118624d30a0fe5 = undefined;
  self.var_1256becff881d56e = undefined;
  self.var_40ecaafdee9445f1 = undefined;
  self.var_d850a8005d90a474 = undefined;
  self.var_89ff21882a827bae = undefined;
  self.var_f3375f58fe986a8d = undefined;

  if(var_89dbfa31775e99cd) {
    utility::delaythread(13, &val::reset, "jp_on_rock", "ignoreme");
    return;
  }

  val::reset("jp_on_rock", "ignoreme");
}

function private function_5ab3dea565de9356() {
  self endon(#"disconnect");
  self endon(#"hash_ae674e23055f2f53");
  level endon(#"hornet_mq_bossfight_fasttravel_started");
  level endon(#"neigh_voting_passed");
  self waittill(#"hash_cb4ba32be0443801");
  self playsoundtoplayer("evt_ee_fail_stinger", self);

  if(!isDefined(self.var_c4c887cfbd9bba22)) {
    self.var_c4c887cfbd9bba22 = 1;
    thread zm_vo::function_8c1a12974bd11f01("hornet_hesd2_world_at_parkour_fail", #"bc_flavor_player_negative");
  }

  zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
  var_3bfd1ad32ac1f2be = level.var_3ac691e9a9b8025.var_3bfd1ad32ac1f2be;
  self setOrigin(var_3bfd1ad32ac1f2be.origin);

  if(isDefined(var_3bfd1ad32ac1f2be.angles)) {
    self setplayerangles(var_3bfd1ad32ac1f2be.angles);
  }

  wait 1;
  function_769aafd3d9289772();
  function_549e3b3bf26e0b43();
  self notify(#"hash_ae674e23055f2f53");
}

function private function_2111eb7c9f47e52() {
  self endon(#"disconnect");
  self endon(#"hash_ae674e23055f2f53");
  self endon(#"hash_cb4ba32be0443801");
  level utility::waittill_any("hornet_mq_bossfight_fasttravel_started", "neigh_voting_passed");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
  function_769aafd3d9289772();
  function_549e3b3bf26e0b43();
  self notify(#"hash_ae674e23055f2f53");
}

function private function_114da2b9aa3bc85c() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_ae674e23055f2f53");

  while(isDefined(self.var_1256becff881d56e)) {
    var_c0bb4f23bd82854c = self.var_1256becff881d56e - gettime();
    var_b4a60d23502437a0 = int(var_c0bb4f23bd82854c / 1000);

    if(var_c0bb4f23bd82854c < 0) {
      var_c0bb4f23bd82854c = 0;
      break;
    }

    zm_quest::function_612a9ad0db22c29c(var_b4a60d23502437a0 * 1000, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
    wait 1;
  }

  self notify(#"hash_cb4ba32be0443801");
}

function private function_a14371d1f33bd98a() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_ae674e23055f2f53");

  while(isDefined(self.var_1256becff881d56e)) {
    level waittill(#"hash_7bdf5ebd10ff8691");
    wait 1;
    zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
    zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_48fe39864a04eedd", #"hash_b1a4736168e71764");
  }
}

function private function_a531a22d38de57fc() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_ae674e23055f2f53");

  while(true) {
    while(!self.var_d682d30b84057103) {
      wait 0.1;
    }

    wait 0.25;
    self freezecontrols(1);

    if(isDefined(self.var_ae118624d30a0fe5)) {
      self setOrigin(self.var_ae118624d30a0fe5.origin + (0, 0, 96));
      self playsoundtoplayer("evt_fail_stinger", self);
    }

    wait 0.1;
    self freezecontrols(0);

    while(self.var_d682d30b84057103) {
      wait 0.05;
    }
  }
}

function private function_d3f9ed2c46cafd18(n_index) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  a_structs = level.var_3ac691e9a9b8025.var_976b290c85c78470[n_index];
  v_offset = (0, 0, -100);

  foreach(struct in a_structs) {
    level thread function_4758b35908ab9001(struct, v_offset);
    waitframe();
  }
}

function private function_4758b35908ab9001(struct, v_offset) {
  if(isDefined(struct.sbl)) {
    return;
  }

  v_spawn_pos = struct.origin + v_offset;
  obstacle = spawnscriptable(%"hash_5896e4c5490ea260", v_spawn_pos, struct.angles);
  e_mover = utility::spawn_model("tag_origin", v_spawn_pos, struct.angles);
  struct.sbl = obstacle;
  struct.e_mover = e_mover;
  e_mover endon(#"deleted");

  if(struct.script_noteworthy) {
    obstacle utility::function_32b24db3127bff40("model", struct.script_noteworthy);
  }

  obstacle scriptablesetparententity(e_mover, (0, 0, 0), (0, 0, 0));
  e_mover thread utility::play_loop_sound_on_entity("evt_trail_lp");
  e_mover moveTo(struct.origin, 3, 0, 3);
  e_mover waittill(#"movedone");
  e_mover utility::stop_loop_sound_on_entity("evt_trail_lp");

  if(struct.script_label == "bobber") {
    obstacle.e_mover = e_mover;

    if(struct.target) {
      obstacle.var_a383658920956518 = float(struct.target);
    }

    obstacle thread function_40015cef400623c();
    return;
  }

  if(struct.script_label == "sinker") {
    obstacle.e_mover = e_mover;
    obstacle thread function_7b0d29df990c0d4();
    return;
  }

  e_mover delete();
  struct.e_mover = undefined;
}

function private function_40015cef400623c() {
  level endon(#"game_ended");
  self.e_mover endon(#"deleted");
  e_mover = self.e_mover;

  if(self.var_a383658920956518) {
    wait self.var_a383658920956518;
  }

  while(true) {
    e_mover movez(-24, 2, 0.5, 0.5);
    e_mover waittill(#"movedone");
    wait 0.5;
    e_mover movez(24, 2, 0.5, 0.5);
    e_mover waittill(#"movedone");
    wait 2.5;
  }
}

function private function_7b0d29df990c0d4() {
  level endon(#"game_ended");
  self.e_mover endon(#"deleted");
  e_mover = self.e_mover;
  var_c91dc11d4eb7d5db = e_mover.origin[2];

  while(true) {
    while(!function_9c151c17a44b65cf(e_mover, 1)) {
      wait 0.1;
    }

    while(function_9c151c17a44b65cf(e_mover, 0)) {
      var_8f9d7f48660f77ab = 2;
      e_mover movez(var_8f9d7f48660f77ab * -1, 0.1);
      e_mover waittill(#"movedone");
    }

    wait 1;

    if(function_9c151c17a44b65cf(e_mover, 0)) {
      continue;
    }

    var_c96e6b744625bd75 = var_c91dc11d4eb7d5db - e_mover.origin[2];

    if(var_c96e6b744625bd75 > 0) {
      var_8e794f28d369ae31 = var_c96e6b744625bd75 / 20;
      e_mover movez(var_c96e6b744625bd75, var_8e794f28d369ae31);
      e_mover waittill(#"movedone");
    }
  }
}

function private function_9c151c17a44b65cf(e_mover, var_f1e1b5c924b7d2cb) {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(player.origin[2] <= e_mover.origin[2]) {
      continue;
    }

    var_7bf3ea23b7b46485 = player.origin[0] - e_mover.origin[0];
    var_7bf3e923b7b46252 = player.origin[1] - e_mover.origin[1];

    if(var_7bf3ea23b7b46485 * var_7bf3ea23b7b46485 + var_7bf3e923b7b46252 * var_7bf3e923b7b46252 > 1024) {
      continue;
    }

    if(var_f1e1b5c924b7d2cb && length(player getvelocity()) > 50) {
      continue;
    }

    return true;
  }

  return false;
}

function private function_3d59e7b705eaf197(n_index) {
  switch (n_index) {
    case 0:
      return 45;
    case 1:
      return 15;
    case 2:
      return 30;
    case 3:
      return 30;
    default:
      return 45;
  }
}

function private function_d5a7106208ae90d9() {
  foreach(player in level.players) {
    if(player.var_757ccdd90a574cd8 && player.var_757ccdd90a574cd8.size > 0) {
      return true;
    }
  }

  return false;
}

function private function_549e3b3bf26e0b43() {
  if(function_d5a7106208ae90d9()) {
    return;
  }

  for(i = 0; i < 4; i++) {
    if(!level.var_3ac691e9a9b8025.var_f7d62f38873555bf[i]) {
      continue;
    }

    foreach(struct in level.var_3ac691e9a9b8025.var_976b290c85c78470[i]) {
      level thread function_2743e62d1ee2024(struct);
    }

    foreach(struct in level.var_3ac691e9a9b8025.Komainu) {
      level thread function_2743e62d1ee2024(struct);
    }

    level.var_3ac691e9a9b8025.var_f7d62f38873555bf[i] = 0;
  }
}

function private function_2743e62d1ee2024(struct) {
  if(!struct.sbl) {
    return;
  }

  if(!struct.e_mover) {
    struct.e_mover = utility::spawn_model("tag_origin", struct.origin, struct.angles);
    struct.sbl scriptablesetparententity(struct.e_mover, (0, 0, 0), (0, 0, 0));
  }

  struct.e_mover notify(#"deleted");
  var_ed210d837d9345e3 = struct.origin + (0, 0, -100);
  struct.e_mover moveTo(var_ed210d837d9345e3, 3, 0, 3);
  struct.e_mover waittill(#"movedone");

  if(struct.e_mover) {
    struct.e_mover delete();
    struct.e_mover = undefined;
  }

  if(struct.sbl) {
    struct.sbl freescriptable();
    struct.sbl = undefined;
  }
}

function private function_9fad22591b22801b(player) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");

  if(level.var_3ac691e9a9b8025.var_51ceb27be5ad76da || player.var_aa3f10d09e80b5e4) {
    return;
  }

  if(!level.var_3ac691e9a9b8025.var_a3016c925337f6fd) {
    function_ce4be9913b657948();
  }

  var_e73d24757f27e192 = function_b3cc7b0fe58eed15();
  var_e73d24757f27e192.sbl setscriptablepartstate("model", "base_nocoll");

  if(!isDefined(var_e73d24757f27e192)) {
    return;
  }

  var_207a8ff68eea786b = utility::getStruct(var_e73d24757f27e192.target, "targetname");
  var_e73d24757f27e192.var_6bca1ec7c00c2f9 = 1;
  level.var_3ac691e9a9b8025.var_e138ba9e35c679eb++;
  var_b12d4a38ef2ea388 = spawnscriptable(%"zm_sat_hornet_oth_trail", var_207a8ff68eea786b.origin, var_e73d24757f27e192.angles);
  var_b12d4a38ef2ea388 setscriptablepartstate("impact", "gold");
  var_b12d4a38ef2ea388 utility::delaycall(1, &freescriptable);
  spawnoptions = common_item::function_bc5ff2958b71a708(var_207a8ff68eea786b.origin, var_207a8ff68eea786b.angles);
  var_e73d24757f27e192.var_8699b6641c2d3c6a = common_item::function_57b88e025e5fb03e(%"hash_5ccd4ffef24f2106", undefined, spawnoptions);

  foreach(other_player in level.players) {
    if(other_player != player) {
      var_e73d24757f27e192.var_8699b6641c2d3c6a disablescriptableplayeruse(other_player);
    }
  }

  player.var_aa3f10d09e80b5e4 = 1;
  playsoundatpos(var_207a8ff68eea786b.origin, "evt_success_stinger");
  level utility::callsharedfunc(#"zombie_challenges", #"hash_15800b43a7bb4ab8", #"hash_f9f817db9f222614", [player]);
  level thread function_a3ab653580f7e44c(var_e73d24757f27e192, player);
}

function private function_ce4be9913b657948() {
  var_35550de2f98125e1 = arrayrandomize(level.var_3ac691e9a9b8025.var_c2c8c340a0966252);

  foreach(struct in var_35550de2f98125e1) {
    v_spawn_pos = struct.origin + (0, 0, -100);
    struct.sbl = spawnscriptable(%"zm_sat_hornet_komainu", v_spawn_pos, struct.angles);
    struct.e_mover = utility::spawn_model("tag_origin", v_spawn_pos, struct.angles);
    struct.sbl scriptablesetparententity(struct.e_mover, (0, 0, 0), (0, 0, 0));
    var_b8d35b1c24929acb = spawnscriptable("zm_sat_hornet_oth_trail", struct.origin, struct.angles);
    var_b8d35b1c24929acb setscriptablepartstate("visual", "dirt_big");
    var_b8d35b1c24929acb utility::delaycall(3, &freescriptable);
    struct.e_mover moveTo(struct.origin, 3, 0, 3);
    wait randomfloatrange(0.5, 1);
  }

  wait 3;
  level.var_3ac691e9a9b8025.var_a3016c925337f6fd = 1;
}

function private function_b3cc7b0fe58eed15() {
  var_ae60441fc5cd0709 = [];

  foreach(struct in level.var_3ac691e9a9b8025.var_c2c8c340a0966252) {
    if(!struct.var_6bca1ec7c00c2f9) {
      var_ae60441fc5cd0709[var_ae60441fc5cd0709.size] = struct;
    }
  }

  if(!var_ae60441fc5cd0709.size) {
    return;
  }

  return utility::array_random(var_ae60441fc5cd0709);
}

function private function_a3ab653580f7e44c(var_2a88fd5b5ccb78ba, player) {
  level endon(#"game_ended");

  while(isDefined(var_2a88fd5b5ccb78ba.var_8699b6641c2d3c6a)) {
    wait 0.5;
  }

  if(isalive(player)) {
    player thread function_b05bbc8d0f905e0f();
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_48fe39864a04eedd", #"hash_ceb71db41fce625c", 1);
  var_2a88fd5b5ccb78ba.var_8699b6641c2d3c6a = undefined;
  level.var_3ac691e9a9b8025.var_e138ba9e35c679eb--;

  if(level.var_3ac691e9a9b8025.var_e138ba9e35c679eb <= 0) {
    function_cc3db834083825d2();
  }
}

function private function_b05bbc8d0f905e0f() {
  self endon(#"death_or_disconnect");
  self forceweaponinspect();
  zm_vo::function_8c1a12974bd11f01("hornet_hesd2_world_at_parkour_success", #"bc_flavor_player_positive");
}

function private function_cc3db834083825d2() {
  level endon(#"game_ended");

  foreach(struct in level.var_3ac691e9a9b8025.var_c2c8c340a0966252) {
    if(isDefined(struct.e_mover)) {
      var_ed210d837d9345e3 = struct.origin + (0, 0, -100);
      struct.e_mover moveTo(var_ed210d837d9345e3, 3, 0, 3);
      var_b8d35b1c24929acb = spawnscriptable("zm_sat_hornet_oth_trail", struct.origin, struct.angles);
      var_b8d35b1c24929acb setscriptablepartstate("visual", "dirt_big");
      var_b8d35b1c24929acb utility::delaycall(3, &freescriptable);
    }
  }

  wait 3;

  foreach(struct in level.var_3ac691e9a9b8025.var_c2c8c340a0966252) {
    if(isDefined(struct.sbl)) {
      struct.sbl freescriptable();
      struct.sbl = undefined;
    }

    if(isDefined(struct.e_mover)) {
      struct.e_mover delete();
      struct.e_mover = undefined;
    }

    struct.var_6bca1ec7c00c2f9 = undefined;
  }

  level.var_3ac691e9a9b8025.var_a3016c925337f6fd = undefined;
  level.var_3ac691e9a9b8025.var_e138ba9e35c679eb = 0;
}

function private function_bbecf23170ccb534() {
  zm_quest::function_bc99f123a684344f(#"hash_48fe39864a04eedd");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24>", "<dev string:x37>", &function_d12df97140315719, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x40>", "<dev string:x58>", &function_9da175a4e2e00bba, 1);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_d12df97140315719() {
  level utility::flag_wait("<dev string:x63>");
  a_structs = utility::getStructArray("<dev string:x75>", "<dev string:x7c>");

  for(i = 0; i < 4; i++) {
    level thread function_d3f9ed2c46cafd18(i);
  }
}

function private function_9da175a4e2e00bba() {
  level thread function_9fad22591b22801b(level.players[0]);
}

# /