/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\spawners\agent_spawner.gsc
****************************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace agent_spawner;

function function_caa536316cfe8531() {
  if(!isDefined(level.var_229410751e446085)) {
    level.var_229410751e446085 = [];
  }

  function_57e49460c05bb5f5();
}

function function_531211d6229eb8c8(var_3e6257afaa75758, spawn_func) {
  spawner = spawnStruct();
  spawner.name = var_3e6257afaa75758;
  spawner.spawn_func = spawn_func;
  level.var_229410751e446085[var_3e6257afaa75758] = spawner;

  function_3409a396a2a0749(var_3e6257afaa75758);
}

function function_da6c989ec2c8c5fa(var_3e6257afaa75758) {
  assert(isDefined(level.var_229410751e446085[var_3e6257afaa75758]), "<dev string:x24>" + var_3e6257afaa75758 + "<dev string:x37>");
  level.var_2390a0c6d83fe5ae = level.var_229410751e446085[var_3e6257afaa75758];
}

function spawn_agent(var_bc661ad67960c4e3, var_56b78e42f7e7024e) {
  assert(isDefined(level.var_2390a0c6d83fe5ae), "<dev string:x63>");
  var_bc661ad67960c4e3 = function_b3988325430ce242(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;
  sparams = spawnStruct();
  sparams.var_56b78e42f7e7024e = var_56b78e42f7e7024e;
  return [[level.var_2390a0c6d83fe5ae.spawn_func]](var_bc661ad67960c4e3, sparams);
}

function function_a55a10f85b2c3acf(var_bc661ad67960c4e3, var_548e49d894d691e, params) {
  assert(isDefined(var_bc661ad67960c4e3) && isDefined(var_548e49d894d691e));
  var_bc661ad67960c4e3 = function_b3988325430ce242(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;
  return [[level.var_229410751e446085[var_548e49d894d691e].spawn_func]](var_bc661ad67960c4e3, params);
}

function spawn_agent_for_players(var_bc661ad67960c4e3, player_array) {
  foreach(player in level.players) {
    if(arraycontains(player_array, player)) {
      player val::set("spawn_agent_for_players", "round_spawning_ignore_player", 0);
      continue;
    }

    player val::set("spawn_agent_for_players", "round_spawning_ignore_player", 1);
  }

  agent = spawn_agent(var_bc661ad67960c4e3);

  foreach(player in level.players) {
    player val::reset_all("spawn_agent_for_players");
  }

  return agent;
}

function function_ce10e453e7f7bb8e(spawn_loc, var_c56eee1a5e677d8b, var_6e0ecff0004c363e) {
  level endon(#"game_ended");
  self endon(#"death");

  if(spawn_loc.var_1c0e0c6ae48aa459 && !var_6e0ecff0004c363e) {
    self.var_1c0e0c6ae48aa459 = 1;
  }

  if(isDefined(spawn_loc.script_animation) || isDefined(self.var_ddfc63ebc87ad94a) && self.var_ddfc63ebc87ad94a != "") {
    spawn_anim_alias = spawn_loc.script_animation ?? self.var_ddfc63ebc87ad94a;

    if(utility::function_4c656524ecb504d6(spawn_anim_alias)) {
      if(isDefined(var_c56eee1a5e677d8b)) {
        animscripted_origin = var_c56eee1a5e677d8b;
      } else {
        animscripted_origin = spawn_loc.origin;
      }

      var_5f144a6e0cd23142 = spawn_loc.angles ?? (0, 0, 0);
      var_adf5e39c149b95a1 = 16;

      if(isDefined(spawn_loc.script_aianimset)) {
        self setoverridearchetype("animscript", spawn_loc.script_aianimset, 1);
      }

      if(abs(utility::function_80505911b6822d3(spawn_anim_alias)[2]) > var_adf5e39c149b95a1) {
        animscripted_origin = spawn_loc.origin;
      }

      thread function_101e26fb91863ebe();
      val::set_array("animate_spawning", ["disallow_knockdown", "disallow_stun"], 1);
      utility::animscriptedagent(spawn_anim_alias, "spawn_end", animscripted_origin, var_5f144a6e0cd23142, "spawn_animating");
      val::reset_all("animate_spawning");

      if(isDefined(spawn_loc.script_aianimset)) {
        self clearoverridearchetype("animscript");
      }
    }
  }
}

function private function_101e26fb91863ebe() {
  self endon(#"death");
  result = utility::waittill_any_return("disable_collision", "spawn_end");

  if(result == "disable_collision") {
    self function_7f8988ce63c1623d(0);
    utility::waittill_any("enable_collision", "spawn_end");
    self function_7f8988ce63c1623d(1);
  }
}

function private function_57e49460c05bb5f5() {
  setdevdvarifuninitialized(@ "hash_ac71f0eb083212d6", 0);
  setdevdvarifuninitialized(@ "hash_eb28e23f4b249363", 10);
  setdevdvarifuninitialized(@ "hash_afa1523bb47e7941", "<dev string:x9d>");
  setdevdvarifuninitialized(@ "hash_275d56f74d5b1594", 8);
  devgui::function_9082edeb5db93280("<dev string:xa9>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb5>", "<dev string:xc1>", &function_72afc00c8c6aa32c, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe1>", "<dev string:xf6>", &function_5e8a153c057099f8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x112>", "<dev string:x128>", &function_685159ae792927d7);
  devgui::function_77df7fe7dd273e10();
  level thread function_7e17ffed6f80d826();
}

function private function_72afc00c8c6aa32c() {
  while(true) {
    level debug::function_298a6c4895b8935d((400, 300, 0));
    var_7ecbac9048cb1363 = getdvarint(@ "hash_ac71f0eb083212d6") ? "<dev string:x14b>" : "<dev string:x15b>";
    level debug::function_ce323c1a383e915("<dev string:x15c>" + var_7ecbac9048cb1363, (1, 1, 0));
    var_78d6606d597fb76e = 0;

    foreach(spawner in level.var_229410751e446085) {
      var_78d6606d597fb76e = int(max(var_78d6606d597fb76e, spawner.name.size));
    }

    foreach(spawner in level.var_229410751e446085) {
      text = spawner.name;

      for(i = 0; i < var_78d6606d597fb76e - spawner.name.size; i++) {
        text += "<dev string:x167>";
      }

      text += "<dev string:x169>";
      text += level.var_2390a0c6d83fe5ae == spawner ? "<dev string:x16d>" : "<dev string:x175>";
      level debug::function_ce323c1a383e915(text, (1, 1, 0));
    }

    level debug::function_9de8db536c079b2d();
    waitframe();
  }
}

function private function_5e8a153c057099f8() {
  var_7357c9c95c86d783 = getdvarint(@ "hash_ac71f0eb083212d6") ? 0 : 1;
  setdevdvar(@ "hash_ac71f0eb083212d6", var_7357c9c95c86d783);
}

function private function_7e17ffed6f80d826() {
  while(true) {
    var_1ed5d16e11a2a9f5 = 0.1;

    if(getdvarint(@ "hash_ac71f0eb083212d6") && isDefined(level.var_2390a0c6d83fe5ae)) {
      var_b95eaef01ac133db = getdvarint(@ "hash_eb28e23f4b249363");

      if(getaiarray(zm_utility::function_bd2c15d9f0354e97()).size < var_b95eaef01ac133db) {
        subclass = getDvar(@ "hash_afa1523bb47e7941");
        spawn_agent(subclass);
      }

      var_1ed5d16e11a2a9f5 = getdvarfloat(@ "hash_275d56f74d5b1594");
    }

    wait var_1ed5d16e11a2a9f5;
  }
}

function private function_3409a396a2a0749(var_3e6257afaa75758) {
  devgui::function_cd4e263c1f3018ae("<dev string:xa9>" + var_3e6257afaa75758 + "<dev string:x17d>", "<dev string:x185>" + var_3e6257afaa75758, &function_12d4bbbecb040869, 0, 0);
}

function private function_12d4bbbecb040869(params) {
  var_3e6257afaa75758 = params[0];
  function_da6c989ec2c8c5fa(var_3e6257afaa75758);
}

function private function_685159ae792927d7(params) {
  spawn_agent_for_players("<dev string:x9d>", [level.players[0]]);
}

# /