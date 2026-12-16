/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_759295c47621f000.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\mp_agent_damage;

#namespace namespace_43842f1ced49a5cb;

function autoexec function_5bd5bb409187116e() {
  function_b65725ea129fef65();
}

function function_b0cc869ac4116f99() {}

function function_de2c4d2ad5187aa6(targetname, var_6e09f5d9ac598a18, max_health, var_8f6d340ee3e19bb4, var_abd1d440ea92a9a4 = 0) {
  assert(isDefined(targetname), "<dev string:x24>");
  var_6e09f5d9ac598a18 = var_6e09f5d9ac598a18 ?? "active";
  max_health = max_health ?? 50;
  var_8f6d340ee3e19bb4 = var_8f6d340ee3e19bb4 ?? &function_b197e75cc6b49e9e;
  var_49a1e23e02a9f9b6 = {
    #var_8f6d340ee3e19bb4: var_8f6d340ee3e19bb4, #var_c14920fc47f00eb7: getscriptablearray(targetname, "targetname"), #targetname: targetname
  };
  var_49a1e23e02a9f9b6.var_9f0a469e77d5227c = 0;

  foreach(var_43842f1ced49a5cb in var_49a1e23e02a9f9b6.var_c14920fc47f00eb7) {
    if(var_abd1d440ea92a9a4 > 0) {
      var_43842f1ced49a5cb.var_abd1d440ea92a9a4 = var_abd1d440ea92a9a4;
      var_43842f1ced49a5cb.var_2618d6c44702adc6 = max_health / (var_abd1d440ea92a9a4 + 1);
    }

    var_43842f1ced49a5cb function_dc61b81ec6b63cc4(1);
    var_43842f1ced49a5cb.cluster = var_49a1e23e02a9f9b6;
    var_43842f1ced49a5cb function_29ad3679e4146bc2(max_health);
    var_43842f1ced49a5cb thread set_state(var_6e09f5d9ac598a18);
  }

  return var_49a1e23e02a9f9b6;
}

function function_57607a3e9dbefdff(name) {
  cluster = utility::getStruct(name, "targetname");
  return cluster;
}

function function_ab7d92dae2a8792c(var_43842f1ced49a5cb) {
  self.var_c14920fc47f00eb7[self.var_c14920fc47f00eb7.size] = var_43842f1ced49a5cb;
  var_43842f1ced49a5cb.cluster = self;
  var_37d87b1875872cc1 = var_43842f1ced49a5cb get_state();

  if(var_37d87b1875872cc1 == "active" || var_37d87b1875872cc1 == "closed") {
    self.var_9f0a469e77d5227c += 1;
  }
}

function function_8e525d6b07c50229(cluster) {
  foreach(var_43842f1ced49a5cb in cluster.var_c14920fc47f00eb7) {
    function_ab7d92dae2a8792c(var_43842f1ced49a5cb);
  }
}

function function_ae32325297fabf41() {}

function function_b65725ea129fef65() {
  scriptable::scriptable_adddamagedcallback(&function_b664c4df231d0419);
}

function private function_b664c4df231d0419(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "mp_sat_ob_aries_boss_weakpoint_scriptable" && instance.type != "mp_sat_ob_aries_boss_weakpoint_scriptable_mars_arena" && instance.type != "mp_sat_ob_aries_boss_weakpoint_container_tower_scriptable") {
    return;
  }

  if(instance getscriptablepartstate("body") == "dead") {
    return;
  }

  var_b04863bcb40f0b27 = instance.entity;

  if(!isvector(vpoint)) {
    vpoint = instance.origin;
  }

  if(!isDefined(var_b04863bcb40f0b27.cluster.var_c839fb852cdc4729) && instance getscriptablepartstate("body") == "closed") {
    mp_agent_damage::function_eb8ba16055d6da7c(eattacker, var_b04863bcb40f0b27, "tag_origin", undefined, undefined, 0, vpoint, 1);
    level notify(#"hash_4d3f4083ee8a6f11");
  }

  if(!isDefined(var_b04863bcb40f0b27.cluster.var_c839fb852cdc4729) && (instance get_state() == "active" || instance get_state() == "damaged")) {
    idamage = function_a581cf5949256f38(idamage, objweapon, smeansofdeath);
    idamage = var_b04863bcb40f0b27[[var_b04863bcb40f0b27 function_fd75c51d53d20d3b()]](idamage, objweapon, smeansofdeath);
    mp_agent_damage::function_eb8ba16055d6da7c(eattacker, instance, "none", undefined, undefined, idamage, vpoint, 0, undefined, 1);

    if(isPlayer(eattacker)) {
      eattacker damagefeedback::updatehitmarker("standard", instance.health == 0, 1, 1);
    } else if(isPlayer(eattacker.owner)) {
      eattacker.owner damagefeedback::updatehitmarker("standard", instance.health == 0, 1, 1);
    } else {
      return;
    }

    if(var_b04863bcb40f0b27.var_abd1d440ea92a9a4 > 0) {
      var_b04863bcb40f0b27.var_2618d6c44702adc6 -= idamage;
    }

    if(var_b04863bcb40f0b27.health - idamage <= 0) {
      var_b04863bcb40f0b27.cluster.var_9f0a469e77d5227c -= 1;
      instance set_state("dead");
      var_b04863bcb40f0b27 function_ab77953d574d250f();
      var_b04863bcb40f0b27 notify(#"weak_point_destroyed", eattacker);
      var_b04863bcb40f0b27.cluster notify(#"weak_point_destroyed", eattacker);

      if(ob::nightmare()) {
        if(isPlayer(eattacker)) {
          eattacker points::doscoreevent(#"ob_aethernest_cyst_destroyed");
        }
      }

      return;
    }

    var_b04863bcb40f0b27 notify(#"notify_weak_point_damaged", idamage);
    var_b04863bcb40f0b27.cluster notify(#"notify_weak_point_damaged");

    if(var_b04863bcb40f0b27.var_2618d6c44702adc6 <= 0) {
      var_b04863bcb40f0b27 thread function_8f7873309fe070bc();
      return;
    }

    if(instance getscriptablepartstate("body") != "damaged") {
      instance set_state("damaged");
    }
  }
}

function function_98823f40c322b954() {}

function function_8f7873309fe070bc() {
  set_state("closing");
  wait randomintrange(7, 10);
  set_state("opening");
  self.var_abd1d440ea92a9a4--;

  if(self.var_abd1d440ea92a9a4 >= 0) {
    self.var_2618d6c44702adc6 = self.health / (self.var_abd1d440ea92a9a4 + 1);
  }
}

function function_478504906294daf9(state) {
  foreach(var_43842f1ced49a5cb in self.var_c14920fc47f00eb7) {
    var_43842f1ced49a5cb thread set_state(state);
  }
}

function set_state(state, delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  self setscriptablepartstate("body", state);

  if(state == "active" || state == "opening") {
    if(!utility::ent_flag("flag_weak_point_initial_open")) {
      self.health = self.maxhealth;
      utility::ent_flag_set("flag_weak_point_initial_open");
    }

    self.cluster.var_9f0a469e77d5227c += 1;
    self notify(#"hash_17875999f2e2c3f");
  }
}

function get_state() {
  return self getscriptablepartstate("body");
}

function function_29ad3679e4146bc2(max_health) {
  self.maxhealth = max_health;
  self.health = self.maxhealth;
}

function private function_f4c896ccdb95b370() {
  return self.cluster.var_3c92958b517f09b6;
}

function private function_fd75c51d53d20d3b() {
  return self.cluster.var_8f6d340ee3e19bb4;
}

function private function_3e38d8b1c7d90a67() {
  return self.var_9f0a469e77d5227c;
}

function function_ab77953d574d250f() {
  if(self.cluster function_3e38d8b1c7d90a67() <= 0) {
    self.cluster notify(#"all_weak_points_in_cluster_destroyed");
  }
}

function function_b197e75cc6b49e9e(damage_amount, weapon_object, var_b3cbd266eebbbb50) {
  return damage_amount;
}

function function_a581cf5949256f38(damage_amount, weapon_object, var_b3cbd266eebbbb50) {
  var_659f96f3358f496d = 50;
  var_d4bd03f151208c38 = 5;
  var_a94e79343f7322d6 = damage_amount;

  switch (var_b3cbd266eebbbb50) {
    case #"hash_66cb246f3e55fbe2":
    case #"hash_a911a1880d996edb":
      var_a94e79343f7322d6 -= var_659f96f3358f496d;
      break;
  }

  if(var_a94e79343f7322d6 < var_d4bd03f151208c38) {
    var_a94e79343f7322d6 = var_d4bd03f151208c38;
  }

  return var_a94e79343f7322d6;
}