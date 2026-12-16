/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_174bf8913e95b2a1.gsc
**********************************************/

#using script_734dce84c468439b;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace namespace_cf82be547ef2f4f6;

function function_431f880b3bd252a2(equipment_ref) {
  bundle = equipment_mp::function_c90a9aa89b223dd7(equipment_ref);
  return isDefined(bundle);
}

function function_985cc981faf48b19(equipment_ref, location, attacker, var_523de7bd94592442 = 0.5) {
  level endon(#"game_ended");
  attacker endon(#"death_or_disconnect");
  bundle = equipment_mp::function_c90a9aa89b223dd7(equipment_ref);
  var_63a718d91714219d = autotests::function_36ed835262a19e53((bundle ? "Succeeded: " : "Failed: ") + "No valid bundle found for equipment ref: " + equipment_ref, bundle, "scripts/autotests/mp/autotests_utility_equipment.gsc", 37);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53((bundle.useweapon ? "Succeeded: " : "Failed: ") + "No valid useWeapon found for equipment ref: " + equipment_ref, bundle.useweapon, "scripts/autotests/mp/autotests_utility_equipment.gsc", 39);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  currentweapon = makeweapon(bundle.useweapon);
  var_63a718d91714219d = autotests::function_36ed835262a19e53((currentweapon ? "Succeeded: " : "Failed: ") + "Could not MakeWeapon for equipment ref: " + equipment_ref, currentweapon, "scripts/autotests/mp/autotests_utility_equipment.gsc", 43);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  grenade = attacker weapon::_launchgrenade(currentweapon.basename, location, (0, 0, 0));
  var_63a718d91714219d = autotests::function_36ed835262a19e53((grenade ? "Succeeded: " : "Failed: ") + "Could not launch grenade for equipment ref: " + equipment_ref, grenade, "scripts/autotests/mp/autotests_utility_equipment.gsc", 47);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  attacker weapons::grenadeinitialize(grenade, currentweapon, 0, attacker);
  attacker weapons::grenadeused(grenade);
  fuse_time = getgrenadefusetime(grenade.weapon_object);
  wait fuse_time * 0.001 + var_523de7bd94592442;
}

function function_d7fbf95af74b10e9(var_edcd564c889c9c58) {
  var_546c558fca86f4fe = [];

  foreach(equipment in level.equipment.table) {
    if(equipment.ref == "none") {
      continue;
    }

    if(!autotests_utility::function_16e4b52e47772eb5(equipment.bundle, var_edcd564c889c9c58)) {
      continue;
    }

    if(equipment.bundle.uislot == 1 || equipment.bundle.uislot == 2) {
      var_546c558fca86f4fe[var_546c558fca86f4fe.size] = equipment;
    }
  }

  return var_546c558fca86f4fe;
}