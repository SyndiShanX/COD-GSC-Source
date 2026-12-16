/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_36f4df0af71365fa.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using script_489951dd86bc3532;
#using script_4f9ce8d249a99f4a;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_8b88d3ab6f21188c;

function private autoexec __init__system__() {
  system::register(#"hash_bcbd329cf07799fb", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"elemental_terrain", #"create", &function_e77e60658a87d640);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"elemental_terrain", #"hash_8cebbcca8d2f6a77", &function_8ae25ab0f7577225);
}

function function_8ae25ab0f7577225() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("elemental_terrain");

  foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
    function_e77e60658a87d640(var_4d080f710fb8349e);
  }
}

function function_e77e60658a87d640(var_878cd7e5469c4a88, var_d8cb42de70d3ce43) {
  if(!isDefined(var_878cd7e5469c4a88.target)) {
    assertmsg("<dev string:x24>" + var_878cd7e5469c4a88.targetname + "<dev string:x4f>");
    return;
  }

  if(isDefined(var_878cd7e5469c4a88.script_parameters)) {
    toks = strtok(var_878cd7e5469c4a88.script_parameters, ";");

    if(toks.size > 0) {
      var_878cd7e5469c4a88.var_faac39ebed04c25f = toks[0];

      if(toks.size > 1) {
        var_878cd7e5469c4a88.damage = float(toks[1]);
      }

      if(toks.size > 2) {
        var_878cd7e5469c4a88.duration = float(toks[2]);
      }

      if(toks.size > 3) {
        var_878cd7e5469c4a88.tick = float(toks[3]);
      }

      if(toks.size > 4) {
        var_878cd7e5469c4a88.var_1b500357fd27cba9 = int(toks[4]);
      }

      if(toks.size > 5) {
        var_878cd7e5469c4a88.var_faf94f76637b18d4 = float(toks[5]);
      }

      if(toks.size > 6) {
        var_878cd7e5469c4a88.speedscale = float(toks[6]);
      }
    }
  }

  if(!isDefined(var_878cd7e5469c4a88.var_faac39ebed04c25f)) {
    var_878cd7e5469c4a88.var_faac39ebed04c25f = "fire";
  }

  if(!var_878cd7e5469c4a88.var_427cf7fb16283179) {
    var_878cd7e5469c4a88 thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(0);
  }

  triggers = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_878cd7e5469c4a88.target, #targetname);
  utility::array_thread(triggers, &function_c88117bcb1846393, var_878cd7e5469c4a88);
}

function function_c88117bcb1846393(var_878cd7e5469c4a88) {
  if(self.code_classname != "trigger_multiple") {
    return;
  }

  switch (var_878cd7e5469c4a88.var_faac39ebed04c25f) {
    case #"hash_7651db02434beff0":
      trigger::makeenterexittrigger(self, &function_f74945ba3ee5122c, &function_72c58d7fefb7ce0a, undefined, "exit_water_terrain", &function_ed1ddb1f2d9298b8, var_878cd7e5469c4a88);
      break;
    case #"hash_ceb098150f024a39":
    default:
      trigger::makeenterexittrigger(self, &function_d2791f0abc869711, undefined, undefined, "exit_fire_terrain", &function_5369ca5d580fef13, var_878cd7e5469c4a88);
      break;
  }

  var_878cd7e5469c4a88 thread function_1cb6942ff6aaa24e(self);

  var_878cd7e5469c4a88 waittill(#"destroy_hazard");
  self notify(#"hash_73537c07898a047a");
}

function private function_8336acf6af486e30(trigger, payload) {
  self notify(#"hash_650c83a68efd66c0");
  self endon(#"hash_650c83a68efd66c0");
  self endon(#"disconnect");
  trigger waittill(#"hash_73537c07898a047a");
  function_72c58d7fefb7ce0a(self, trigger, payload);
}

function function_f74945ba3ee5122c(player, trigger, payload) {
  player thread function_8336acf6af486e30(trigger, payload);
  speedscale = payload.speedscale ?? getdvarfloat(@ "hash_3ea7f48d4aa3cc71", 0.7);
  player namespace_8fc6e0acc4895634::function_4512b7715789e4cf("elemental_terrain", speedscale);
}

function function_72c58d7fefb7ce0a(player, trigger, payload) {
  player namespace_8fc6e0acc4895634::function_986fc44dada307f4("elemental_terrain");
}

function function_ed1ddb1f2d9298b8(var_11bf9622e9646279, trigger, payload) {
  return !isPlayer(var_11bf9622e9646279);
}

function function_d2791f0abc869711(enteringentity, trigger, payload) {
  if(enteringentity.ztron.boss) {
    return;
  }

  enteringentity thread function_71c7af7385b3c740(trigger, payload);
}

function function_5369ca5d580fef13(var_11bf9622e9646279, trigger, payload) {
  if(!isPlayer(var_11bf9622e9646279) && !isai(var_11bf9622e9646279)) {
    return true;
  }

  if(isai(var_11bf9622e9646279) && (var_11bf9622e9646279.ztron.boss || payload.var_1b500357fd27cba9)) {
    return true;
  }

  return false;
}

function function_71c7af7385b3c740(trigger, var_878cd7e5469c4a88) {
  self notify(#"hash_b53297125c653abf");
  self endon(#"hash_b53297125c653abf");
  level endon(#"ztron_game_is_over");
  self endon(#"death", #"exit_fire_terrain");
  var_878cd7e5469c4a88 endon(#"destroy_hazard");

  if(!isalive(self)) {
    return;
  }

  damage = var_878cd7e5469c4a88.damage ?? 15;

  if(isai(self)) {
    damage = damage / 150 * self.maxhealth;

    if(var_878cd7e5469c4a88.var_faf94f76637b18d4) {
      damage = var_878cd7e5469c4a88.var_faf94f76637b18d4;
    }
  }

  tick = var_878cd7e5469c4a88.tick ?? 0.5;
  attacker = trigger;

  while(true) {
    waitframe();

    if(isPlayer(self) && player::isinlaststand(self)) {
      continue;
    }

    if(!isalive(self)) {
      continue;
    }

    if(vehicle::is_vehicle() || self.var_3729e99427f12e73) {
      continue;
    }

    namespace_b477ed59276103f8::burn();
    self dodamage(damage, self.origin, trigger, trigger, "MOD_ELEMENTAL_FIRE");
    wait tick;
  }
}

function private function_1cb6942ff6aaa24e(trigger) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    drawtrigger(trigger, (1, 0, 0), 0, 0, 0, (1, 0, 0));
    waitframe();
  }
}

# /