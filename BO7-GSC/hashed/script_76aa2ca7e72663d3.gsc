/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76aa2ca7e72663d3.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace thermal_phone;

function autoexec function_d6decc0e8c3bdd82() {
  utility::flag_wait("equipment_initialized");
  weapons::registerusedcallback("thermal_phone", &function_98141220117b3505);
  equipment_mp::registercallback("equip_thermal_phone", "onGive", &function_7bac2648cb29b9e8);
  equipment_mp::registercallback("equip_thermal_phone", "onTake", &function_5062ba7ecb06cba);
}

function function_7bac2648cb29b9e8(equipmentref, equipmentslot, variantid, attachments) {
  thread function_78ffc4ae39dad71f();
}

function function_78ffc4ae39dad71f() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_36f96745a5a326f");

  while(true) {
    self waittill(#"grenade_pullback", objweapon);

    if(isDefined(objweapon) && objweapon.basename == "thermal_phone_mp") {
      if(isDefined(level.var_4688b1285d55928d)) {
        [[level.var_4688b1285d55928d]](self);
      }
    }
  }
}

function function_5062ba7ecb06cba(equipmentref, equipmentslot) {
  self notify(#"hash_36f96745a5a326f");
}

function function_98141220117b3505(grenade) {
  if(isDefined(grenade)) {
    grenade delete();
  }

  if(isDefined(level.var_740c96c54309c349)) {
    [[level.var_740c96c54309c349]](self);
  }

  self notify(#"hash_3f0f3a901d836d86");
}