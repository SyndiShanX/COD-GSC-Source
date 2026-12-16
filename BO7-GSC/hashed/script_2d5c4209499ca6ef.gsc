/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d5c4209499ca6ef.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5907bad9d2eef165;
#using scripts\common\utility;

#namespace namespace_9a9cf163bbb065ca;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shocking_reload", &init);
}

function private init() {
  utility::registersharedfunc(#"shocking_reload", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shocking_reload", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"shocking_reload"][rarity];
  var_ebbbde53d6d32bd = {
    #var_862d5fdd485f7aea: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_8f230c3877682097, "shockingReloadPlayerMaxDamage is not defined in skill_shocking_reload bundle"), #var_4cc45d1e47a5d1c: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_186d607b7c6abee1, "shockingReloadPlayerMinDamage is not defined in skill_shocking_reload bundle"), #var_3f25bb0ef2f71935: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_a680a31760ce9294, "shockingReloadPlayerStunDuration is not defined in skill_shocking_reload bundle"), #stun_duration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.shockingreloadstunduration, "shockingReloadStunDuration is not defined in skill_shocking_reload bundle"), #var_c76a76a8e097f2da: var_337abaf6a67108d0.var_fe97c446eee2ed89, #var_e314164d03190ce8: var_337abaf6a67108d0.var_50382f7291e7682f, #cooldown: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.shockingreloadcooldown, "shockingReloadCooldown is not defined in skill_shocking_reload bundle"), #var_6a02108301e17dc: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_c317bbd76fbbbd10, "shockingReloadMaxDamage is not defined in skill_shocking_reload bundle"), #var_578d71b7c00fc4ba: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_43622916322a42aa, "shockingReloadMinDamage is not defined in skill_shocking_reload bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.shockingreloadradius, "shockingReloadRadius is not defined in skill_shocking_reload bundle")
  };
  assert(var_ebbbde53d6d32bd.var_578d71b7c00fc4ba <= var_ebbbde53d6d32bd.var_6a02108301e17dc, "<dev string:x24>" + rarity);
  assert(self getscriptablehaspart("<dev string:x61>"), "<dev string:x72>" + "<dev string:x61>");
  assert(self getscriptableparthasstate("<dev string:x61>", "<dev string:x92>"), "<dev string:xa9>" + "<dev string:x92>" + "<dev string:xca>" + "<dev string:x61>");
  assert(self getscriptableparthasstate("<dev string:x61>", "<dev string:xd4>"), "<dev string:xa9>" + "<dev string:xd4>" + "<dev string:xca>" + "<dev string:x61>");
  thread function_ed90f1e6d4f7d989(var_ebbbde53d6d32bd);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_1f8e250e102f1cbc");
  self setclientomnvar("ui_skill_shockingreload_activated", 0);
}

function function_ed90f1e6d4f7d989(var_ebbbde53d6d32bd) {
  self endon(#"disconnect", #"hash_1f8e250e102f1cbc");
  self.var_ca4ef5619d3db1d8 = 0;

  while(true) {
    self waittill(#"reload_start");
    current_weapon = self getcurrentweapon();

    if(current_weapon.var_d37f6a384340d490) {
      continue;
    }

    if(self.var_ca4ef5619d3db1d8) {
      waitframe();
      continue;
    }

    var_83e55048826dcd05 = self getweaponammoclip(current_weapon);
    var_b11feea92c35d08e = weaponclipsize(current_weapon);

    if(!var_b11feea92c35d08e || var_b11feea92c35d08e <= 0) {
      var_361f9c4ebf7a714f = 1;
    } else {
      var_361f9c4ebf7a714f = 1 - var_83e55048826dcd05 / var_b11feea92c35d08e;
    }

    if(isDefined(self)) {
      thread function_d678573c9dccd089(current_weapon, var_ebbbde53d6d32bd.cooldown);

      if(getdvarint(@ "hash_77c49f1c75b64926", 0)) {
        var_4f7d3420f55cb99d = "<dev string:xe9>" + string(var_ebbbde53d6d32bd.radius);
        printtoscreen2d(500, 350, var_4f7d3420f55cb99d, (1, 1, 1), 2, 300);
        sphere(self.origin, var_ebbbde53d6d32bd.radius, (0, 1, 0), 0, 300);
      }

      thread function_ece280f4a4f2723e();
      do_damage(&function_757c395aa58c4c6c, var_ebbbde53d6d32bd, var_ebbbde53d6d32bd.stun_duration, var_ebbbde53d6d32bd.var_578d71b7c00fc4ba, var_ebbbde53d6d32bd.var_6a02108301e17dc, var_361f9c4ebf7a714f);
      do_damage(&function_c0de9120279ed23c, var_ebbbde53d6d32bd, var_ebbbde53d6d32bd.var_3f25bb0ef2f71935, var_ebbbde53d6d32bd.var_4cc45d1e47a5d1c, var_ebbbde53d6d32bd.var_862d5fdd485f7aea, var_361f9c4ebf7a714f);
    }
  }
}

function private do_damage(var_243050972181e0ac, var_ebbbde53d6d32bd, duration, var_578d71b7c00fc4ba, var_6a02108301e17dc, var_361f9c4ebf7a714f) {
  enemies = [[var_243050972181e0ac]](self.origin, var_ebbbde53d6d32bd.radius);
  var_ebcc90c69d045cb1 = mapfloat(0, 1, var_578d71b7c00fc4ba, var_6a02108301e17dc, var_361f9c4ebf7a714f);

  for(i = 0; i < enemies.size; i++) {
    enemy = enemies[i];
    thread function_6f9ba55b62b1eeb8(var_ebbbde53d6d32bd, var_ebcc90c69d045cb1, enemy, duration);
  }
}

function private function_6f9ba55b62b1eeb8(var_ebbbde53d6d32bd, var_ebcc90c69d045cb1, enemy, duration) {
  if(!isalive(enemy)) {
    utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"shocking_reload");
  }

  if(isalive(self) && enemy function_4de5a741f5baa1c4(self, var_ebbbde53d6d32bd.var_e314164d03190ce8, var_ebbbde53d6d32bd.var_c76a76a8e097f2da)) {
    enemy.var_d1ec947486a93b7d = 1;
    var_687e7155eaad543f = enemy.health > var_ebcc90c69d045cb1;

    if(var_687e7155eaad543f) {
      enemy namespace_756f197ace00fa07::function_b9db4da0435f78c6(self, duration);
      enemy thread namespace_756f197ace00fa07::shock_fx(self, duration);
      enemy thread function_db1e2fd08da70d5e(duration);
    }

    wait 0.1;

    if(isalive(enemy)) {
      enemy dodamage(var_ebcc90c69d045cb1, self.origin, self, self, "MOD_ELEMENTAL_ELEC", "<explicitweaponnone>", "none", undefined, 65537);

      if(!var_687e7155eaad543f) {
        enemy.var_d1ec947486a93b7d = undefined;
      }
    }
  }
}

function private function_757c395aa58c4c6c(origin, radius) {
  return getaiarrayinradius(origin, radius);
}

function private function_c0de9120279ed23c(origin, radius) {
  return getplayersinradius(origin, radius);
}

function function_d678573c9dccd089(current_weapon, var_60a304588e5835d9) {
  self endon(#"disconnect", #"hash_1f8e250e102f1cbc");
  self.var_ca4ef5619d3db1d8 = 1;
  var_5856aa32aed6303e = self function_e338113f9be8939e(current_weapon) * 0.001;
  cooldown = var_60a304588e5835d9 + var_5856aa32aed6303e;
  wait cooldown;
  self.var_ca4ef5619d3db1d8 = 0;
}

function function_ece280f4a4f2723e() {
  self endon(#"disconnect", #"hash_1f8e250e102f1cbc");
  self setclientomnvar("ui_skill_shockingreload_activated", 1);
  utility::function_32b24db3127bff40("shockingReloadFX", "shockingReloadFX_start");
  wait 1;
  utility::function_32b24db3127bff40("shockingReloadFX", "shockingReloadFX_off");
  self setclientomnvar("ui_skill_shockingreload_activated", 0);
}

function private function_4de5a741f5baa1c4(attacker, var_70931ecb737a1a8a, var_e0686632e5b0ad92) {
  if(!isalive(self)) {
    return false;
  }

  if(self.team == attacker.team) {
    return false;
  }

  if(isagent(self) && self._blackboard.invehicle) {
    return false;
  }

  var_4bdaa0ce0e924a5a = undefined;

  if(self.type == "zombie") {
    var_4bdaa0ce0e924a5a = var_70931ecb737a1a8a;
  } else if(self.type == "human") {
    var_4bdaa0ce0e924a5a = var_e0686632e5b0ad92;
  }

  if(isDefined(var_4bdaa0ce0e924a5a)) {
    tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
    assert(isDefined(tiernumber), "<dev string:x102>");
    return (var_4bdaa0ce0e924a5a >= tiernumber);
  }

  return true;
}

function private function_db1e2fd08da70d5e(stun_duration) {
  level endon(#"game_ended");
  wait stun_duration;

  if(self) {
    self.var_d1ec947486a93b7d = undefined;
  }
}