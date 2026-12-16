/*******************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base_armored_agni\zombie_base_armored_agni.gsc
*******************************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_base_armored_agni;

function precache(classname, aitypescriptbundle) {
  if(utility::flag("init_zombie_base_armored_agni")) {
    return;
  }

  utility::flag_set("init_zombie_base_armored_agni");
  var_35236e4fb58eb2e6 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  callback::add("on_" + aitypescriptbundle.subclass + "_spawned", &function_2ab8141ee29a2efc);
}

function private function_2ab8141ee29a2efc(params) {
  thread function_3020433bee45c59(self);
}

function private function_3020433bee45c59(var_cf5391c53fa39447) {
  var_cf5391c53fa39447 endon(#"death");
  var_5625bf2969ff7762 = var_cf5391c53fa39447.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  while(true) {
    if(var_cf5391c53fa39447 val::get("disable_elemental_effect")) {
      waitframe();
      continue;
    }

    radius = var_5625bf2969ff7762.var_54301a87ec4509b8;
    targets = getplayersandaiarrayinradius(var_cf5391c53fa39447.origin, radius);

    foreach(target in targets ?? []) {
      if(target.team == var_cf5391c53fa39447.team) {
        continue;
      }

      if(target.subclass == var_cf5391c53fa39447.subclass) {
        continue;
      }

      if(!target utility::ent_flag("zombie_scorch_ignited")) {
        target utility::ent_flag_set("zombie_scorch_ignited");
        target.var_14e41693a999e976 = gettime();

        if(!isai(target) && target.var_31746907e71c3790 != "on") {
          function_104210eee0f2e5e1(target, "tell", var_5625bf2969ff7762.var_2d221e74e45c941);
        }
      } else {
        target notify(#"reapply_zombie_scorch_ignite");
      }

      var_2f25e6a8b52aa860 = isai(target) ? var_5625bf2969ff7762.var_d235d25b3692c0e0 : var_5625bf2969ff7762.var_f1666c38a0450f2;

      if(utility::time_has_passed(target.var_14e41693a999e976, var_2f25e6a8b52aa860)) {
        target function_d6833a46e45303f();
        function_73e821fb8e0bbda2(var_cf5391c53fa39447, target);
        continue;
      }

      target utility::delaythreadendon(level.framedurationseconds * 5, "reapply_zombie_scorch_ignite", &function_d6833a46e45303f);
    }

    waitframe();
  }
}

function private function_d6833a46e45303f() {
  utility::ent_flag_clear("zombie_scorch_ignited");

  if(self.var_31746907e71c3790 == "tell") {
    function_104210eee0f2e5e1(self, "off");
  }
}

function private function_104210eee0f2e5e1(player, state, postfxbundle) {
  if(!isPlayer(player)) {
    return;
  }

  if(player.var_31746907e71c3790 == state) {
    return;
  }

  if(player.var_2d221e74e45c941) {
    pbgpostfxbundleend(player, player.var_2d221e74e45c941);
    player.var_2d221e74e45c941 = undefined;
  }

  if(player.var_d14f85d37eb66a63) {
    pbgpostfxbundleend(player, player.var_d14f85d37eb66a63);
    player.var_d14f85d37eb66a63 = undefined;
  }

  if(state == "tell") {
    pbgpostfxbundlestart(player, postfxbundle);
    player.var_2d221e74e45c941 = postfxbundle;
  }

  if(state == "on") {
    pbgpostfxbundlestart(player, postfxbundle);
    player.var_d14f85d37eb66a63 = postfxbundle;
  }

  player.var_31746907e71c3790 = state;

  if(player getscriptablehaspart("scorch_fx")) {
    player utility::function_7c10ea82c1e305b8("scorch_fx", state);
  }
}

function private function_73e821fb8e0bbda2(var_cf5391c53fa39447, target) {
  var_5625bf2969ff7762 = var_cf5391c53fa39447.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(isai(target) && !isbot(target)) {
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(target.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    var_8d2325a3c1b80415 = function_6f12f0d15a3904d4(target, var_5625bf2969ff7762);
    damage = zombie_base_health * var_8d2325a3c1b80415;
    target effect_burn::burn(var_5625bf2969ff7762.var_495a21189549b3f9, damage, 1, var_cf5391c53fa39447, "agni_scorch", undefined, var_cf5391c53fa39447, "fire", 0, undefined, 1, 1, 1, undefined, 1);
    return;
  }

  target.var_a25d65de925f2140 = gettime() + var_5625bf2969ff7762.var_3828226a2470cd30 * 1000;

  if(!utility::ent_flag("zombie_scorched")) {
    target.var_c08ed096a2e3ccca = var_cf5391c53fa39447;
    target utility::ent_flag_set("zombie_scorched");
    function_104210eee0f2e5e1(target, "on", var_5625bf2969ff7762.var_d14f85d37eb66a63);
    target thread function_ebf465e952d5f6c0(target, var_5625bf2969ff7762);
  }
}

function private function_ebf465e952d5f6c0(target, var_5625bf2969ff7762) {
  target endon(#"death");

  while(gettime() < target.var_a25d65de925f2140) {
    if(!utility::ent_flag("zombie_scorched_damaged")) {
      if(!isalive(target.var_c08ed096a2e3ccca)) {
        if(!target.var_795be18122a8395e) {
          target.var_795be18122a8395e = utility::spawn_script_origin();
          target thread utility::delete_on_death(target.var_795be18122a8395e);
          target.var_795be18122a8395e.var_a3e72f2b6e328966 = 1;
        }
      }

      var_c08ed096a2e3ccca = isalive(target.var_c08ed096a2e3ccca) ? target.var_c08ed096a2e3ccca : target.var_795be18122a8395e;
      utility::ent_flag_set("zombie_scorched_damaged");
      target thread utility::ent_flag_clear_delayed("zombie_scorched_damaged", 1);
      assert(var_5625bf2969ff7762.var_fc5c326594ab7923 > 0);

      if(!var_c08ed096a2e3ccca.var_a3e72f2b6e328966) {
        var_aeea64ee76ba5493 = 1;
        var_c08ed096a2e3ccca.var_a3e72f2b6e328966 = 1;
      }

      var_c08ed096a2e3ccca.var_a3e72f2b6e328966 *= var_5625bf2969ff7762.var_fc5c326594ab7923;
      damage = var_5625bf2969ff7762.var_469ef7bff8d49ed7 * (target.var_c08ed096a2e3ccca.var_fe048a2106d8ef00[#"hash_79375a34ebfd74d0"] ?? 1);

      if(target.health > damage) {
        damage_origin = var_c08ed096a2e3ccca.origin ?? target.origin;
        target dodamage(damage, damage_origin, var_c08ed096a2e3ccca, var_c08ed096a2e3ccca, "MOD_ELEMENTAL_FIRE");
      }

      if(var_c08ed096a2e3ccca && var_aeea64ee76ba5493) {
        var_c08ed096a2e3ccca.var_a3e72f2b6e328966 = undefined;
      } else {
        var_c08ed096a2e3ccca.var_a3e72f2b6e328966 /= var_5625bf2969ff7762.var_fc5c326594ab7923;
      }
    }

    waitframe();
  }

  function_39d9e6d8be38a082(target);
}

function private function_39d9e6d8be38a082(target) {
  function_104210eee0f2e5e1(target, "off");
  target utility::ent_flag_clear("zombie_scorch_ignited");
  target utility::ent_flag_clear("zombie_scorched");

  if(target.var_795be18122a8395e) {
    target.var_795be18122a8395e delete();
  }
}

function private function_6f12f0d15a3904d4(target, var_5625bf2969ff7762) {
  if(target.aicategory) {
    switch (target.aicategory) {
      case #"hash_7b0e2f2ed84f34":
        return var_5625bf2969ff7762.var_2d3533532561c9e3;
      case #"hash_8c089e813083e510":
        return var_5625bf2969ff7762.var_48c3d6a553cb68c3;
      case #"hash_4e47eb6c32f5b165":
        return var_5625bf2969ff7762.var_847a8d0b4d422234;
      default:
        return var_5625bf2969ff7762.var_4b36baae8153402b;
    }
  }

  return var_5625bf2969ff7762.var_4b36baae8153402b;
}