/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_frost_aoe.gsc
************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\status_effects\effect_frost.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;

#namespace zombie_frost_aoe;

function function_1bb484a3702deab8(owner, origin, angles, id, time_limit, radius, height) {
  scriptable = owner.var_d6894f01a36b4ff3.var_f9d6065befb2111c;

  if(!isDefined(scriptable)) {
    return;
  }

  var_9f3af0dcbb4169c = spawnscriptable(scriptable, origin, angles);

  if(!isDefined(var_9f3af0dcbb4169c)) {
    return;
  }

  var_9f3af0dcbb4169c.var_de80f1299517bfab = !isDefined(time_limit);
  var_9f3af0dcbb4169c.birthtime = gettime();
  var_9f3af0dcbb4169c.id = id;
  var_9f3af0dcbb4169c.var_51cf687c0934f7b3 = owner.var_d6894f01a36b4ff3.var_1a64d2d7d519d0d3;
  var_9f3af0dcbb4169c.var_7c62339f0c01aee5 = owner.var_d6894f01a36b4ff3.var_dde072974e37cc57;
  var_9f3af0dcbb4169c.var_82025186e58ebc40 = owner.var_d6894f01a36b4ff3.var_f77af132f1b66f99;
  var_9f3af0dcbb4169c.var_465d5e906a44f6b = owner.var_d6894f01a36b4ff3.var_d85e9f25ecea856c;
  var_9f3af0dcbb4169c.var_f170a3c818b65973 = owner.var_d6894f01a36b4ff3.var_d7a6efb158844ede;
  var_9f3af0dcbb4169c.radius = radius;
  var_9f3af0dcbb4169c.height = height;
  var_9f3af0dcbb4169c.team = owner.team;
  thread utility::function_51a662d7927dccc7(var_9f3af0dcbb4169c);
  callback::callback("zombie_frost_aoe_spawned", {
    #var_9f3af0dcbb4169c: var_9f3af0dcbb4169c
  });
  var_9f3af0dcbb4169c thread function_2c9657d3a96e95b1(owner, var_9f3af0dcbb4169c);
  var_9f3af0dcbb4169c utility::function_7c10ea82c1e305b8("base", "on");

  if(isDefined(time_limit)) {
    var_9f3af0dcbb4169c thread function_1d579489a84852bc(var_9f3af0dcbb4169c, owner, time_limit);
  }

  return var_9f3af0dcbb4169c;
}

function private function_1d579489a84852bc(var_9f3af0dcbb4169c, owner, time) {
  var_9f3af0dcbb4169c endon(#"death");
  wait time;

  if(isDefined(var_9f3af0dcbb4169c)) {
    thread function_453880b6fd7ef3d1(var_9f3af0dcbb4169c);
  }
}

function function_453880b6fd7ef3d1(var_9f3af0dcbb4169c) {
  var_9f3af0dcbb4169c utility::ent_flag_set("frost_aoe_despawn");

  if(var_9f3af0dcbb4169c getscriptableparthasstate("base", "off")) {
    var_9f3af0dcbb4169c endon(#"death");
    var_9f3af0dcbb4169c utility::function_7c10ea82c1e305b8("base", "off");
    wait 5;
  }

  if(isDefined(var_9f3af0dcbb4169c)) {
    var_9f3af0dcbb4169c freescriptable();
  }
}

function private function_2c9657d3a96e95b1(owner, var_9f3af0dcbb4169c) {
  var_9f3af0dcbb4169c endon(#"death");

  if(isDefined(owner)) {
    owner endon(#"death");
  }

  var_eba11105b2e7036c = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", owner.round_number ?? owner zombie_utils::function_4bf8f8029470b1a());
  target_radius = var_9f3af0dcbb4169c.radius;
  radius = 0;
  start_time = gettime();
  var_13ce4e051de46d67 = 1000;
  end_time = gettime() + var_13ce4e051de46d67;

  while(isDefined(var_9f3af0dcbb4169c) && !var_9f3af0dcbb4169c utility::ent_flag("frost_aoe_despawn")) {
    var_45549fd77a8228c8 = clamp(math::lerp_fraction(start_time, end_time, gettime()), 0, 1);
    radius = math::lerp(0, target_radius, var_45549fd77a8228c8);
    targets = getplayersandaiarrayinradius(var_9f3af0dcbb4169c.origin, radius);

    foreach(target in targets ?? []) {
      if(target.team == owner.team && !var_9f3af0dcbb4169c.var_9722f23c01877fa2) {
        continue;
      }

      if(target.subclass == owner.subclass) {
        continue;
      }

      if(abs(target.origin[2] - var_9f3af0dcbb4169c.origin[2]) > var_9f3af0dcbb4169c.height) {
        continue;
      }

      if(target utility::isusingremote()) {
        continue;
      }

      if(target.var_368ce8ea173e338d) {
        continue;
      }

      function_1938eb44cba64689(owner, target, var_eba11105b2e7036c, var_9f3af0dcbb4169c);
    }

    if(function_8352b95ef8d6412c()) {
      cylinder(var_9f3af0dcbb4169c.origin - (0, 0, var_9f3af0dcbb4169c.height), var_9f3af0dcbb4169c.origin + (0, 0, var_9f3af0dcbb4169c.height), radius, (0.2, 1, 0.2));

      if(var_9f3af0dcbb4169c.var_de80f1299517bfab) {
        print3d(var_9f3af0dcbb4169c.origin, "<dev string:x24>", (0.2, 1, 0.2));
      }
    }

    waitframe();
  }
}

function private function_5a8bdd90cb3da611(target) {
  return target utility::ent_flag("in_frost_aoe");
}

function private function_1938eb44cba64689(owner, target, var_eba11105b2e7036c, var_9f3af0dcbb4169c) {
  if(!target utility::ent_flag("in_frost_aoe")) {
    if(isPlayer(target)) {
      var_4885ec6aa42e2792 = istrue(target utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
      target utility::function_7c10ea82c1e305b8("phobos_frost_aoe", "on");

      if(isDefined(var_9f3af0dcbb4169c.var_51cf687c0934f7b3)) {
        pbgpostfxbundlestart(target, var_9f3af0dcbb4169c.var_51cf687c0934f7b3);
      }

      if(!(var_4885ec6aa42e2792 && target issprintsliding())) {
        target namespace_a9e1f27764c8fdfa::frost("zombie_frost_aoe", var_9f3af0dcbb4169c.var_f170a3c818b65973);
      }
    }

    target utility::ent_flag_set("in_frost_aoe");
    target thread function_4898920a3d35f489(var_9f3af0dcbb4169c);
  } else {
    target notify(#"reapply_frost_aoe");
  }

  target utility::delaythreadendon(level.framedurationseconds * 5, "reapply_frost_aoe", &utility::ent_flag_clear, "in_frost_aoe");

  if(!target utility::ent_flag("frost_aoe_damaged")) {
    target utility::ent_flag_set("frost_aoe_damaged");
    target thread utility::ent_flag_clear_delayed("frost_aoe_damaged", var_9f3af0dcbb4169c.var_7c62339f0c01aee5);

    if(isai(target)) {
      damage = int(var_eba11105b2e7036c * 0.05);
    } else {
      if(!isDefined(target.var_2a8afaf094b769b5)) {
        target.var_2a8afaf094b769b5 = 0;
      }

      if(!isDefined(target.var_92a4b65dfebb2341)) {
        target.var_92a4b65dfebb2341 = 0;
      }

      var_44295dcc0b7398bb = gettime() - target.var_2a8afaf094b769b5;

      if(var_44295dcc0b7398bb > utility::function_4b74c15943231980(var_9f3af0dcbb4169c.var_82025186e58ebc40) || target.inlaststand) {
        target.var_92a4b65dfebb2341 = gettime();
      }

      target.var_2a8afaf094b769b5 = gettime();
      var_df4e6eebe810b1ea = utility::function_6f5d2e1f1ff70482(gettime() - target.var_92a4b65dfebb2341);
      var_69bfe2e847e6040b = undefined;

      foreach(pair in var_9f3af0dcbb4169c.var_465d5e906a44f6b) {
        if(!isDefined(pair.var_a95ee436898b4a2f)) {
          pair.var_a95ee436898b4a2f = 0;
        }

        if(!isDefined(var_69bfe2e847e6040b) || pair.var_a95ee436898b4a2f < var_df4e6eebe810b1ea && pair.var_a95ee436898b4a2f > var_69bfe2e847e6040b.var_a95ee436898b4a2f) {
          var_69bfe2e847e6040b = pair;
        }
      }

      damage = var_69bfe2e847e6040b.damagetick;
    }

    var_e81103e2661fcffb = owner;

    if(!isalive(var_e81103e2661fcffb)) {
      if(!isDefined(var_9f3af0dcbb4169c.var_e81103e2661fcffb)) {
        var_9f3af0dcbb4169c.var_e81103e2661fcffb = utility::spawn_script_origin(var_9f3af0dcbb4169c.origin, var_9f3af0dcbb4169c.angles);
        assert(isDefined(var_9f3af0dcbb4169c.var_e81103e2661fcffb));
        var_9f3af0dcbb4169c thread utility::delete_on_death(var_9f3af0dcbb4169c.var_e81103e2661fcffb);
        var_9f3af0dcbb4169c.var_e81103e2661fcffb.team = var_9f3af0dcbb4169c.team;
      }

      var_e81103e2661fcffb = var_9f3af0dcbb4169c.var_e81103e2661fcffb;
    }

    var_9f3af0dcbb4169c.team = utility::get_enemy_team(target.team);
    var_4885ec6aa42e2792 = 0;

    if(isPlayer(target)) {
      var_4885ec6aa42e2792 = istrue(target utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
    }

    var_dd1609612609230e = var_4885ec6aa42e2792 && target issprintsliding();
    target dodamage(damage, var_9f3af0dcbb4169c.origin, var_e81103e2661fcffb, var_9f3af0dcbb4169c, "MOD_ELEMENTAL_COLD", isalive(owner) ? owner.grenadeweapon : undefined, "none", undefined, 1073807360);
  }
}

function private function_4898920a3d35f489(var_9f3af0dcbb4169c) {
  self endon(#"death");
  thread function_4b80b0cdbd1ae46a();

  while(utility::ent_flag("in_frost_aoe")) {
    utility::function_adae3a467e19ce3("in_frost_aoe");
    waitframe();
    waittillframeend();
  }

  if(isPlayer(self)) {
    namespace_a9e1f27764c8fdfa::function_469529075965d8a7("zombie_frost_aoe");
  }

  self notify(#"hash_1d6ce40bc5719736");
}

function private function_4b80b0cdbd1ae46a() {
  self endon(#"disconnect");
  self endon(#"hash_1d6ce40bc5719736");
  self waittill(#"death");

  if(isPlayer(self)) {
    namespace_a9e1f27764c8fdfa::function_469529075965d8a7("zombie_frost_aoe");
  }
}

function private function_8352b95ef8d6412c() {
  return getdvarint(@ "zombie_frost_aoe", 0) > 0;
}

# /