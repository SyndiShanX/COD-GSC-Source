/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27343267776bd9ef.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_407972ed40797fe5;
#using script_5151aa1c43d055dc;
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

#namespace namespace_586743fe9d26feaa;

function private autoexec __init__system__() {
  system::register(#"hash_e7dd59a4ab7e2d03", undefined, undefined, &init);
}

function init() {
  thread function_bf63554424ec5622();
}

function function_bf63554424ec5622() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("eggxit");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room.var_663f1e39277bee54 = &function_1880d00408ac56f1;
      room.var_d822af3942fcbc3d = &function_8856bcbd9ae9745c;
      room.var_d4ea8a279b48a561 = 1;
      room.var_764d766a8d3b3178 = namespace_52aba2f352ef9408::function_2d9de5c7b97db39("bonus_" + room.name + "_camera_trigger", #script_noteworthy);
      room.var_8b2ea07740a33b50 = utility::getStructArray("bonus_" + room.name + "_pickup_motor", "targetname");
      room.var_4d8216aa6e1516dd = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("bonus_" + room.name + "_boss_fight_trigger", #script_noteworthy);
      room.var_f53dcf1cbea71eaa = utility::getStructArray(room.name + "_enemy_spawn", "targetname");
      room.var_a06cdf24074af04f = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(room.name + "_enemy_trigger", #targetname);
      room.var_38c04827ab3b922b = utility::getStruct(room.name + "_enemy_spawn_boss", "targetname");
      room.var_7941404e425f32b9 = utility::getStruct(room.name + "_blocker_boss", "targetname");
      room.var_6b4cf11b7ebac7d4 = getEnt(room.name + "_blocker_boss_brushmodel", "targetname");

      if(isDefined(room.var_6b4cf11b7ebac7d4)) {
        room.var_6b4cf11b7ebac7d4.var_396d47be1a039b55 = room.var_6b4cf11b7ebac7d4.origin;
      }

      room.var_2c482fe40c873005 = utility::getStructArray("bonus_" + room.name + "_coinChest", "targetname");
      room.var_df9c8d1dc98a30d5 = utility::getStructArray("bonus_" + room.name + "_slayerMart", "targetname");
      room.var_e1b2540e2c81f811 = 1;
    }
  }

  level thread function_ac7ee3673d6e340d();
}

function function_1880d00408ac56f1(room) {
  setDvar(@ "hash_60e53c1534cc563c", 1);
  level.ztron.var_e65fc3d0de638a87 = 1;
  level.ztron.var_eada0e62460405c1 = 1;
  level.var_8972cc8b6869f399 = 1;
  level thread function_864929147336c9fd(room);
  level thread function_c7c9142af23ede45(room);
  level thread function_f4c3dd8c0480fc68(room);
  namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  function_8be1b6b63593c4bf(room);
  room thread function_c8a41f2af9198553();
  level waittill(#"hash_9d2492f7742c7564");

  foreach(var_76a777433f39fc94 in room.var_2c482fe40c873005) {
    level thread namespace_d157d48573335b99::function_fb961359a846b86a(var_76a777433f39fc94, 17, 5);
  }

  if(!level.ztron.var_95d8c7a469393957) {
    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1);
    }
  }
}

function private function_864929147336c9fd(room) {
  level endon(#"hash_7dd47c99b7707b1c", #"ztron_game_is_over");
  level waittill(#"hash_a41416bce603e07");
  slots = utility::array_slice(room.var_8b2ea07740a33b50, 0, level.players.size);
  namespace_bf36a39c10a995db::function_6607be6e510e8f54(slots);
  utility::registersharedfunc(#"motorcycle", #"used", &function_5037c7d84425d125);

  foreach(player in level.players) {
    player thread function_676698873df4ebe2(room);
  }
}

function private function_5037c7d84425d125(params) {
  owner = params.player;
  owner namespace_52aba2f352ef9408::teleport_player(params.origin, params.angles);
}

function private function_676698873df4ebe2(room) {
  level endon(#"bonus_room_expired", #"ztron_game_is_over");
  self waittill(#"vehicle_enter", vehicle);
  val::set("eggxit", "vehicle_exit", 0);
  val::set("eggxit", "vehicle_seat_switch", 0);
  level thread function_728b2e3ca14f3a44(room);
}

function private function_728b2e3ca14f3a44(room) {
  self notify(#"hash_a8c2a0998b4d06ed");
  self endon(#"hash_a8c2a0998b4d06ed");

  if(room.var_fc0026593c8af53) {
    return;
  }

  room.var_fc0026593c8af53 = 1;
  players = [];

  foreach(player in level.players) {
    if(isDefined(player.ztron.vehicle)) {
      continue;
    }

    if(isDefined(room.var_4b936b352886bbc4) && arraycontains(room.var_4b936b352886bbc4, player)) {
      continue;
    }

    players[players.size] = player;
  }

  if(players.size > 0) {
    index = 0;

    foreach(var_9f644690cf01a703 in room.var_8b2ea07740a33b50) {
      if(isDefined(var_9f644690cf01a703.item)) {
        if(index < players.size) {
          player = players[index];

          if(player.ztron.var_752bd0f0c94ae04a) {
            player namespace_5dacfe5e65973b06::function_e914a81b9f8ce0c8(var_9f644690cf01a703.origin);
          } else {
            player thread namespace_52aba2f352ef9408::teleport_player(var_9f644690cf01a703.origin, var_9f644690cf01a703.angles ?? (0, 0, 0));
          }

          index++;
        }
      }
    }
  }
}

function private function_c640dfb04d8f315d(room) {
  self notify(#"hash_291ab08df57717ca");
  self endon(#"hash_291ab08df57717ca");
  level endon(#"bonus_room_expired", #"ztron_game_is_over");
  self endon(#"disconnect");

  if(!isDefined(room.var_4b936b352886bbc4)) {
    room.var_4b936b352886bbc4 = [];
  }

  while(room.var_4d8216aa6e1516dd) {
    vehicle = self.ztron.vehicle;
    var_8736557eb750d6f5 = self istouching(room.var_4d8216aa6e1516dd);
    var_8736557eb750d6f5 |= vehicle && vehicle istouching(room.var_4d8216aa6e1516dd);

    if(var_8736557eb750d6f5) {
      if(isDefined(vehicle)) {
        self notify(#"hash_f3a9ebdebe8462ce");
      }

      room.var_4b936b352886bbc4[room.var_4b936b352886bbc4.size] = self;
      room notify(#"hash_d52a8feea656435c");

      if(self.ztron.var_a4c2f70bbc713f98) {
        self notify(#"hash_300f8a6522f247bf", {
          #var_d38865d683cb596a: 1
        });
        waittillframeend();
      }

      namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(0);
      namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(3);
      val::set("topdowncamera", "allow_jump", 0);
      val::set("topdowncamera", "crouch", 0);
      val::set("topdowncamera", "sprint", 0);
      self allowwalljump(0);
      break;
    }

    wait 0.1;
  }
}

function private function_c7c9142af23ede45(room) {
  level endon(#"bonus_room_expired", #"ztron_game_is_over");

  if(!isDefined(room.var_7941404e425f32b9.scriptable)) {
    room.var_7941404e425f32b9.scriptable = spawnscriptable("ztron_room_of_fate_blocker", room.var_7941404e425f32b9.origin, room.var_7941404e425f32b9.angles);
  }

  room.var_7941404e425f32b9.scriptable setscriptablepartstate("ztron_room_of_fate_blocker", "show");

  if(isDefined(room.var_6b4cf11b7ebac7d4) && isDefined(room.var_6b4cf11b7ebac7d4.var_396d47be1a039b55)) {
    room.var_6b4cf11b7ebac7d4.origin = room.var_6b4cf11b7ebac7d4.var_396d47be1a039b55;
  }

  foreach(player in level.players) {
    player thread function_c640dfb04d8f315d(room);
  }

  room waittill(#"hash_d52a8feea656435c");
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("slayer_boss_coming_zursa", "zursa");
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Slayer_Boss_Zursa"]);
  wait 5;
  spot = room.var_38c04827ab3b922b;
  var_55c5e0aac479c166 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("zursa");
  Zursa = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_55c5e0aac479c166, 1, spot.origin, 0, undefined, undefined, undefined, undefined, undefined, undefined, 1, 1);

  if(isDefined(Zursa)) {
    Zursa.var_63c94fe1b2260b34 = 1;
    Zursa callback::add(#"on_ai_killed", &function_cecfedb105f65de5);
  }
}

function private function_cecfedb105f65de5(params) {
  room = level.ztron.var_8a9067aa4cd65369;

  if(isDefined(room.var_7941404e425f32b9.scriptable)) {
    room.var_7941404e425f32b9.scriptable setscriptablepartstate("ztron_room_of_fate_blocker", "fade_out");
  }

  if(isDefined(room.var_6b4cf11b7ebac7d4) && isDefined(room.var_6b4cf11b7ebac7d4.var_396d47be1a039b55)) {
    room.var_6b4cf11b7ebac7d4.origin = room.var_6b4cf11b7ebac7d4.var_396d47be1a039b55 + (0, 0, -5000);
  }

  if(!level.ztron.var_95d8c7a469393957) {
    foreach(var_eeec243ecd6e48a4 in room.var_df9c8d1dc98a30d5) {
      level thread namespace_ddd5a5669abed3a6::function_148cea3ddc1d8653(var_eeec243ecd6e48a4, (0, 0, 0), 0, 0, room.timeout);
    }
  }
}

function private function_c8a41f2af9198553() {
  self notify(#"hash_5046da723e0d58a6");
  self endon(#"hash_5046da723e0d58a6");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  thread function_d3db7f14e1c3488d();
  thread function_fc77ee2a6b4ef9cc();

  foreach(var_d7c0643926904bfe in self.var_f53dcf1cbea71eaa) {
    thread namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(var_d7c0643926904bfe);
  }
}

function private function_fc77ee2a6b4ef9cc() {
  foreach(var_a03f3ef026355506 in self.var_a06cdf24074af04f) {
    var_a03f3ef026355506 thread function_8929bba4efa13cea(self);
  }
}

function private function_d3db7f14e1c3488d() {
  level callback::add("on_zombie_ai_spawned", &function_376056eb96b08d23);
  level waittill(#"hash_593a6814c28d14e7");
  level callback::remove("on_zombie_ai_spawned", &function_376056eb96b08d23);
}

function private function_376056eb96b08d23(params) {
  if(!self.ztron.boss && self.var_361a087ab08adc1c != "sprint") {
    thread function_38dcc47e0ef5d7c7();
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

function private function_8929bba4efa13cea(room) {
  self notify(#"hash_e72ffb213772ce9");
  self endon(#"hash_e72ffb213772ce9");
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
    room thread function_8ff21dbddb53a574(var_d7c0643926904bfe, targetplayer);
  }
}

function private function_8ff21dbddb53a574(var_d7c0643926904bfe, targetplayer) {
  var_d7c0643926904bfe.targetplayer = targetplayer;
  namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(var_d7c0643926904bfe);
  var_d7c0643926904bfe.targetplayer = undefined;
}

function function_8856bcbd9ae9745c(room, var_4659d2db90ce8d11 = 0) {
  if(level utility::flag_exist("ztron_game_is_over")) {
    return;
  }

  foreach(player in level.players) {
    if(player.ztron.var_a4c2f70bbc713f98) {
      player notify(#"hash_300f8a6522f247bf");
    }

    if(var_4659d2db90ce8d11) {
      player notify(#"hash_f3a9ebdebe8462ce");
      player namespace_50e888b3bf11cfc3::function_74296609ac79a40d(0);
      player namespace_50e888b3bf11cfc3::function_493424525b419e28(75);
      player namespace_50e888b3bf11cfc3::function_a13b43697fdb6f43(0);
      player allowwalljump(1);
      player val::reset_all("eggxit");
    } else {
      player namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(0);
      player function_a9fcba03ce590d94();
    }

    player namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(var_4659d2db90ce8d11 ? 0 : 3);

    if(!var_4659d2db90ce8d11 || !level.ztron.var_74a3707334cfe144) {
      player val::set("topdowncamera", "allow_jump", !var_4659d2db90ce8d11);
      player val::set("topdowncamera", "crouch", !var_4659d2db90ce8d11);
      player val::set("topdowncamera", "sprint", 0);
    }

    player.ztron.var_8a46e28ad02229a8 = 0;

    if(var_4659d2db90ce8d11) {
      player setjumpheightscale(1);
      continue;
    }

    player setjumpheightscale(4);
  }

  level namespace_50e888b3bf11cfc3::function_672265518094104d(!var_4659d2db90ce8d11);
}

function private function_f4c3dd8c0480fc68(room) {
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over");
  level.ztron.var_e65fc3d0de638a87 = undefined;
  level.ztron.var_eada0e62460405c1 = undefined;
  level.var_8972cc8b6869f399 = 0;
  namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  utility::registersharedfunc(#"motorcycle", #"used", undefined);
  room.var_4b936b352886bbc4 = undefined;
  room.var_fc0026593c8af53 = undefined;
  function_8856bcbd9ae9745c(room, 1);

  foreach(var_e6024bd9159f40db in room.var_764d766a8d3b3178) {
    var_e6024bd9159f40db notify(#"deactivate");
  }

  if(isDefined(room.var_7941404e425f32b9.scriptable)) {
    room.var_7941404e425f32b9.scriptable freescriptable();
    room.var_7941404e425f32b9.scriptable = undefined;
  }

  level notify(#"hash_3da687f7d8abd648");

  if(!level.ztron.var_95d8c7a469393957) {
    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(0);
    }
  }

  level thread function_50e37dde6d95970(room);
}

function private function_50e37dde6d95970(room) {
  self notify(#"hash_14fef15c336aaada");
  self endon(#"hash_14fef15c336aaada");
  level endon(#"ztron_game_is_over");
  level waittill(#"hash_5849d7983ad90165");
  wait 0.1;
  setDvar(@ "hash_60e53c1534cc563c", 0);
}

function private function_8be1b6b63593c4bf(room) {
  foreach(var_e6024bd9159f40db in room.var_764d766a8d3b3178) {
    var_e6024bd9159f40db thread function_83b8eed6829f4dba();
  }
}

function function_83b8eed6829f4dba() {
  self endon(#"deactivate");
  self triggerenable();
  thread function_dddc96442c90ad3c();
  params = strtok(self.script_parameters, ";");

  while(true) {
    self waittill(#"trigger", ent);

    if(ent vehicle::is_vehicle()) {
      ent = ent.owner;
    }

    if(!isPlayer(ent)) {
      continue;
    }

    if(params[0] == "top_down") {
      if(ent.ztron.var_a4c2f70bbc713f98) {
        ent notify(#"hash_300f8a6522f247bf", {
          #var_d38865d683cb596a: 1
        });
        waittillframeend();
      }

      ent namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(0);
      ent val::set("topdowncamera", "allow_jump", 0);
      ent val::set("topdowncamera", "crouch", 0);
      ent val::set("topdowncamera", "sprint", 0);
      ent allowwalljump(0);
      ent.ztron.var_8a46e28ad02229a8 = 0;
      continue;
    }

    if(params[0] == "fps") {
      if(!ent.ztron.var_a4c2f70bbc713f98) {
        ent setplayerangles(self.angles);
        ent namespace_50e888b3bf11cfc3::function_4cb0fb44c3e8f6ed(-1, 1, 1);
        ent val::set("topdowncamera", "allow_jump", 1);
        ent val::set("topdowncamera", "crouch", 1);
        ent val::set("topdowncamera", "sprint", 1);
        ent allowwalljump(0);
      }

      continue;
    }

    if(params[0] == "tps") {
      if(ent.ztron.var_a4c2f70bbc713f98) {
        ent notify(#"hash_300f8a6522f247bf", {
          #var_d38865d683cb596a: 1
        });
        waittillframeend();
      }

      yaw = params[1] ? int(params[1]) : 0;
      pitch = params[2] ? int(params[2]) : 0;
      zoffset = params[3] ? int(params[3]) : 0;
      var_fa734e3406728705 = params[4] == "true";
      ent namespace_50e888b3bf11cfc3::function_74296609ac79a40d(yaw);
      ent namespace_50e888b3bf11cfc3::function_493424525b419e28(pitch);
      ent namespace_50e888b3bf11cfc3::function_a13b43697fdb6f43(zoffset);
      ent val::set("topdowncamera", "allow_jump", 1);
      ent val::set("topdowncamera", "crouch", 1);
      ent val::set("topdowncamera", "sprint", 0);
      ent allowwalljump(1);
      ent.ztron.var_8a46e28ad02229a8 = 0;

      if(var_fa734e3406728705) {
        ent thread function_10d704bb257d5ed2(self);
      }
    }
  }
}

function private function_10d704bb257d5ed2(trigger) {
  self notify(#"hash_3a5d00749d67020");
  self endon(#"hash_3a5d00749d67020");

  while(true) {
    if(!self istouching(trigger) || !trigger function_b0b72d20769d0233()) {
      function_a9fcba03ce590d94();
      break;
    }

    waitframe();
  }
}

function private function_dddc96442c90ad3c() {
  self waittill(#"deactivate");
  self triggerdisable();
}

function private function_a9fcba03ce590d94() {
  namespace_50e888b3bf11cfc3::function_74296609ac79a40d(0);
  namespace_50e888b3bf11cfc3::function_493424525b419e28(15);
  namespace_50e888b3bf11cfc3::function_a13b43697fdb6f43(72);
  val::set("topdowncamera", "allow_jump", 1);
  val::set("topdowncamera", "crouch", 1);
  val::set("topdowncamera", "sprint", 0);
  self allowwalljump(1);
}

function function_991cbe8249052eb() {
  room = level.ztron.var_8a9067aa4cd65369;

  if(room.var_8b2ea07740a33b50) {
    spot = room.var_8b2ea07740a33b50[0];

    foreach(player in level.players) {
      player thread namespace_52aba2f352ef9408::teleport_player(spot.origin + (100, 100, 0), spot.angles);
    }
  }
}

function function_506985a5d8edf91a() {
  room = level.ztron.var_8a9067aa4cd65369;

  if(room.var_b67846cbb36ed549) {
    foreach(player in level.players) {
      idx = player.sessionuimemberindex;
      var_84d5476b183e9ffd = room.var_b67846cbb36ed549[idx];
      player thread namespace_52aba2f352ef9408::teleport_player(var_84d5476b183e9ffd.origin, var_84d5476b183e9ffd.angles);
    }
  }
}

function function_ac7ee3673d6e340d() {
  categoryname = namespace_296243f309bcb5e7::function_26fbf99313eff547("<dev string:x24>");
  devgui::function_9082edeb5db93280("<dev string:x2b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:x4f>", "<dev string:x6a>", &function_991cbe8249052eb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:x8a>", "<dev string:xa4>", &function_506985a5d8edf91a);
  devgui::function_77df7fe7dd273e10();
}

# /