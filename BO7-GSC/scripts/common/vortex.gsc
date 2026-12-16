/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\vortex.gsc
**************************************/

#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace vortex;

function autoexec init() {
  utility::registersharedfunc(#"vortex", #"hash_c86b17cbd1c2afd8", &function_f4f0cdba66ca90c1);
  utility::registersharedfunc(#"vortex", #"hash_fd3f2ff8b376e106", &function_ac7cff526e5defc2);
  utility::registersharedfunc(#"vortex", #"hash_36a1e7016033f741", &function_2688a4aecf0e6679);
  utility::registersharedfunc(#"vortex", #"setstate", &function_34fd2b2cf9be7c91);
  utility::registersharedfunc(#"vortex", #"hash_e3ecc684ac42c547", &function_e21a69b0888bd12a);
}

function function_f4f0cdba66ca90c1(vortex_mode, priority) {
  if(!isDefined(level.vortex_priority)) {
    level.vortex_priority = [];
  }

  level.vortex_priority[vortex_mode] = int(priority);
}

function is_pulled() {
  return istrue(self._blackboard.vortexispulled);
}

function function_6d8f2def177b48df(vortex_id) {
  assert(vortex_id, "<dev string:x24>");

  if(!is_pulled()) {
    return false;
  }

  assert(isarray(self.vortex_state) && self.vortex_state.size > 0);

  if(vortex_id && self.vortex_state[0].id != vortex_id) {
    return false;
  }

  return true;
}

function function_9fe39de8aadab2b9(vortex_mode, source) {
  if(self.magic_bullet_shield || self.damageshield) {
    return false;
  }

  if(self.vortex_state.size > 0) {
    active_vortex = self.vortex_state[0];

    if(active_vortex.mode == vortex_mode && active_vortex.source === source) {
      return istrue(self._blackboard.var_431d45d5a00efc3d);
    }
  }

  return false;
}

function private function_dd991fdbf42f4402(vortex_state, is_new) {
  if(!is_pulled()) {
    val::set("vortex_pull", "ignore_ai_collision");
    val::set("vortex_pull", "script_pushable_by_ai", 0);
    val::set("vortex_pull", "disallow_knockdown");
    val::set("vortex_pull", "disallow_stun");
  }

  self._blackboard.vortexpullorigin = vortex_state.pull_origin;
  self._blackboard.var_d337e1535bd773b5 = vortex_state.death_range;
  self._blackboard.vortexmode = vortex_state.mode;
  self._blackboard.vortexispulled = 1;

  if(is_new) {
    self notify(#"hash_e691753f5e81b8e8");
    callback::callback("on_vortex_pull_changed", vortex_state.callback_payload);
    return;
  }

  callback::callback("on_vortex_pull_updated", vortex_state.callback_payload);
}

function private function_95c9f29aeb98f0b5(has_transition) {
  val::reset_all("vortex_pull");
  var_70e10d625dcf7d56 = is_pulled();
  self._blackboard.vortexispulled = 0;

  if(var_70e10d625dcf7d56 && has_transition && isDefined(archetypegetaliases(self.animsetname, "vortex_pull_outro"))) {
    self function_786bb6aa1b76c7ee("vortex_transition", 1);
  } else {
    self._blackboard.vortexmode = undefined;
  }

  if(var_70e10d625dcf7d56) {
    callback::callback("on_vortex_pull_ended");
  }
}

function function_7e9f78caee66e33d(vortex_mode) {
  vortex_count = 0;

  if(isDefined(self.vortex_state)) {
    foreach(vortex_state in self.vortex_state) {
      if(vortex_state.mode == vortex_mode) {
        vortex_count++;
      }
    }
  }

  return vortex_count;
}

function function_ac7cff526e5defc2(source, var_7cc342b530759982) {
  var_b95e03e999fd6555 = int(var_7cc342b530759982) - 0.5;
  function_8949a29d1a51fef7("vortex_blocker", source, var_b95e03e999fd6555, 1);
}

function function_2688a4aecf0e6679(source) {
  function_e21a69b0888bd12a("vortex_blocker", source, 0);
}

function function_34fd2b2cf9be7c91(vortex_mode, source, vortex_origin, var_2d82c51ab11843d1, callback_payload, id) {
  assert(vortex_mode != "<dev string:x64>");
  vortex_priority = level.vortex_priority[vortex_mode] ?? 0;
  return function_8949a29d1a51fef7(vortex_mode, source, vortex_priority, 0, vortex_origin, var_2d82c51ab11843d1, callback_payload, id);
}

function private function_8949a29d1a51fef7(vortex_mode, source, vortex_priority, var_1925b0c295fee33b, vortex_origin, var_2d82c51ab11843d1, callback_payload, id) {
  if(!isDefined(self.vortex_state)) {
    self.vortex_state = [];
  }

  assert(!isent(source), "<dev string:x73>");

  if(!isDefined(var_1925b0c295fee33b)) {
    var_1925b0c295fee33b = 0;
  }

  if(!isDefined(var_2d82c51ab11843d1)) {
    var_2d82c51ab11843d1 = 0;
  }

  new_vortex = 1;

  for(vortex_index = 0; vortex_index < self.vortex_state.size; vortex_index++) {
    vortex_state = self.vortex_state[vortex_index];

    if(vortex_state.mode == vortex_mode && vortex_state.source === source) {
      assert(vortex_state.priority == vortex_priority);
      assert(vortex_state.var_1925b0c295fee33b == var_1925b0c295fee33b);

      if(!vortex_state.var_1925b0c295fee33b) {
        vortex_state.pull_origin = vortex_origin;
        vortex_state.death_range = var_2d82c51ab11843d1;
        vortex_state.callback_payload = callback_payload;
      }

      new_vortex = 0;
      break;
    }

    if(vortex_priority > vortex_state.priority) {
      for(i = self.vortex_state.size; i > vortex_index; i--) {
        self.vortex_state[i] = self.vortex_state[i - 1];
      }

      break;
    }
  }

  if(new_vortex) {
    vortex_state = {
      #id: id, #var_1925b0c295fee33b: var_1925b0c295fee33b, #priority: vortex_priority, #source: source, #mode: vortex_mode
    };

    if(!vortex_state.var_1925b0c295fee33b) {
      vortex_state.pull_origin = vortex_origin;
      vortex_state.death_range = var_2d82c51ab11843d1;
      vortex_state.callback_payload = callback_payload;
    }

    self.vortex_state[vortex_index] = vortex_state;
  }

  if(vortex_index == 0) {
    if(vortex_state.var_1925b0c295fee33b) {
      function_95c9f29aeb98f0b5(0);
    } else {
      function_dd991fdbf42f4402(vortex_state, new_vortex);
    }
  }

  return new_vortex;
}

function function_e21a69b0888bd12a(vortex_mode, source, has_transition) {
  if(isDefined(self.vortex_state)) {
    for(vortex_index = 0; vortex_index < self.vortex_state.size; vortex_index++) {
      vortex_state = self.vortex_state[vortex_index];

      if(vortex_state.mode == vortex_mode && vortex_state.source === source) {
        for(i = vortex_index; i < self.vortex_state.size - 1; i++) {
          self.vortex_state[i] = self.vortex_state[i + 1];
        }

        self.vortex_state[self.vortex_state.size - 1] = undefined;

        if(vortex_index == 0) {
          if(self.vortex_state.size > 0) {
            active_vortex = self.vortex_state[0];

            if(active_vortex.var_1925b0c295fee33b) {
              function_95c9f29aeb98f0b5(has_transition);
            } else {
              function_dd991fdbf42f4402(active_vortex, 1);
            }
          } else {
            function_95c9f29aeb98f0b5(has_transition);
            self.vortex_state = undefined;
          }
        }

        return true;
      }
    }
  }

  return false;
}

function function_a86aacc424c1cece() {
  function_95c9f29aeb98f0b5();
  self.vortex_state = undefined;
}

function function_cd569249e4f9ac94() {
  thread function_8b14d8cadaddddb8();
}

function private is_traversing() {
  return ai::function_4dfef669cb588e3f(self);
}

function private function_8b14d8cadaddddb8() {
  self notify(#"hash_fb74475c715bc28e");
  self endon(#"hash_fb74475c715bc28e");
  self endon(#"death");

  while(is_pulled()) {
    var_f48bff2d6f4da8d1 = is_traversing() && self._blackboard.onTheWall;
    var_a20501ec681f3d6f = istrue(self.var_507d3f5433b78f74);

    if(var_f48bff2d6f4da8d1 || var_a20501ec681f3d6f) {
      pull_origin = self._blackboard.vortexpullorigin + 5 * (0, 0, 1);
      pull_trace = physics_raycast(self.origin, pull_origin, trace::create_world_contents(), [self], 0, "physicsquery_closest");

      if(!isDefined(pull_trace[0]["hittype"])) {
        forward_vec = vectorNormalize(pull_origin - self.origin);
        right_vec = vectorcross(forward_vec, (0, 0, 1));
        up_vec = vectorcross(right_vec, forward_vec);
        pull_angles = axistoangles(forward_vec, right_vec, up_vec);
        self.vortex_pull_angles = pull_angles;

        if(var_f48bff2d6f4da8d1) {
          asm::asm_fireevent(self.asmname, "wall_crawl_interrupt");
        }
      }
    }

    wait 0.25;
  }
}