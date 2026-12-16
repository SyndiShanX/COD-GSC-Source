/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_lighting_visionset.gsc
***********************************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_636b34758a0fb434;
#using scripts\common\callbacks;
#using scripts\common\lighting_pbg;
#using scripts\common\scene;
#using scripts\common\utility;

#namespace zm_lighting_visionset;

function function_b86ffd467ca46a0f() {
  level thread lighting_pbg::function_35c8df2e67331569();
  level callback::add("on_round_ai_spawn_started", &on_round_ai_spawn_started);
  level callback::add("on_round_end", &function_c3a31a64f0cca675);
  level callback::add("on_exfil_start", &on_exfil_start);
  level callback::add("special_round_start", &function_6a557739a5670f03);
  level callback::add(#"player_spawned", &on_player_spawned);
  level callback::add(#"player_connect", &on_player_connect);
  scene::function_85b13b837056bc8b(&function_a581f21cc70f417a);
  scene::function_53de0775d8452750(&function_34910d77f4a9196f);
}

function private function_a581f21cc70f417a() {
  if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    function_c3a31a64f0cca675();
  }
}

function private function_34910d77f4a9196f() {
  if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    function_6a557739a5670f03({
      #var_3dc3592654238f63: 1
    });
  }
}

function private function_43c584d0ce9052b3() {
  if(!isDefined(level.var_f4b0f4a7bf91aa9f)) {
    level.var_f4b0f4a7bf91aa9f = spawnStruct();
  }

  return level.var_f4b0f4a7bf91aa9f;
}

function private on_player_connect(params) {
  if(level utility::flag("begin_round_logic") && level.gametypebundle.var_dc9908e56ab8c95d && zm_utility::get_round_number() > 1) {
    if(!zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
      return;
    }

    while(level.var_5d46e902ab3adc1d) {
      waitframe();
    }

    root = function_43c584d0ce9052b3();

    foreach(info in root.var_2f782dd2cca16291) {
      if(info.var_7e4e710386ab5934) {
        level thread function_3461a78fffb28167(info, 1, 1, self);
        return;
      }
    }
  }
}

function private on_player_spawned(params) {
  waitframe();
  root = function_43c584d0ce9052b3();

  if(!isDefined(root.var_2f782dd2cca16291)) {
    level thread function_e7fe3351bdf5ade0();
    info = function_8195192d7766ffc4(1);

    if(isDefined(info.visionname)) {
      root.var_33d2f2def1daabf5 = info.visionname;
      thread function_759cd6cb8465d4ed();
      return;
    }
  }

  thread function_759cd6cb8465d4ed();
}

function private on_round_ai_spawn_started(params) {
  if(params.var_3dc3592654238f63) {
    return;
  }

  root = function_43c584d0ce9052b3();
  assert(isDefined(root.var_2f782dd2cca16291), "<dev string:x24>");
  info = function_8195192d7766ffc4(params.roundnumber);
  assert(isDefined(info), "<dev string:x40>" + params.roundnumber);
  level thread function_3461a78fffb28167(info);

  if(isDefined(info.visionname)) {
    function_8a1c176ef3292439(info.visionname);
  }
}

function private on_exfil_start(params) {
  if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    function_c3a31a64f0cca675();
  }
}

function private function_6a557739a5670f03(params) {
  if(utility::flag("exfil_start")) {
    return;
  }

  if(!params.var_3dc3592654238f63) {
    return;
  }

  wait 2;

  if(utility::flag("disable_special_round_visionset")) {
    return;
  }

  function_f053ebab73d5907e();
}

function function_f053ebab73d5907e() {
  root = function_43c584d0ce9052b3();
  level.var_4159545922f4388a = 1;

  foreach(info in root.var_2f782dd2cca16291) {
    if(info.var_7e4e710386ab5934) {
      level thread function_3461a78fffb28167(info);

      if(isDefined(info.visionname)) {
        root.var_5bb967adcf18b892 = root.var_33d2f2def1daabf5;
        function_8a1c176ef3292439(info.visionname);
      }

      return;
    }
  }
}

function function_48532c8b58f4b0b3() {
  root = function_43c584d0ce9052b3();

  if(isDefined(root.var_5bb967adcf18b892)) {
    function_8a1c176ef3292439(root.var_5bb967adcf18b892);
    root.var_5bb967adcf18b892 = undefined;
  }

  if(isDefined(root.var_149b77ef600ee9e) && root.var_149b77ef600ee9e != 1) {
    lighting_pbg::function_eaa082ab7b0c93a8(1, 2);
    root.var_149b77ef600ee9e = undefined;
    waitframe();
  }

  if(level.var_4159545922f4388a == 1) {
    level.var_4159545922f4388a = undefined;
    round_number = zm_utility::get_round_number();
    next_round = round_number + 1;
    info = function_8195192d7766ffc4(next_round);
    assert(isDefined(info), "<dev string:x40>" + next_round);
    level thread function_3461a78fffb28167(info);

    if(isDefined(info.visionname)) {
      function_8a1c176ef3292439(info.visionname);
    }
  }
}

function function_c3a31a64f0cca675(params) {
  function_48532c8b58f4b0b3();
}

function private function_e7fe3351bdf5ade0() {
  root = function_43c584d0ce9052b3();

  if(isDefined(root.var_2f782dd2cca16291)) {
    return;
  }

  var_8593f17418a81b6e = "zmroundspawning:zm_t10_base_round_spawning";

  if(isDefined(level.var_fc24bbdd34d2b120)) {
    var_8593f17418a81b6e = level.var_fc24bbdd34d2b120;
  }

  var_fb5173a28bd7132d = getscriptbundle(var_8593f17418a81b6e);

  if(isDefined(var_fb5173a28bd7132d.var_bd442424cc6d5543)) {
    root.var_2f782dd2cca16291 = [];

    foreach(v in var_fb5173a28bd7132d.var_bd442424cc6d5543) {
      var_dd6042387b7a9f3e = spawnStruct();
      var_dd6042387b7a9f3e.var_7e4e710386ab5934 = v.var_7e4e710386ab5934;
      var_dd6042387b7a9f3e.startroundnumber = v.startroundnumber;
      var_dd6042387b7a9f3e.endroundnumber = v.endroundnumber;
      var_dd6042387b7a9f3e.var_23c1489d66967130 = v.var_23c1489d66967130;
      var_dd6042387b7a9f3e.var_756ca0d63c9bc9df = v.var_756ca0d63c9bc9df;
      var_dd6042387b7a9f3e.visionname = v.visionname;
      root.var_2f782dd2cca16291[root.var_2f782dd2cca16291.size] = var_dd6042387b7a9f3e;
    }
  }
}

function private function_8195192d7766ffc4(var_8d885b4aed0bef01) {
  root = function_43c584d0ce9052b3();

  foreach(info in root.var_2f782dd2cca16291) {
    if(!isDefined(info.startroundnumber) && !isDefined(info.endroundnumber)) {
      continue;
    }

    var_86b8ef60e49b653c = 1;

    if(var_8d885b4aed0bef01 < info.startroundnumber) {
      var_86b8ef60e49b653c = 0;
    }

    var_9a7e2cd0e1a27f05 = 1;

    if(var_8d885b4aed0bef01 > info.endroundnumber) {
      var_9a7e2cd0e1a27f05 = 0;
    }

    if(var_86b8ef60e49b653c && var_9a7e2cd0e1a27f05) {
      return info;
    }
  }
}

function private function_3461a78fffb28167(lighting_info, var_bc527b4c577a7ca5, var_9fb5b7c24eca382e, player) {
  level notify(#"hash_cbb6b769347facee");
  level endon(#"game_ended");
  level endon(#"hash_cbb6b769347facee");
  var_77cb41b9b87d1802 = var_bc527b4c577a7ca5 ? 0 : 2;
  var_7267fda165d5b9ed = var_9fb5b7c24eca382e ? 0 : 2;
  var_31241723707a4b38 = var_77cb41b9b87d1802 + var_7267fda165d5b9ed;
  var_f510312f33d00b77 = lighting_info.var_756ca0d63c9bc9df ?? 1;
  function_ad915db840c90fb3(1023, var_f510312f33d00b77, var_31241723707a4b38, undefined, player);
}

function function_1fb92966f89cb47e(e_player, str_vision) {
  e_player.var_88b00b064d77306 = str_vision;
  e_player thread function_759cd6cb8465d4ed();
}

function private function_8a1c176ef3292439(var_11dece3359042a3b) {
  root = function_43c584d0ce9052b3();

  if(isDefined(var_11dece3359042a3b)) {
    root.var_33d2f2def1daabf5 = var_11dece3359042a3b;
  }

  foreach(p in level.players) {
    if(!isPlayer(p) || isbot(p)) {
      continue;
    }

    p thread function_759cd6cb8465d4ed();
  }
}

function private function_759cd6cb8465d4ed() {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  root = function_43c584d0ce9052b3();

  if(!isDefined(root.var_33d2f2def1daabf5)) {
    return;
  }

  self endon(#"death");
  level endon(#"game_ended");
  var_b6ac89558b4397e2 = root.var_33d2f2def1daabf5;

  if(isDefined(self.var_88b00b064d77306)) {
    var_b6ac89558b4397e2 = self.var_88b00b064d77306;
  }

  if(self.var_8467e9d8eada45f0 == var_b6ac89558b4397e2) {
    return;
  }

  if(isDefined(self.activevisionsetlist)) {
    foreach(visionname, visionsetcount in self.activevisionsetlist) {
      if(visionname == self.var_8467e9d8eada45f0 && visionsetcount > 0) {
        vision_utility::function_6cb9d8e0202ee81(visionname);
        waitframe();
      }
    }
  }

  self.var_8467e9d8eada45f0 = var_b6ac89558b4397e2;
  vision_utility::function_89d3efe42060754c(var_b6ac89558b4397e2, level.framedurationseconds);
}