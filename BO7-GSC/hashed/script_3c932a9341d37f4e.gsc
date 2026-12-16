/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3c932a9341d37f4e.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_fc42512b93069ac1;

function function_8b1372bc3a2d158e(target_ent) {
  assert(isDefined(self.grenadeweapon), "<dev string:x24>");
  self.var_acf8b972ccf4d256 = target_ent;

  if(isPlayer(target_ent)) {
    if(target_ent function_ea1c30d42bd9c659() > self._blackboard.var_d751dec818290f98) {
      self._blackboard.zombieunreachableisattacking = 0;
      return;
    }
  }

  if(self.ranged_attack_cooldown > gettime()) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  if(self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a > 0) {
    self.ranged_attack_cooldown = gettime() + self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a * 1000;
  }

  asm::function_7256f5ba459c840b("ranged_attack_in");
  thread function_dcc5da0a71e5459e(target_ent);
}

function private function_dcc5da0a71e5459e(var_e1b150b361aa0993) {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  var_97fdfc49d3e570b4 = utility::array_random(self.var_6915af1933c2e5df);

  if(!isDefined(self.var_2d05cec9d090a0b0)) {
    self.var_2d05cec9d090a0b0 = var_97fdfc49d3e570b4 == "left_head" ? "j_head_le" : "j_head_ri";
  }

  childthread function_494a1e81933ebf28(var_97fdfc49d3e570b4);
  self waittill(#"fire_projectile");

  if(!isalive(var_e1b150b361aa0993)) {
    return;
  }

  target_point = var_e1b150b361aa0993.origin + (0, 0, 40);

  if(var_e1b150b361aa0993 tagexists("j_spine4")) {
    target_point = var_e1b150b361aa0993 gettagorigin("j_spine4");
  }

  function_bf22d281c4651259(target_point, var_e1b150b361aa0993);
}

function private function_494a1e81933ebf28(var_97fdfc49d3e570b4) {
  self waittill(#"mouth_glow");
  self setscriptablepartstate("spit", var_97fdfc49d3e570b4);
}

function private function_bf22d281c4651259(target_pos, var_e1b150b361aa0993) {
  if(!isDefined(target_pos) || self.var_7b145d55c609bb == level.weaponnone) {
    return;
  }

  thread function_30a6d2141f3a1af1(var_e1b150b361aa0993);
  start_pos = self gettagorigin(self.var_2d05cec9d090a0b0);
  var_ee6433c31961982d = target_pos - start_pos;

  if(lengthsquared(var_ee6433c31961982d) == 0) {
    iprintln("<dev string:x4d>");

    return;
  }

  gravity = getdvarfloat(@ "bg_gravity", 800);
  time = length((var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0)) / 700;
  var_be49a8ae0ffbf0fc = (0.5 * gravity * squared(time) + var_ee6433c31961982d[2]) / time;
  var_ee6433c31961982d = vectorNormalize((var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0));
  velocity = (var_ee6433c31961982d[0] * 700, var_ee6433c31961982d[1] * 700, var_be49a8ae0ffbf0fc);
  magicgrenademanual(self.grenadeweapon, start_pos, velocity, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
}

function private function_30a6d2141f3a1af1(var_e1b150b361aa0993) {
  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_884711fc94b10261();
  }

  utility::waittill_any("terminate_ranged_attack", "death");

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_88a6736ac53d2a25();
  }
}

function function_c04fbb60d5f2546e(asmname, statename, params) {
  target = self.var_acf8b972ccf4d256;
  alias = "ranged_attack";

  if(isDefined(target)) {
    if(target.origin[2] - self.origin[2] > 200) {
      alias = "ranged_attack_high";
    } else {
      targetyaw = vectortoyaw(target.origin - self.origin);
      var_c706a050d5655ef9 = angleclamp180(self.angles[1] - targetyaw);

      if(var_c706a050d5655ef9 < -25) {
        alias = "ranged_attack_left";
      } else if(var_c706a050d5655ef9 > 25) {
        alias = "ranged_attack_right";
      }
    }
  }

  return asm::asm_lookupanimfromalias(statename, alias);
}