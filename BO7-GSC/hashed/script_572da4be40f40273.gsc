/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_572da4be40f40273.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_497ff7fb3c0b15e4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\ai\aitypes\juggernaut\sat_juggernaut;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\mp\bots\bots;
#using scripts\mp\loot\common_item;

#namespace namespace_6677ae6d9a73bda;

function init() {
  if(level.var_c313573d79a3a610) {
    return;
  }

  var_862b682669f7b1dd = spawnStruct();
  level.var_c313573d79a3a610 = var_862b682669f7b1dd;
  var_6be487d5d348ad9 = namespace_9085ae059032a84f::function_9129cd8075c85c09(getscriptbundle(%"hash_118f126c18ff8ab"));
  var_862b682669f7b1dd.key_drop_chance = var_6be487d5d348ad9.var_35a58968766b0208;
  var_862b682669f7b1dd.var_166d9f4a161dad93 = 0;
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  level callback::add(#"player_item_pickup", &function_de45879b7dd577b0);
  level callback::add("scripted_item_can_autouse", &function_5a9ba9828fe134e6);
  level callback::add("scripted_item_can_use", &function_5a9ba9828fe134e6);
}

function function_5cb7ead85aa146c0() {
  if(!level.var_c313573d79a3a610) {
    return;
  }

  level.var_c313573d79a3a610 notify(#"hash_39f887c8a8d50fbd");

  if(level callback::exists(#"player_item_pickup", &function_de45879b7dd577b0)) {
    level callback::remove(#"player_item_pickup", &function_de45879b7dd577b0);
  }

  if(level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7)) {
    level callback::remove(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  }

  if(level callback::exists("scripted_item_can_autouse", &function_5a9ba9828fe134e6)) {
    level callback::remove("scripted_item_can_autouse", &function_5a9ba9828fe134e6);
  }

  if(level callback::exists("scripted_item_can_use", &function_5a9ba9828fe134e6)) {
    level callback::remove("scripted_item_can_use", &function_5a9ba9828fe134e6);
  }

  level.var_c313573d79a3a610 = undefined;
}

function function_20336f89f16f7bb8() {
  agent = self;
  struct = agent function_16460929d9fdf1db();
  struct.var_57d523bf654fcfde = 1;
}

function function_e8a6a9c183f04a40(var_c8e30947297021d1) {
  level.var_c313573d79a3a610.var_166d9f4a161dad93--;
  assert(level.var_c313573d79a3a610.var_166d9f4a161dad93 >= 0, "<dev string:x24>");
  level.var_c313573d79a3a610.var_166d9f4a161dad93 = maxint(level.var_c313573d79a3a610.var_166d9f4a161dad93, 0);

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] free a key" + ", dropped " + level.var_c313573d79a3a610.var_166d9f4a161dad93 + ", remain " + getdvarint(@ "hash_d5211ffe2b9a59f5", 8) - level.var_c313573d79a3a610.var_166d9f4a161dad93);
  }

  if(var_c8e30947297021d1) {
    struct = var_c8e30947297021d1 function_145fa8565a19143e();

    if(!struct.var_ace18465ee998afe) {
      return;
    }

    struct.var_ace18465ee998afe--;
    level callback::callback(#"hash_57e9466dae6341a5", {
      #player: var_c8e30947297021d1
    });
  }
}

function function_c55a70928f89278e(player) {
  struct = player function_145fa8565a19143e();
  return struct.var_ace18465ee998afe && struct.var_ace18465ee998afe > 0;
}

function private function_8c5e06ee1e60aeb7(params) {
  agent = params.victim;

  if(!function_5deb97728a816f55(agent)) {
    return;
  }

  player_attacker = undefined;
  attacker = params.eattacker;

  if(isPlayer(attacker)) {
    player_attacker = attacker;
  } else if(attacker.owner && isPlayer(attacker.owner)) {
    player_attacker = attacker.owner;
  }

  if(!player_attacker) {
    return;
  }

  if(!isenemyteam(agent.team, player_attacker.team)) {
    return;
  }

  if(player_attacker function_580806b7b5fa374a()) {
    return;
  }

  if(agent function_7969d9cb0ef0f179()) {
    return;
  }

  if(!function_e5ded61b865fbc29()) {
    return;
  }

  var_dcef9be67174ef20 = function_8c4e6c8a4fc33ac7();

  if(randomint(100) >= var_dcef9be67174ef20) {
    return;
  }

  function_61722270145056c3(agent.origin, agent.angles, player_attacker);
}

function private function_580806b7b5fa374a() {
  player = self;

  if(getdvarint(@ "hash_b20e0e03ec9ed47c", 0)) {
    return false;
  }

  struct = player function_145fa8565a19143e();
  OWNED = struct.var_ace18465ee998afe ?? 0;
  return OWNED >= 1;
}

function private function_7969d9cb0ef0f179() {
  agent = self;

  if(function_a98d414ae15b4684(agent) && agent.owner.var_6b368a0a50a424c5) {
    return 1;
  }

  struct = agent function_4782908eb8d4f300();

  if(!struct) {
    return 0;
  }

  return struct.var_57d523bf654fcfde;
}

function private function_5deb97728a816f55(agent) {
  if(getdvarint(@ "hash_d23bb86d699f3ef1", 0)) {
    return 1;
  }

  if(!isagent(agent)) {
    return 0;
  }

  if(!function_8aec64975cff8ba0(agent.difficulty, "difficulty_darkaether")) {
    return 0;
  }

  var_407685630f91fa62 = function_a98d414ae15b4684(agent);

  if(var_407685630f91fa62) {
    return 1;
  }

  var_a26bb10971ace017 = juggerbot::function_b074359d876fd1c2(agent);

  if(var_a26bb10971ace017) {
    return 1;
  }

  var_caf01b5522e52cf7 = sat_juggernaut::function_cba43c8c4d7a4805(agent);
  return var_caf01b5522e52cf7;
}

function private function_a98d414ae15b4684(agent) {
  return agent.subclass == #"dawg";
}

function private function_8aec64975cff8ba0(difficulty, target_difficulty) {
  var_ba6d60a1adedee87 = level.region_difficulty_manager.var_532918cb2247b170[difficulty];
  var_e73c4d4f944081b5 = level.region_difficulty_manager.var_532918cb2247b170[target_difficulty];

  if(!isDefined(var_ba6d60a1adedee87) || !isDefined(var_e73c4d4f944081b5)) {
    assertmsg("<dev string:x4f>" + difficulty + "<dev string:xaa>" + target_difficulty);
    return false;
  }

  return var_ba6d60a1adedee87 >= var_e73c4d4f944081b5;
}

function private function_e5ded61b865fbc29() {
  var_509fce65b07d0ff1 = getdvarint(@ "hash_d5211ffe2b9a59f5", 8);
  return level.var_c313573d79a3a610.var_166d9f4a161dad93 < var_509fce65b07d0ff1;
}

function private function_8c4e6c8a4fc33ac7() {
  level.var_c313573d79a3a610.key_drop_chance = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "key_drop_chance"), level.var_c313573d79a3a610.key_drop_chance);
  return level.var_c313573d79a3a610.key_drop_chance;
}

function private function_6141c41df6ce8f6d(origin, angles, owner) {
  spawn_options = common_item::function_65c7b093a7001815(origin, angles);
  var_b793f020296a95cd = common_item::function_61c2c0251e742ffd(%"hash_78d9fe9b532d13ff", 1, spawn_options);
  return var_b793f020296a95cd;
}

function private function_61722270145056c3(origin, angles, owner) {
  var_b793f020296a95cd = function_6141c41df6ce8f6d(origin, angles, owner);

  if(!var_b793f020296a95cd) {
    return;
  }

  var_b793f020296a95cd thread function_4a1ee20b56d8188a();

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] key dropped, owner " + owner.name + ", dropped " + level.var_c313573d79a3a610.var_166d9f4a161dad93 + ", remain " + getdvarint(@ "hash_d5211ffe2b9a59f5", 8) - level.var_c313573d79a3a610.var_166d9f4a161dad93);
  }

  return var_b793f020296a95cd;
}

function private function_4a1ee20b56d8188a() {
  self notify(#"hash_2018556b999c303a");
  self endon(#"hash_2018556b999c303a");
  self endon(#"hash_18759aaf4fc493ac");
  level.var_c313573d79a3a610 endon(#"hash_39f887c8a8d50fbd");
  level.var_c313573d79a3a610.var_166d9f4a161dad93++;
  self waittill(#"death");

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] one key deleted");
  }

  function_e8a6a9c183f04a40();
}

function private function_5a9ba9828fe134e6(params) {
  if(params.bundle.ref != #"sat_ob_lockedinkey") {
    return true;
  }

  player = params.player;

  if(!player) {
    return false;
  }

  if(player function_580806b7b5fa374a()) {
    if(level.showerrormessagefunc) {
      player[[level.showerrormessagefunc]](%"hash_250e3cf610c8f962");
    }

    return false;
  }

  return true;
}

function private function_de45879b7dd577b0(params, activity_instance) {
  if(params.itembundlename != % "hash_78d9fe9b532d13ff") {
    return;
  }

  if(!params.player) {
    return;
  }

  if(!params.item) {
    return;
  }

  player = params.player;
  function_b6bf37ebb3936a0d(player);
  params.item notify(#"hash_18759aaf4fc493ac", player);
  level callback::callback(#"hash_a728d363c7a6891c", {
    #player: player
  });
}

function private function_b6bf37ebb3936a0d(player) {
  var_59c3413ee196115b = player function_54c0b4d5aa9b581f();
  var_59c3413ee196115b.var_ace18465ee998afe++;
}

function private function_54c0b4d5aa9b581f() {
  if(!self.var_a58f505f9938b5a8) {
    struct = spawnStruct();
    struct.var_ace18465ee998afe = 0;
    self.var_a58f505f9938b5a8 = struct;
  }

  return self.var_a58f505f9938b5a8;
}

function private function_145fa8565a19143e() {
  return self.var_a58f505f9938b5a8;
}

function private function_16460929d9fdf1db() {
  if(!self.var_a58f505f9938b5a8) {
    struct = spawnStruct();
    struct.var_57d523bf654fcfde = 0;
    self.var_a58f505f9938b5a8 = struct;
  }

  return self.var_a58f505f9938b5a8;
}

function private function_4782908eb8d4f300() {
  return self.var_a58f505f9938b5a8;
}

function devgui_init(var_9093ec2959f43fc4) {
  devgui::function_9082edeb5db93280(var_9093ec2959f43fc4);
  devgui::function_cd4e263c1f3018ae("<dev string:xc0>", "<dev string:xd0>", &function_4e08879a7d9b75d3);
  devgui::function_cd4e263c1f3018ae("<dev string:xe5>", "<dev string:xfd>", &function_4e08879a7d9b75d3);
  devgui::function_cd4e263c1f3018ae("<dev string:x112>", "<dev string:x12d>", &function_4e08879a7d9b75d3);
  devgui::function_cd4e263c1f3018ae("<dev string:x142>", "<dev string:x151>", &function_6a95756c2cca96e4);
  devgui::function_cd4e263c1f3018ae("<dev string:x16a>", "<dev string:x178>", &function_6a95756c2cca96e4);
  devgui::function_77df7fe7dd273e10();
}

function private function_4e08879a7d9b75d3(params) {
  level endon(#"game_ended");
  var_30ec60e1d033886e = int(params[0]);
  me = level.players[0];
  var_1454f529f7d1ee4d = anglesToForward(me.angles);
  drop_pos = me.origin + var_1454f529f7d1ee4d * 100;
  owner = undefined;

  if(var_30ec60e1d033886e == 0) {
    owner = me;
  } else {
    var_ad886221177e49d9 = var_30ec60e1d033886e == 1;
    owner = function_bde2f0986e8f7a62(me, var_ad886221177e49d9);

    if(!owner) {
      var_e8193b8444ab8b51 = 0;

      while(!owner) {
        waitframe();
        owner = function_bde2f0986e8f7a62(me, var_ad886221177e49d9);

        if(!owner && !var_e8193b8444ab8b51) {
          var_e8193b8444ab8b51 = 1;

          if(var_ad886221177e49d9) {
            bots::spawn_bots(1, me.team);
            continue;
          }

          bots::spawn_bots(4, me.team);
        }
      }
    }
  }

  var_b793f020296a95cd = function_61722270145056c3(drop_pos, me.angles, owner);
  me childthread function_f529faba980bd1ec(var_b793f020296a95cd, "<dev string:x190>", (0, 1, 0));
}

function private function_bde2f0986e8f7a62(me, var_ad886221177e49d9) {
  var_538c0694c880e740 = me squad_utility::getsquadmembers();

  if(var_ad886221177e49d9) {
    foreach(player in var_538c0694c880e740) {
      if(player == me) {
        continue;
      }

      return player;
    }

    return;
  }

  foreach(player in level.players) {
    if(player == me || arraycontains(var_538c0694c880e740, player)) {
      continue;
    }

    return player;
  }
}

function private function_6a95756c2cca96e4(params) {
  me = level.players[0];
  subclass_list = undefined;

  if(params[0] == "<dev string:x194>") {
    subclass_list = ["<dev string:x19a>"];
  } else if(params[0] == "<dev string:x1ac>") {
    subclass_list = ["<dev string:x1b1>", "<dev string:x1bb>"];
  } else {
    me iprintlnbold("<dev string:x1c9>" + params[0]);
    return;
  }

  spawn_pos = me.origin + anglesToForward(me.angles) * 150;
  right = anglestoright(me.angles);

  foreach(subclass in subclass_list) {
    var_1b1e063b9b82d31a = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc(subclass);

    foreach(index, ai_type in var_1b1e063b9b82d31a) {
      spawn_pos += right * 80 * index;
      spawn_pos = getclosestpointonnavmesh(spawn_pos);
      ai = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(ai_type, spawn_pos, (0, 0, 0), "<dev string:x1e5>");
      ai.difficulty = "<dev string:x1f6>";
      ai thread function_25170d7511c1fa9c(ai_type, subclass);
    }
  }
}

function private function_25170d7511c1fa9c(ai_type, subclass) {
  self notify(#"hash_c2f0055938aa51c");
  self endon(#"hash_c2f0055938aa51c");
  self endon(#"death");

  while(true) {
    waitframe();

    if(!self) {
      break;
    }

    origin = self.origin;
    print3d(origin, ai_type + "<dev string:x20c>" + subclass + "<dev string:x20c>" + self.unittype, (1, 1, 1), 1, 0.3, 1, 1);
  }
}

function private function_f529faba980bd1ec(target, text, color, radius) {
  if(!isDefined(radius)) {
    radius = 20;
  }

  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  target endon(#"death");

  while(true) {
    waitframe();

    if(!self || !target) {
      break;
    }

    line(self.origin, target.origin, color);
    sphere(target.origin, radius, color);
    print3d(target.origin, text, color);
  }
}

function function_1840dacbac83750d(player) {
  function_b6bf37ebb3936a0d(player);
}

# /