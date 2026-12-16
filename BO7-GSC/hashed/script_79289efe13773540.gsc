/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79289efe13773540.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_75a5bbd3a938f9df;

function function_8b1372bc3a2d158e() {
  assert(isDefined(self.grenadeweapon), "<dev string:x24>");

  if(isPlayer(self.var_acf8b972ccf4d256)) {
    var_ce291a62e8536b99 = self.var_acf8b972ccf4d256 function_ab2359b30bdc3b6a("spit_attack");

    var_c338a9ae91c40768 = getdvarint(@ "hash_e4493614b89d5c2", 0) == 3;

    if(var_c338a9ae91c40768) {
      debug_color = var_ce291a62e8536b99 >= self._blackboard.var_22b3c9556dff44b1 ? (1, 0, 0) : (0, 1, 0);
      debugstar(self.origin, debug_color, 10, var_ce291a62e8536b99);
    }

    if(var_ce291a62e8536b99 >= self._blackboard.var_22b3c9556dff44b1) {
      self._blackboard.zombieunreachableisattacking = 0;
      return;
    }
  }

  thread function_dcc5da0a71e5459e();
}

function private function_dcc5da0a71e5459e() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  thread function_30a6d2141f3a1af1();

  if(!self._blackboard.var_99f794dc99944d15) {
    self.var_2d05cec9d090a0b0 = "j_tongue_01";

    if(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6.size > 0) {
      self.var_d75eaefe66066143 = utility::array_random(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6).modelname;
    }

    var_8960048b76034e37 = int(utility::function_4b74c15943231980(randomfloatrange(self.var_fe9bb2f0c2468d9a, self.var_95fe29c1ef1d5ac0)));
    self function_786bb6aa1b76c7ee("ranged_attack_cooldown", var_8960048b76034e37);
    asm::function_7256f5ba459c840b("ranged_attack_in");
    thread function_bf22d281c4651259(self._blackboard.var_c894b0896ac6f7d);
  }
}

function private function_bf22d281c4651259(var_267d01d2be2d145) {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");

  if(!isDefined(var_267d01d2be2d145)) {
    return;
  }

  thread function_494a1e81933ebf28();
  self waittill(#"launch_grenade_start");
  start_pos = self gettagorigin(self.var_2d05cec9d090a0b0);
  var_2e2d36a38c0175d2 = self.grenadeweapon;

  if(isDefined(self.var_acf8b972ccf4d256)) {
    var_12095e4a686b23f2 = self function_d5e40e88a4ac1386(var_2e2d36a38c0175d2, self.var_acf8b972ccf4d256, 0, 0);
    var_267d01d2be2d145 = var_12095e4a686b23f2 ?? var_267d01d2be2d145;
  }

  grenade = magicgrenademanual(var_2e2d36a38c0175d2, start_pos, var_267d01d2be2d145, 8, self);
  grenade.angles = self gettagangles(self.var_2d05cec9d090a0b0);

  if(isDefined(self.var_d75eaefe66066143)) {
    grenade setModel(self.var_d75eaefe66066143);
  }

  if(isDefined(self.var_9202ed60c8e01258)) {
    grenade.var_9202ed60c8e01258 = self.var_9202ed60c8e01258;
  }

  grenade utility::function_32b24db3127bff40("spit", "aerial");
  grenade thread function_62e129c11e94926b();
}

function private function_62e129c11e94926b() {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  normal = isvector(var_4cd1a139c1b0c2b7) ? var_4cd1a139c1b0c2b7 : undefined;
  var_2f7ee79efdc2bbec = utility::function_e153375527829ec3(self.var_9202ed60c8e01258, "parasite_spit_attack_impact_fx");
  var_62e858c45bbf3f11 = utility::getfx(var_2f7ee79efdc2bbec);

  if(var_62e858c45bbf3f11) {
    playFX(var_62e858c45bbf3f11, origin, undefined, normal);
  }
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_30a6d2141f3a1af1() {
  var_e1b150b361aa0993 = self.var_acf8b972ccf4d256;

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_884711fc94b10261();
    var_e1b150b361aa0993 function_a58e1bd7ca9f6222("spit_attack");
  }

  utility::waittill_any("terminate_ranged_attack", "death");

  if(isDefined(self)) {
    self.var_2d05cec9d090a0b0 = undefined;
  }

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_88a6736ac53d2a25();
    var_e1b150b361aa0993 function_31d0b50675d9d6e("spit_attack");
  }
}

function private function_5759eea0c8acb088(duration) {
  self notify(#"hash_39b8ae7d85af7801");
  self endon(#"hash_39b8ae7d85af7801");

  if(self.var_72a847bc385703e0) {
    return;
  }

  self endon(#"death");
  utility::function_32b24db3127bff40("spit", "glow");
  wait duration;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("spit", "idle");
  }
}

function private function_494a1e81933ebf28() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  self waittill(#"mouth_glow");
  thread function_5759eea0c8acb088(1);
}