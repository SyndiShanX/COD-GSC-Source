/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28903b44edf078c7.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_aafbaa6bf95d91a9;

function function_b3d11f85f69caa0b() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("wander"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("sprint"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("super_sprint"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36(undefined));
}

function function_e874c8d5c91e020() {
  callback::add("on_move_speed_changed", &function_45e0b45eece3213a);
  self.turnanimsenabled = 1;
  self.var_6c4d911c54477656 = self.var_128d0f326e6e2418.var_6c4d911c54477656;
  self.var_c245801ce039379a = self.var_128d0f326e6e2418.var_c245801ce039379a;
  self._blackboard.var_224d529c5512a171 = 1;
}

function function_a8ce00e0448cb6f0(var_5fe30ad64580345, id, priority) {
  assert(utility::ent_flag("<dev string:x24>"), "<dev string:x35>");

  if(!isDefined(id)) {
    id = "default";
  }

  if(!isDefined(priority)) {
    priority = 0;
  }

  if(!isDefined(priority)) {
    priority = 0;
  }

  if(!isDefined(self.var_3e434da475d20265)) {
    self.var_3e434da475d20265 = [];
  }

  if(isDefined(var_5fe30ad64580345)) {
    target_speed = getanimspeedthreshold(self, var_5fe30ad64580345);

    if(!isDefined(target_speed)) {
      return;
    }
  }

  var_37a9e2042a208f3d = spawnStruct();
  var_37a9e2042a208f3d.id = id;
  var_37a9e2042a208f3d.var_5fe30ad64580345 = var_5fe30ad64580345;
  var_37a9e2042a208f3d.priority = priority;

  for(i = 0; i < self.var_3e434da475d20265.size; i++) {
    current = self.var_3e434da475d20265[i];

    if(isDefined(current) && current.id == id) {
      self.var_3e434da475d20265[i] = undefined;

      if(isint(i)) {
        function_cdc669dbc8ea2101(self.var_3e434da475d20265);
      }

      break;
    }
  }

  var_abe85f5f715a6eb5 = 0;

  if(isDefined(var_5fe30ad64580345)) {
    for(i = 0; i < self.var_3e434da475d20265.size; i++) {
      current = self.var_3e434da475d20265[i];

      if(!isDefined(current) || current.priority < priority) {
        continue;
      }

      if(current.priority == priority) {
        assertmsg("<dev string:x7a>" + current.id + "<dev string:xb0>" + id + "<dev string:xbf>");
        arrayinsert(self.var_3e434da475d20265, var_37a9e2042a208f3d, i + 1);
        var_abe85f5f715a6eb5 = 1;
      } else if(current.priority > priority) {
        arrayinsert(self.var_3e434da475d20265, var_37a9e2042a208f3d, i);
        var_abe85f5f715a6eb5 = 1;
      }

      break;
    }

    if(!var_abe85f5f715a6eb5) {
      var_abe85f5f715a6eb5 = 1;
      self.var_3e434da475d20265[self.var_3e434da475d20265.size] = var_37a9e2042a208f3d;
    }
  }

  if(isarray(self.var_3e434da475d20265) && isstruct(self.var_3e434da475d20265[self.var_3e434da475d20265.size - 1])) {
    var_2479fec584964cf0 = self.var_3e434da475d20265[self.var_3e434da475d20265.size - 1].var_5fe30ad64580345;

    if(!asm_bb::bb_movetyperequested(var_2479fec584964cf0)) {
      asm_bb::bb_requestmovetype(var_2479fec584964cf0);
      target_speed = getanimspeedthreshold(self, var_2479fec584964cf0);

      if(isDefined(target_speed)) {
        self aisetdesiredspeed(target_speed);
        self aisettargetspeed(target_speed);
        callback::callback("on_move_speed_changed");
      }
    }
  }
}

function private function_45e0b45eece3213a(params) {
  var_4dd9c210b998e030 = variant_asm::function_1e9b4a2fe400d128("move");

  record3dtext("<dev string:xf2>" + var_4dd9c210b998e030, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x107>", self);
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