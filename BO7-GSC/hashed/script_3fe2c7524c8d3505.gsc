/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3fe2c7524c8d3505.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_6d185782b9282850;

function function_b3d11f85f69caa0b() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("wander"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run_slow"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("sprint"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("super_sprint"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36(undefined));
}

function function_cdd2fa3f31a30359() {
  callback::add("on_move_speed_changed", &function_826d4d7d3ddd05a3);
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  thread namespace_a50d654301397324::wander_listener();
}

function private function_826d4d7d3ddd05a3(params) {
  var_4dd9c210b998e030 = variant_asm::function_1e9b4a2fe400d128("move");

  record3dtext("<dev string:x24>" + var_4dd9c210b998e030, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x39>", self);
}

function private function_39ca1a41b0038b36(var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_83979130715e100f(struct) {
  alias = "";

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += struct.var_a0ba2bd8aec21d38;

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  return alias;
}

function private function_bf404fd24aab4c49(alias) {
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}

function private function_edee40b7360afb8a(end_note) {
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(end_note)) {
    self endon(end_note);
  }

  if(self.var_43d79e31059e0e5b) {
    return;
  }

  self function_fa32376aaa88a7a2(self.origin, 500);
  last_pos = self.origin;

  while(true) {
    if(self.var_43d79e31059e0e5b) {
      return;
    }

    if(!isDefined(self.enemy)) {
      if(distancesquared(last_pos, self.origin) >= 90000) {
        self function_fa32376aaa88a7a2(self.origin, 500);
        last_pos = self.origin;
      }
    }

    wait 5;
  }
}