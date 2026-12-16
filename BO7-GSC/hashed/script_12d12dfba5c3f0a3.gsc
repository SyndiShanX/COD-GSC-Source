/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12d12dfba5c3f0a3.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_407972ed40797fe5;
#using script_456cc4da5869140b;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using script_6137b1347e4f3445;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6d87e612fb874e64;
#using script_764cab28b23ab290;
#using script_87170f8cc7bd7f6;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;

#namespace ztron_bonus_room_fate;

function private autoexec __init__system__() {
  system::register(#"ztron_bonus_room_fate", undefined, undefined, &init);
}

function init() {
  thread function_b595ece55b309446();

  function_3eb74ef492f967ef();
}

function function_b595ece55b309446() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("fate");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room function_1ce8c160c5e81dff();
    }
  }
}

function function_1ce8c160c5e81dff() {
  self.roomtrigger = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("room_of_fate_shaft_trigger", #targetname);
  self.roomtrigger triggerdisable();
  self.var_ef6776695c535c6c = 1;
  self.var_f53dcf1cbea71eaa = utility::getStructArray(self.name + "_enemy_spawn", "targetname");
  self.var_a06cdf24074af04f = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(self.name + "_enemy_trigger", #targetname);
  self.var_7941404e425f32b9 = utility::getStruct(self.name + "_blocker_top", "targetname");
  self.var_dd025cedff375da7 = utility::getStructArray("bonus_" + self.name + "_pickup_fpcard", "targetname");
  self.var_bc36b196cffd34ad = namespace_52aba2f352ef9408::function_95ca81ff822c3de4(self.name + "_boss_trigger", #targetname);
  self.var_aa82eadeb4a43cfa = utility::getStructArray("bonus_" + self.name + "_player_bosspoint", "targetname");
  self.var_d16ba431d9e4a651 = namespace_52aba2f352ef9408::function_95ca81ff822c3de4(self.name + "_blocker_top_clip", #targetname);
  self.var_df9c8d1dc98a30d5 = utility::getStructArray("bonus_" + self.name + "_slayerMart", "targetname");
  self.var_2c482fe40c873005 = utility::getStructArray("bonus_" + self.name + "_coinChest", "targetname");
  self.var_663f1e39277bee54 = &function_f37eee65c6002c36;
}

function function_f37eee65c6002c36(room) {
  level.ztron.var_a700dfcc9277d4e9 = 1;
  level.ztron.var_bcfb9c8ab89ea6e6 = &namespace_a9612201fa22447e::function_e8ba2d9576176792;
  level.var_8972cc8b6869f399 = 1;
  level.ztron.var_d1004540ba0cd3ff = 0;
  level callback::add("on_zombie_ai_killed", &onAIKilled);
  namespace_a9612201fa22447e::function_8a888030d7860092(1);
  level thread function_39983643ac3bb113(room);
  room.roomtrigger triggerdisable();

  if(room.var_d16ba431d9e4a651) {
    room.var_d16ba431d9e4a651 solid();
  }

  foreach(var_76a777433f39fc94 in room.var_2c482fe40c873005) {
    level thread namespace_d157d48573335b99::function_fb961359a846b86a(var_76a777433f39fc94, 13, 4);
  }

  room thread function_c8a41f2af9198553();
  room thread function_f32b228161675787();
  room thread function_44de154ac010bf90();
  room thread function_d703ceea9769be94();
  room thread function_1d9c7c0c25c28421();
  namespace_50e888b3bf11cfc3::function_a33f5a3220dee73e(1);
}

function function_1d9c7c0c25c28421(timeout = 600) {
  self notify(#"hash_c0e019e31c38261c");
  self endon(#"hash_c0e019e31c38261c");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  namespace_a9612201fa22447e::function_f41315c660256627(timeout * 1000);
  msg = utility::waittill_any_timeout(timeout, "enter_room_of_fate");
  namespace_a9612201fa22447e::function_ce7fbecb1ea8d56f();

  if(msg == "enter_room_of_fate") {
    level waittill(#"hash_11154ceb670f032");
  }

  self notify(#"room_done");
}

function onAIKilled(params) {
  if(self.var_71c2b26838e90f44.name == "zursa") {
    level notify(#"hash_e937c19bfb7cb725");
    return;
  }

  if(self.var_71c2b26838e90f44.name == "mangler_hvt") {
    level.ztron.var_d1004540ba0cd3ff = 1;
    level thread function_2d101172f3c2510e(self, params);
  }
}

function private function_2d101172f3c2510e(ai, params) {
  self notify(#"hash_595c442962fc5299");
  self endon(#"hash_595c442962fc5299");
  level endon(#"ztron_game_is_over");
  killer = params.eattacker;

  if(isPlayer(killer)) {
    killer namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_1350bdc96d8737ca", 0, 0);
  }

  waitframe();
  var_80f3a52697a981a1 = ai getcorpseentity();

  if(var_80f3a52697a981a1) {
    var_80f3a52697a981a1 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_d13785f719a16f72", 0, 0);
  }
}

function function_d703ceea9769be94() {
  self notify(#"hash_bb14b2561fab9073");
  self endon(#"hash_bb14b2561fab9073");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"enter_room_of_fate");
  self endon(#"room_done");
  function_71edd835144a0ffb();
  level waittill(#"hash_e937c19bfb7cb725");
  wait 3;
  function_f71252ba964e318();
  self.roomtrigger triggerenable();
  function_ac73ae393553f2b();
}

function private function_39983643ac3bb113(room) {
  self notify(#"hash_ffa96a0f19cf885");
  self endon(#"hash_ffa96a0f19cf885");
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over", "bonus_room_exit_taken", "deactivate_bonus_room");
  level notify(#"hash_3da687f7d8abd648");
  level.ztron.var_bcfb9c8ab89ea6e6 = undefined;
  level.ztron.var_a700dfcc9277d4e9 = undefined;
  namespace_a9612201fa22447e::function_8a888030d7860092(-1);

  if(isDefined(room.roomtrigger)) {
    room.roomtrigger triggerdisable();
  }

  room function_be6b36b0156d61d8();
  level callback::remove("on_zombie_ai_killed", &onAIKilled);
  room function_dac02ddd2ab8a1b9();

  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_bdbf6cf2011e0b2d = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("lava_cave").id;
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 0;
  }

  namespace_50e888b3bf11cfc3::function_a33f5a3220dee73e(0);
}

function private function_c7f6c537e713045f(var_19448800ef65c43f, origin) {
  self notify(#"hash_95f6ef086ea2212d");
  self endon(#"hash_95f6ef086ea2212d");
  self endon(#"disconnect");
  player = self;
  var_4f958026b93b4d8f = player === var_19448800ef65c43f;

  if(!var_4f958026b93b4d8f) {
    if(!isalive(player) || player.ztron.respawning) {
      player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef();
    }

    player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(1);
    player namespace_52aba2f352ef9408::teleport_player(origin, player.angles);
    wait 0.1;
    player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(0);
  }

  player thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(0);
  player val::set("ztron_bonus_room_fate", "allow_movement", 0);
  var_f78b120c69fb840d = 44;
  player namespace_50e888b3bf11cfc3::setCameraDown(var_f78b120c69fb840d);
  velocity = player getvelocity();
  player setvelocity((0, 0, velocity[2]));
}

function private function_44de154ac010bf90() {
  self notify(#"hash_2487a23009c9df52");
  self endon(#"hash_2487a23009c9df52");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level notify(#"hash_dc93127fc8759975");
  var_19448800ef65c43f = self.roomtrigger function_dce8dfe3798b2bdd();
  self.roomtrigger triggerdisable();
  function_dac02ddd2ab8a1b9();
  self notify(#"enter_room_of_fate");
  level.ztron.var_db337c72253293a4 = 1;

  foreach(player in level.players) {
    player notify(#"hash_f3a9ebdebe8462ce");
    player notify(#"hash_5549530c2dd5f851");
  }

  waitframe();
  level.ztron.var_60510d818b24a822 = 1;
  level.ztron.var_a700dfcc9277d4e9 = undefined;

  foreach(player in level.players) {
    player namespace_50e888b3bf11cfc3::function_9d8dc9576769d96b(undefined, 1);
    player thread function_c7f6c537e713045f(var_19448800ef65c43f, self.roomtrigger.origin);
  }

  namespace_a9612201fa22447e::function_8a888030d7860092(-1);
  wait 4;

  foreach(player in level.players) {
    player val::reset_all("ztron_bonus_room_fate");
    player namespace_50e888b3bf11cfc3::setCameraDown(0);
  }

  level notify(#"hash_3da687f7d8abd648");
  level.ztron.var_60510d818b24a822 = undefined;
  level thread namespace_8ab6993a2b4bab2::function_8ffdd53d6b1c8d7a();
  level waittill(#"hash_11154ceb670f032");
  self.var_a7b2c2fcaaf65d9b = 1;
  self.var_15fa3a91a0532c84 = 1;
  self.var_dae1e10123957bb5 = 1;
  level.ztron.var_451384c8c5191473 = 0;
  level.var_8972cc8b6869f399 = 0;
}

function private function_c8a41f2af9198553() {
  self notify(#"hash_e98a4128f73c59ea");
  self endon(#"hash_e98a4128f73c59ea");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"enter_room_of_fate");
  thread function_d3db7f14e1c3488d();
  thread function_fc77ee2a6b4ef9cc();
  thread function_ee1cadaa36d2fcfa();

  foreach(var_d7c0643926904bfe in self.var_f53dcf1cbea71eaa) {
    thread namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(var_d7c0643926904bfe);
  }
}

function private function_f32b228161675787() {
  self notify(#"hash_3257e8579800990f");
  self endon(#"hash_3257e8579800990f");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"enter_room_of_fate");
  slots = arrayrandomize(self.var_dd025cedff375da7);
  slots = utility::array_slice(slots, 0, level.players.size);
  namespace_bf36a39c10a995db::function_6607be6e510e8f54(slots);

  if(!level.ztron.var_95d8c7a469393957) {
    foreach(var_eeec243ecd6e48a4 in self.var_df9c8d1dc98a30d5) {
      level thread namespace_ddd5a5669abed3a6::function_148cea3ddc1d8653(var_eeec243ecd6e48a4, (0, 0, 0), 0, 0, 600);
    }
  }
}

function private function_d3db7f14e1c3488d() {
  level callback::add("on_zombie_ai_spawned", &function_376056eb96b08d23);
  level waittill(#"deactivate_bonus_room");
  level callback::remove("on_zombie_ai_spawned", &function_376056eb96b08d23);
}

function private function_376056eb96b08d23(params) {
  if(!self.ztron.boss && self.var_361a087ab08adc1c != "sprint") {
    thread function_38dcc47e0ef5d7c7();
  }

  if(self.var_71c2b26838e90f44.name == "mangler_hvt") {
    thread function_89ad0244db5b4f73();
  }

  if(self.var_71c2b26838e90f44.name == "zursa") {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("slayer_boss_coming_zursa", "zursa");
    namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Slayer_Boss_Zursa"]);
  }
}

function private function_89ad0244db5b4f73() {
  self notify(#"hash_d089c74b15bac615");
  self endon(#"hash_d089c74b15bac615");
  self endon(#"death");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_952f7c7452e617bb");

  for(var_13c479e116ba3f4c = 3; var_13c479e116ba3f4c > 0; var_13c479e116ba3f4c--) {
    wait 5;
    namespace_2dd658552b1714b4::function_927bb94feca983e8(#"hash_888b85325555591b");
  }
}

function private function_38dcc47e0ef5d7c7() {
  callback::add("on_zombie_ai_damaged", &function_63f693dae488b6c1);

  while(true) {
    self waittill(#"speed_change");

    if(self.var_361a087ab08adc1c == "sprint") {
      break;
    }
  }

  callback::remove("on_zombie_ai_damaged", &function_63f693dae488b6c1);
}

function private function_63f693dae488b6c1(sparams) {
  victim = self;
  attacker = namespace_52aba2f352ef9408::function_da4039e4c338f818(sparams.eattacker);

  if(victim.var_361a087ab08adc1c != "sprint") {
    if(!isDefined(victim.favoriteenemy) && isDefined(attacker)) {
      victim getenemyinfo(attacker);
    }

    victim.var_361a087ab08adc1c = "sprint";
    victim zombie_utils::function_a8ce00e0448cb6f0(victim.var_361a087ab08adc1c, "ztron", 4);
    victim notify(#"speed_change");
  }
}

function private function_ee1cadaa36d2fcfa() {
  if(isDefined(self.var_bc36b196cffd34ad)) {
    self.var_bc36b196cffd34ad thread function_8929bba4efa13cea(self, &function_33be51047e97d07);
  }
}

function private function_33be51047e97d07(room, targetplayer) {
  self notify(#"hash_e69fcb06d6622e1b");
  self endon(#"hash_e69fcb06d6622e1b");
  level endon(#"bonus_room_expired");

  foreach(player in level.players) {
    if(player == targetplayer) {
      continue;
    }

    if(!isalive(player) || player.ztron.respawning) {
      player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef();
    }

    var_ed654236e66f99c4 = room.var_aa82eadeb4a43cfa;

    if(var_ed654236e66f99c4 && var_ed654236e66f99c4.size > 0) {
      var_b27b3c1324e4be5d = var_ed654236e66f99c4[player.sessionuimemberindex % var_ed654236e66f99c4.size];
      player namespace_52aba2f352ef9408::teleport_player(var_b27b3c1324e4be5d.origin, player.angles);
    }
  }
}

function private function_fc77ee2a6b4ef9cc() {
  foreach(var_a03f3ef026355506 in self.var_a06cdf24074af04f) {
    var_a03f3ef026355506 thread function_8929bba4efa13cea(self);
  }
}

function private function_8929bba4efa13cea(room, triggercallback) {
  self notify(#"hash_6ee7cc39d2ddd90c");
  self endon(#"hash_6ee7cc39d2ddd90c");
  level endon(#"bonus_room_expired");
  targetplayer = undefined;

  while(true) {
    self waittill(#"trigger", ent);

    if(isent(ent) && self function_b0b72d20769d0233()) {
      if(isPlayer(ent)) {
        targetplayer = ent;
        break;
      }

      if(ent vehicle::is_vehicle()) {
        targetplayer = ent.owner;
        break;
      }
    }
  }

  var_c67f6afcf562717 = utility::getStructArray(self.target, "targetname");

  foreach(var_d7c0643926904bfe in var_c67f6afcf562717) {
    room thread function_93876584a0960be4(var_d7c0643926904bfe, targetplayer);
  }

  if(isDefined(triggercallback)) {
    self thread[[triggercallback]](room, targetplayer);
  }
}

function private function_93876584a0960be4(var_d7c0643926904bfe, targetplayer) {
  var_d7c0643926904bfe.targetplayer = targetplayer;
  namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(var_d7c0643926904bfe);
  var_d7c0643926904bfe.targetplayer = undefined;
}

function private function_dce8dfe3798b2bdd() {
  while(true) {
    self waittill(#"trigger", ent);

    if(isent(ent) && self function_b0b72d20769d0233()) {
      if(isPlayer(ent)) {
        return ent;
      }

      if(ent vehicle::is_vehicle()) {
        return ent.owner;
      }
    }
  }
}

function private function_dac02ddd2ab8a1b9() {
  if(isDefined(self.var_700be64cf9b1d665)) {
    objidpoolmanager::returnobjectiveid(self.var_700be64cf9b1d665);
    self.var_700be64cf9b1d665 = undefined;
  }
}

function private function_ac73ae393553f2b() {
  objectiveindex = objidpoolmanager::requestobjectiveid();

  if(objectiveindex != -1) {
    var_37871f69fcddf182 = (0, 0, 200);
    objidpoolmanager::objective_add_objective(objectiveindex, "current", self.roomtrigger.origin + var_37871f69fcddf182, "ui_hud_ztron_icon_round_exit");
    objidpoolmanager::update_objective_setbackground(objectiveindex, 1);
    objidpoolmanager::objective_set_play_intro(objectiveindex, 1);
    objidpoolmanager::objective_set_play_outro(objectiveindex, 0);
    objidpoolmanager::objective_playermask_showtoall(objectiveindex);
    objidpoolmanager::objective_showdistance(objectiveindex, 0);
  }

  self.var_700be64cf9b1d665 = objectiveindex;
}

function private function_71edd835144a0ffb() {
  if(!isDefined(self.var_7941404e425f32b9.scriptable)) {
    self.var_7941404e425f32b9.scriptable = spawnscriptable("ztron_room_of_fate_blocker", self.var_7941404e425f32b9.origin, self.var_7941404e425f32b9.angles);
  }

  self.var_7941404e425f32b9.scriptable setscriptablepartstate("ztron_room_of_fate_blocker", "show");
}

function private function_f71252ba964e318() {
  if(isDefined(self.var_7941404e425f32b9.scriptable)) {
    self.var_7941404e425f32b9.scriptable setscriptablepartstate("ztron_room_of_fate_blocker", "fade_out");
  }

  if(self.var_d16ba431d9e4a651) {
    self.var_d16ba431d9e4a651 notsolid();
  }
}

function private function_be6b36b0156d61d8() {
  if(isDefined(self.var_7941404e425f32b9.scriptable)) {
    self.var_7941404e425f32b9.scriptable freescriptable();
    self.var_7941404e425f32b9.scriptable = undefined;
  }
}

function function_3eb74ef492f967ef() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x32>", "<dev string:x4e>", &function_63e812123973763e);
  devgui::function_77df7fe7dd273e10();
}

function function_63e812123973763e() {
  if(!isDefined(level.ztron.var_8a9067aa4cd65369)) {
    return;
  }

  room = level.ztron.var_8a9067aa4cd65369;

  if(room.type != "<dev string:x70>") {
    return;
  }

  if(!isDefined(room.roomtrigger)) {
    return;
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      player namespace_52aba2f352ef9408::teleport_player(room.roomtrigger.origin + (80, 80, 160), player.angles);
    }
  }

  level notify(#"hash_e937c19bfb7cb725");
}

# /