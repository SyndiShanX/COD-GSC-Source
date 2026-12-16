/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b7ffa11ee92fc3.gsc
*********************************************/

#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_audio.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_727d0e47a23f487a;

function function_b3d11f85f69caa0b() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("sprint"));
}

function function_fabff9bb707db7b5() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_826d4d7d3ddd05a3);
  callback::get_template(self.animsetname) callback::add("head_destroyed", &function_2d319dfafe769e14);
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_2cbf83bf33a6a1e7);
}

function function_fa5b64614ddde5b1() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  self.var_8ff2ecec3f1493ac = 100;
  self.turnrate = 0.1;
  self.var_a91bd029284b1261 = getdvarint(@ "hash_d6e3599499e45349", 1);
  thread namespace_a50d654301397324::wander_listener(&function_17a00f3f23901a6a, &function_ef517176561ce30a);
  thread function_928a49af2ee2a2de();
  thread function_9f2037084bed2892();
}

function private function_826d4d7d3ddd05a3(params) {
  var_4dd9c210b998e030 = variant_asm::function_1e9b4a2fe400d128("move");
  function_5c2882256c98d51();
}

function private function_5c2882256c98d51() {
  if(self._blackboard.movetype == "sprint") {
    self.turnrate = 0.2;
    return;
  }

  self.turnrate = 0.1;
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

function private function_2d319dfafe769e14(params) {
  if(params.var_c652e1dbebef1dfa.size == 1 && self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a2d07a703149a776) {
    zombie_utils::function_a8ce00e0448cb6f0("sprint", "abom_rage_mode", 30);
    return;
  }

  thread function_b99ffd5e3f6151b2();
}

function private function_17a00f3f23901a6a() {
  thread namespace_e9fbd333adcdcbb7::play_zombie_ambient_repeating();
}

function private function_ef517176561ce30a() {
  self notify(#"hash_4ad5af914cce06a3");
}

function private function_b99ffd5e3f6151b2() {
  self endon(#"death");
  self notify(#"hash_4265e58739fb2763");
  self endon(#"hash_4265e58739fb2763");
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "abom_rage_mode", 30);
  round_number = zombie_utils::function_4bf8f8029470b1a();
  var_83db5b18db116943 = clamp(math::remap(round_number, 20, 50, 0, 20), 0, 20);
  var_f3f8fdeeb22abed5 = 10 + var_83db5b18db116943;
  var_a6c77d1c139d19a3 = gettime() + var_f3f8fdeeb22abed5 * 1000;
  var_c50a2378fcf10d62 = function_945140eda5eaff40();
  var_bbfa7cf60bf3423b = 0;

  while(gettime() < var_a6c77d1c139d19a3 && var_bbfa7cf60bf3423b < var_c50a2378fcf10d62) {
    var_d438c97c271ab234 = (var_a6c77d1c139d19a3 - gettime()) / 1000;

    if(var_d438c97c271ab234 <= 0) {
      break;
    }

    var_5b4eff275b24247d = utility::waittill_any_timeout(var_f3f8fdeeb22abed5, "melee_hit_ent");

    if(var_5b4eff275b24247d == "melee_hit_ent") {
      var_bbfa7cf60bf3423b += 1;
    }
  }

  zombie_utils::function_a8ce00e0448cb6f0(undefined, "abom_rage_mode", 30);
}

function private function_945140eda5eaff40() {
  var_138150ef7b0eaa75 = 1000;
  var_96560dd8d0522b = 4;
  var_62014cf6653d5664 = physics_querypoint(self.origin, var_138150ef7b0eaa75, physics_createcontents(["physicscontents_characterproxy"]), [self], "physicsquery_all");
  var_45af027fafaf72a8 = [];

  foreach(target in var_62014cf6653d5664) {
    target_ent = target["entity"];

    if(isalive(target_ent) && target_ent.team != self.team) {
      var_45af027fafaf72a8[var_45af027fafaf72a8.size] = target_ent;
    }
  }

  return clamp(var_45af027fafaf72a8.size, 1, var_96560dd8d0522b);
}

function private function_2cbf83bf33a6a1e7(params) {
  if(isDefined(params.var_2d2aab21299551f8)) {
    self notify(#"melee_hit_ent");
  }
}

function private function_928a49af2ee2a2de() {
  self endon(#"death");
  var_46651c85d2b7c78 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_274204e1cf603397;

  if(!isDefined(var_46651c85d2b7c78) || var_46651c85d2b7c78 <= 0) {
    return;
  }

  while(true) {
    msg = utility::waittill_notify_or_timeout_return("melee_hit_ent", var_46651c85d2b7c78);

    if(msg != "melee_hit_ent") {
      function_b99ffd5e3f6151b2();
    }
  }
}

function private function_9f2037084bed2892() {
  self endon(#"death");

  while(true) {
    var_5e29f7a2306a2b69 = self getpath(1, 2, 1, 1);
    var_3d266659b29d949e = var_5e29f7a2306a2b69.size >= 1 && (var_5e29f7a2306a2b69[0].flags & 2) != 0;
    var_7a9914924cac4cc = var_5e29f7a2306a2b69.size >= 2 && (var_5e29f7a2306a2b69[1].flags & 2) != 0;

    if(var_3d266659b29d949e) {
      if(self.turnrate < 0.3) {
        self.var_a91bd029284b1261 = 0;
        self.turnrate = 0.3;
      }
    } else {
      if(self.turnrate >= 0.3) {
        function_5c2882256c98d51();
      }

      var_806934c028481775 = getdvarint(@ "hash_d6e3599499e45349", 1);

      if(self.var_a91bd029284b1261 != var_806934c028481775) {
        self.var_a91bd029284b1261 = var_806934c028481775;
      }
    }

    wait var_3d266659b29d949e || var_7a9914924cac4cc ? 0.2 : 1;
  }
}