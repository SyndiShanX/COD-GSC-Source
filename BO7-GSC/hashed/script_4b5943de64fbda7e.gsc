/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b5943de64fbda7e.gsc
**********************************************/

#using script_4554e7b8c031a3cd;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\status_effects\effect_burn;
#using scripts\mp\equipment;

#namespace inc_fire;

function function_12dab5c7caaa6916() {
  level.var_e6b433d369a28e84 = 0;
  var_3040f602f7ddc2a3 = equipment_mp::getequipmentbundlefromweaponname("inc_fire_mp");

  if(isDefined(var_3040f602f7ddc2a3)) {
    level.var_e6b433d369a28e84 = var_3040f602f7ddc2a3.var_9e3b922bb62e0062 ?? 0;
  }

  var_6b01c397a68f394c = getdvarint(@ "hash_d94cba8f8128ba00", -1);

  if(var_6b01c397a68f394c >= 0) {
    level.var_e6b433d369a28e84 = var_6b01c397a68f394c;
  }

  level.equipment.callbacks["equip_inc_fire"]["onFired"] = &onequipmentfired;
}

function function_ef1f2fa6abd3861c(objweapon) {
  self endon(#"disconnect");
  self endon(#"hash_b6841f9091c69534");
  wait level.var_e6b433d369a28e84;
  params = spawnStruct();
  params.player = self;
  params.var_3fe851857c1cc652 = "fire";
  callback::callback("on_inc_used", params);
  self.var_1c26b5220bcce76 = 1;
  var_6f5c0bece5deb66e = function_e641b1ead55d1b6b(1);

  if(var_6f5c0bece5deb66e.size < 12) {
    var_c800dabf9c5f8c05 = var_6f5c0bece5deb66e.size;
  } else {
    var_c800dabf9c5f8c05 = 12;
  }

  for(i = 0; i < var_c800dabf9c5f8c05; i++) {
    if(isalive(var_6f5c0bece5deb66e[i])) {
      var_6f5c0bece5deb66e[i] thread function_737f1dcbbd4693c4(self, objweapon);
      waitframe();
    }
  }

  childthread function_ad26b9a2c54ea2ec();
  return true;
}

function function_737f1dcbbd4693c4(player, objweapon) {
  self endon(#"death");

  if(self.subclass == "zombie_special") {
    n_damage = int(self.maxhealth * 0.02);
  } else if(self.subclass == "zombie_elite") {
    n_damage = int(self.maxhealth * 0.01);
  } else {
    n_damage = int(self.maxhealth * 0.25);
  }

  thread effect_burn::burn(8, 0, 1, player, undefined, undefined, undefined, "fire");
  thread function_520da0d9a93bd10(8, n_damage, 1, player, objweapon);
}

function function_520da0d9a93bd10(var_dc58879cfee40e71, n_damage, var_f3f58290156b52c, player, objweapon) {
  self endon(#"death");

  while(true) {
    self dodamage(n_damage, self.origin, player, undefined, "MOD_FIRE", objweapon);
    wait var_f3f58290156b52c;
  }
}

function function_e641b1ead55d1b6b(var_785b9da2e4305e41) {
  var_a7d1d717be62a064 = getaiarrayinradius(self.origin, 550);
  var_317a1fff030a6aa1 = [];

  foreach(ai in var_a7d1d717be62a064) {
    if(ai.aicategory == "boss") {
      continue;
    }

    if(!isalive(ai)) {
      continue;
    }

    if(ai.team == self.team) {
      continue;
    }

    var_7440616cd1406a8e = ai gettagorigin("j_spine4");

    if(!isDefined(var_7440616cd1406a8e)) {
      continue;
    }

    if(math::point_in_fov(var_7440616cd1406a8e, cos(35)) && ai.aicategory != "boss") {
      var_317a1fff030a6aa1[var_317a1fff030a6aa1.size] = ai;
      continue;
    }

    if(namespace_23f524c1fb785161::function_5bf510005480ab04(ai.origin, 0.6) || namespace_23f524c1fb785161::function_5bf510005480ab04(ai getcentroid(), 0.6) || namespace_23f524c1fb785161::function_5bf510005480ab04(ai.origin + (0, 0, 72), 0.6)) {
      var_317a1fff030a6aa1[var_317a1fff030a6aa1.size] = ai;
    }
  }

  if(var_785b9da2e4305e41) {
    var_317a1fff030a6aa1 = sortbydistance(var_317a1fff030a6aa1, self.origin);
  }

  return var_317a1fff030a6aa1;
}

function function_b48feb84384eb6f7() {
  if(self.var_1c26b5220bcce76) {
    self notify(#"hash_b6841f9091c69534");
    self.var_1c26b5220bcce76 = undefined;
  }
}

function onequipmenttaken(equipmentref, slot) {
  function_b48feb84384eb6f7();
}

function onequipmentfired(equipmentref, slot, objweapon) {
  function_5028271091976d72(objweapon);

  if(self isthrowingbackgrenade()) {
    self function_4bdf2fa26c2d815d();

    if(isDefined(objweapon)) {
      ammo = self getweaponammoclip(objweapon);
      newammo = int(max(ammo - 1, 0));
      self setweaponammoclip(objweapon, newammo);
    }
  }

  function_ef1f2fa6abd3861c(objweapon);
}

function function_ad26b9a2c54ea2ec() {
  self notify(#"hash_141d2842c4ca79d5");
  self endon(#"hash_141d2842c4ca79d5");
  level waittill(#"game_ended");
  thread function_b48feb84384eb6f7();
}

function function_5028271091976d72(objweapon) {
  var_3040f602f7ddc2a3 = equipment_mp::getequipmentbundlefromweaponname(objweapon.basename);

  if(isDefined(var_3040f602f7ddc2a3) && isDefined(var_3040f602f7ddc2a3.var_4d1dc4756b926596) && var_3040f602f7ddc2a3.var_31864f46b4509cd9) {
    pbgpostfxbundlestart(self, var_3040f602f7ddc2a3.var_4d1dc4756b926596);
  }
}