/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_362ec46b16d0b24f.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_46770d2f87eb2745;
#using scripts\common\utility;

#namespace namespace_9a9cf163bbb065ca;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shocking_reload", &init);
}

function private init() {
  utility::registersharedfunc(#"shocking_reload", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shocking_reload", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.shockingreloadradius, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_43622916322a42aa, "<dev string:x68>");
  assert(var_337abaf6a67108d0.var_c317bbd76fbbbd10, "<dev string:xaf>");
  assert(var_337abaf6a67108d0.shockingreloadcooldown, "<dev string:xf6>");
  assert(var_337abaf6a67108d0.shockingreloadstunduration, "<dev string:x13c>");
  assert(var_337abaf6a67108d0.var_a680a31760ce9294, "<dev string:x186>");
  assert(var_337abaf6a67108d0.var_186d607b7c6abee1, "<dev string:x1d6>");
  assert(var_337abaf6a67108d0.var_8f230c3877682097, "<dev string:x223>");
  assert(var_337abaf6a67108d0.var_43622916322a42aa <= var_337abaf6a67108d0.var_c317bbd76fbbbd10, "<dev string:x270>" + var_337abaf6a67108d0.skilllevel);
  assert(self getscriptablehaspart("<dev string:x2ad>"), "<dev string:x2be>" + "<dev string:x2ad>");
  assert(self getscriptableparthasstate("<dev string:x2ad>", "<dev string:x2de>"), "<dev string:x2f5>" + "<dev string:x2de>" + "<dev string:x316>" + "<dev string:x2ad>");
  assert(self getscriptableparthasstate("<dev string:x2ad>", "<dev string:x320>"), "<dev string:x2f5>" + "<dev string:x320>" + "<dev string:x316>" + "<dev string:x2ad>");
  self.var_3f02bf670c665cc8 = {
    #oncooldown: 0
  };
  thread function_ed90f1e6d4f7d989(var_337abaf6a67108d0, self.var_3f02bf670c665cc8);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_1f8e250e102f1cbc");
  self setclientomnvar("ui_skill_shockingreload_activated", 0);
  self.var_3f02bf670c665cc8 = undefined;
}

function function_ed90f1e6d4f7d989(bundle, var_da55798eb12048a0) {
  self endon(#"disconnect", #"hash_1f8e250e102f1cbc");

  while(true) {
    self waittill(#"reload_start");
    current_weapon = self getcurrentweapon();

    if(current_weapon.var_d37f6a384340d490) {
      continue;
    }

    if(var_da55798eb12048a0.oncooldown) {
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
      thread function_d678573c9dccd089(current_weapon, bundle.shockingreloadcooldown, var_da55798eb12048a0);

      if(getdvarint(@ "hash_77c49f1c75b64926", 0)) {
        var_4f7d3420f55cb99d = "<dev string:x335>" + string(bundle.shockingreloadradius);
        printtoscreen2d(500, 350, var_4f7d3420f55cb99d, (1, 1, 1), 2, 300);
        sphere(self.origin, bundle.shockingreloadradius, (0, 1, 0), 0, 300);
      }

      thread function_ece280f4a4f2723e();
      do_damage(&function_757c395aa58c4c6c, bundle, bundle.shockingreloadstunduration, bundle.var_43622916322a42aa, bundle.var_c317bbd76fbbbd10, var_361f9c4ebf7a714f);
      do_damage(&function_c0de9120279ed23c, bundle, bundle.var_a680a31760ce9294, bundle.var_186d607b7c6abee1, bundle.var_8f230c3877682097, var_361f9c4ebf7a714f);
    }
  }
}

function private do_damage(var_243050972181e0ac, bundle, duration, var_578d71b7c00fc4ba, var_6a02108301e17dc, var_361f9c4ebf7a714f) {
  enemies = [[var_243050972181e0ac]](self.origin, bundle.shockingreloadradius);
  var_ebcc90c69d045cb1 = mapfloat(0, 1, var_578d71b7c00fc4ba, var_6a02108301e17dc, var_361f9c4ebf7a714f);

  for(i = 0; i < enemies.size; i++) {
    enemy = enemies[i];
    thread function_6f9ba55b62b1eeb8(bundle, var_ebcc90c69d045cb1, enemy, duration);
  }
}

function private function_6f9ba55b62b1eeb8(bundle, var_ebcc90c69d045cb1, enemy, duration) {
  if(enemy function_4de5a741f5baa1c4(self, bundle.var_50382f7291e7682f, bundle.var_fe97c446eee2ed89)) {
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

function function_d678573c9dccd089(current_weapon, var_60a304588e5835d9, var_da55798eb12048a0) {
  self endon(#"disconnect", #"hash_1f8e250e102f1cbc");
  var_da55798eb12048a0.oncooldown = 1;
  var_5856aa32aed6303e = self function_e338113f9be8939e(current_weapon) * 0.001;
  cooldown = var_60a304588e5835d9 + var_5856aa32aed6303e;
  wait cooldown;
  var_da55798eb12048a0.oncooldown = 0;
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
    assert(isDefined(tiernumber), "<dev string:x34e>");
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