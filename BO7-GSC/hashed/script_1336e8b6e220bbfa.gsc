/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1336e8b6e220bbfa.gsc
**********************************************/

#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\trace;

#namespace namespace_ed4c2a26601f5317;

function function_1a271bc94d1bf3be() {
  variant_asm::function_84cb8a08b7472273("melee", &function_a51510d63b8a632, &function_3301a5711e996c8);
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(undefined, undefined, 1));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(undefined, undefined, 0));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "wander", undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "walk", undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "run", undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "run_slow", undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "sprint", undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "super_sprint", undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, undefined, undefined));
}

function function_a887d53ac5484b73() {
  callback::add("on_is_melee_started", &function_7ab8a8f206751591);
  callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
  callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_7ab8a8f206751591(params) {
  self notify(#"hash_c46ca606448164e1");
  variant_asm::function_1e9b4a2fe400d128("melee");

  if(self.is_moving_melee) {
    thread function_418cf85fba30e515();
  }
}

function private function_418cf85fba30e515() {
  self notify(#"hash_b1124f58d7ce5fa0");
  self endon(#"hash_b1124f58d7ce5fa0");
  self endon(#"death");
  self waittill(#"hit_melee");
  var_29c7e12e5b50c906 = self._blackboard.var_4f59295d1d34e1a9;
  self._blackboard.var_4f59295d1d34e1a9 = -1;
  self waittill(#"bmeleeended");
  self._blackboard.var_4f59295d1d34e1a9 = var_29c7e12e5b50c906;
}

function private function_9a3d098ed2ca3931(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_e0d499c13803af86(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_774051f9d32fd993(is_moving_melee, var_a0ba2bd8aec21d38, var_af67a1b33b9face3) {
  struct = spawnStruct();
  struct.is_moving_melee = is_moving_melee;
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  struct.var_af67a1b33b9face3 = var_af67a1b33b9face3;
  return struct;
}

function private function_a51510d63b8a632(struct) {
  if(self.is_moving_melee) {
    alias = "move_walk";
  } else {
    alias = "melee_default";
  }

  if(!isDefined(self.var_3eaa5cd097e43179)) {
    return alias;
  }

  var_7cb783ab199e109e = self.var_3eaa5cd097e43179;

  if(struct.var_af67a1b33b9face3) {
    if(self.is_moving_melee) {
      return;
    }

    var_b0a681d77fccb76d = 0;

    if(isent(var_7cb783ab199e109e)) {
      var_b0a681d77fccb76d = var_7cb783ab199e109e.origin[2] - self.origin[2];
    } else if(isvector(var_7cb783ab199e109e)) {
      var_b0a681d77fccb76d = var_7cb783ab199e109e[2] - self.origin[2];
    }

    var_2e5f6194aada409d = 30;
    var_f75e5e2d4a5540d = undefined;

    if(isent(var_7cb783ab199e109e)) {
      if(isPlayer(var_7cb783ab199e109e)) {
        var_f75e5e2d4a5540d = var_7cb783ab199e109e getstance();
      } else if(isDefined(var_7cb783ab199e109e.currentpose)) {
        var_f75e5e2d4a5540d = var_7cb783ab199e109e.currentpose;
      }
    }

    if(var_b0a681d77fccb76d < var_2e5f6194aada409d && var_f75e5e2d4a5540d == "prone") {
      return "melee_low";
    }

    return;
  }

  if(isDefined(struct.var_af67a1b33b9face3) && !struct.var_af67a1b33b9face3) {
    if(self.is_moving_melee) {
      return;
    }

    if(isent(var_7cb783ab199e109e)) {
      var_2c27a21d12452a91 = (self.origin[0], self.origin[1], self.origin[2] + 65);
      enemy_origin = (var_7cb783ab199e109e.origin[0], var_7cb783ab199e109e.origin[1], var_7cb783ab199e109e.origin[2] + 32);

      if(!trace::_bullet_trace_passed(var_2c27a21d12452a91, enemy_origin, 0, self)) {
        return "melee_low";
      }
    }

    return;
  }

  if(isDefined(struct.is_moving_melee)) {
    if(self.is_moving_melee) {
      alias = "move";
    }

    if(istrue(self.is_moving_melee) != struct.is_moving_melee) {
      return;
    }
  }

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += "_" + struct.var_a0ba2bd8aec21d38;

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  return alias;
}

function private function_3301a5711e996c8(alias) {
  self function_695b8e1b655c2796("melee", alias);
}