/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_shade\zombie_shade_dismemberment.gsc
***********************************************************************/

#using script_3a97a629753d8760;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_9e12428219fe41b3;

function function_be94e63ff4741f52() {
  namespace_61dff66555a7651d::function_34d752e68cd41288();
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_f0c373b3e51514ee);
}

function function_62cd38d58ba3649c() {
  namespace_61dff66555a7651d::function_7b2641c0e57631fe();
}

function private function_f0c373b3e51514ee(params) {
  if(!namespace_61dff66555a7651d::function_4c732b58646bcdb8(params.shitloc) || function_de8d60e46de9dddf(params.sweapon)) {
    return;
  }

  var_2b79cb74231ca97e = params.idamage >= self.health;
  var_ee5139c0318185a6 = namespace_61dff66555a7651d::function_7838e35455091288(params.shitloc);
  var_b50d874f4154101a = isexplosivedamagemod(params.smeansofdeath);

  if(var_2b79cb74231ca97e && !is_friendly_damage(self, params.eattacker) && !is_friendly_damage(self, params.einflictor)) {
    if(namespace_61dff66555a7651d::function_29164cae62119e2f(params.eattacker, params.shitloc, params.sweapon, params.idamage)) {
      namespace_61dff66555a7651d::function_61b75f09c6601780();
      return;
    }

    if(var_b50d874f4154101a) {
      namespace_61dff66555a7651d::function_14463e39cc414bab(var_2b79cb74231ca97e);

      if(var_2b79cb74231ca97e && (params.smeansofdeath != "MOD_PROJECTILE_SPLASH" && params.smeansofdeath != "MOD_PROJECTILE" && params.var_5e5a2456deacd236 != "fire" && params.sweapon.classname != "throwingknife" || function_94d6b4a927b1e0a0(params.sweapon))) {
        self.forceragdollimmediate = 1;
        var_13605a17fee734d5 = getdvarfloat(@ "hash_7203d10072b66cc9", 100);
        var_dc1d9d7f5f172f31 = getdvarfloat(@ "hash_b82aefef04f63ebd", 1500);
        var_457399733c8f983c = getdvarfloat(@ "hash_cd037fbfa057f118", 100);
        var_24674a480ef455b6 = getdvarfloat(@ "hash_6d2f434b6e94dbfa", 2500);
        var_9d418738f90e5a0a = clamp(math::remap(distance(self.origin, params.vpoint), 0, var_457399733c8f983c, 0, 1), 0, 1);
        up_vector = (0, 0, 1) * (var_dc1d9d7f5f172f31 + (1 - var_9d418738f90e5a0a) * var_24674a480ef455b6);
        self.ragdollimpactvector = (params.vdir ?? (0, 0, 0)) * var_13605a17fee734d5 + up_vector;
        self.ragdollhitloc = "torso_lower";
      }

      return;
    }

    if(var_ee5139c0318185a6 != 0 && var_ee5139c0318185a6 != 1) {
      namespace_61dff66555a7651d::function_317b7e2ce1f441ed(var_2b79cb74231ca97e, var_ee5139c0318185a6);
      return;
    }

    if(randomint(100) < 50) {
      namespace_61dff66555a7651d::function_14463e39cc414bab(var_2b79cb74231ca97e);

      if(randomint(100) < 50) {
        namespace_61dff66555a7651d::function_14463e39cc414bab(var_2b79cb74231ca97e);
      }
    }

    return;
  }

  var_bfd9a1b518cc6aa6 = self.maxhealth > 0 ? self.health / self.maxhealth : 0;
  var_8d2325a3c1b80415 = self.maxhealth > 0 ? params.idamage / self.maxhealth : 1;

  if(var_ee5139c0318185a6 == 16) {
    if(var_bfd9a1b518cc6aa6 - var_8d2325a3c1b80415 < self.var_d6894f01a36b4ff3.var_b964a71d0bd52af && randomint(100) < 50) {
      namespace_61dff66555a7651d::function_317b7e2ce1f441ed(var_2b79cb74231ca97e, 16);
    }
  }
}

function private is_friendly_damage(agent, attacker) {
  if(isDefined(attacker) && isDefined(agent) && isDefined(agent.team)) {
    if(attacker.team == agent.team) {
      return true;
    }

    if(attacker.owner.team == agent.team) {
      return true;
    }
  }

  return false;
}

function private function_94d6b4a927b1e0a0(weapon) {
  return utility::callsharedfunc(#"ai", #"hash_dc7f360ca2fd1558", weapon) ?? 0;
}