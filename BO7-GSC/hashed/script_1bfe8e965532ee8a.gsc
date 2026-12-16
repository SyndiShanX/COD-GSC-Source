/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1bfe8e965532ee8a.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_ad26fae8b8e8dfb9;

function function_c33a4b1dad2799ef() {
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;
}

function function_8b1372bc3a2d158e(targets) {
  if(self.ranged_attack_cooldown > gettime()) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  if(!isDefined(targets)) {
    targets = [self.var_acf8b972ccf4d256];
  }

  var_f23a510da98de33f = [];

  foreach(var_e1b150b361aa0993 in targets) {
    if(isPlayer(var_e1b150b361aa0993)) {
      if(var_e1b150b361aa0993 function_ea1c30d42bd9c659() > self._blackboard.var_d751dec818290f98) {
        continue;
      }
    }

    var_f23a510da98de33f[var_f23a510da98de33f.size] = var_e1b150b361aa0993;
  }

  if(var_f23a510da98de33f.size == 0) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  asm::function_7256f5ba459c840b("ranged_attack_in");
  thread function_dcc5da0a71e5459e(var_f23a510da98de33f);
}

function private function_dcc5da0a71e5459e(targets) {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");

  if(!isDefined(self.var_2d05cec9d090a0b0)) {
    self.var_2d05cec9d090a0b0 = "tag_weakpoint_mouth";
  }

  self waittill(#"fire_projectile");

  foreach(var_e1b150b361aa0993 in targets) {
    if(!isalive(var_e1b150b361aa0993)) {
      continue;
    }

    target_point = var_e1b150b361aa0993.origin;

    if(var_e1b150b361aa0993 tagexists("j_spine4")) {
      target_point = var_e1b150b361aa0993 gettagorigin("j_spine4");
    }

    function_bf22d281c4651259(target_point, var_e1b150b361aa0993);
  }

  self.ranged_attack_cooldown = gettime() + self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a * 1000;
}

function private function_bf22d281c4651259(target_pos, var_e1b150b361aa0993) {
  if(!isDefined(target_pos)) {
    return;
  }

  thread function_30a6d2141f3a1af1(var_e1b150b361aa0993);
  start_pos = self gettagorigin(self.var_2d05cec9d090a0b0);
  var_ee6433c31961982d = target_pos - start_pos;

  if(lengthsquared(var_ee6433c31961982d) == 0) {
    iprintln("<dev string:x24>");

    return;
  }

  gravity = getdvarfloat(@ "bg_lowgravity", 400);
  time = length((var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0)) / 700;
  var_be49a8ae0ffbf0fc = (0.5 * gravity * squared(time) + var_ee6433c31961982d[2]) / time;
  var_ee6433c31961982d = vectorNormalize((var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0));
  var_dcee11752ff222a4 = magicgrenademanual(self.grenadeweapon, start_pos, (var_ee6433c31961982d[0] * 700, var_ee6433c31961982d[1] * 700, var_be49a8ae0ffbf0fc), self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
  var_dcee11752ff222a4 thread function_62e129c11e94926b();
}

function private function_62e129c11e94926b() {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self waittill(#"projectile_impact_player", hitent);

  if(isPlayer(hitent)) {
    playfxontagforclients(utility::getfx("player_hit_by_mimic_ranged_attack_fx"), hitent, "j_head", hitent);
  }
}

function function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = eattacker.var_ed7e32b499cce4e0;
  }

  return idamage;
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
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

function function_99d9ff5b13d4dc09(asmname, statename, tostatename, params) {
  target = self.var_acf8b972ccf4d256;

  if(isDefined(target)) {
    targetyaw = vectortoyaw(target.origin - self.origin);
    return (abs(angleclamp180(self.angles[1] - targetyaw)) > 25);
  }

  return false;
}

function function_867dbc92b8abf99a(asmname, statename, params) {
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

  result = asm::asm_lookupanimfromalias(statename, alias);
  return result;
}