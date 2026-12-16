/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_748681890847053f.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_7c44650afd0d3cbc;

function private autoexec __init__system__() {
  system::register(#"hash_7738d563789b6b77", undefined, &function_36110f4dff606a6f, undefined);
}

function function_36110f4dff606a6f() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add(#"grenade_fire", &function_cadf2d49d2505379);
  callback::add(#"hash_91e20fc675ced952", &function_ed0d022be49e35b1);
  callback::add("zm_packed_weapon_non_augment", &function_6aa78523c1e4e229);
}

function function_288f120db5b6defb(params) {}

function function_9e09844df6bf44c7(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"z_mod_pack_mule")) {
    primary_weapons = self getweaponslistprimaries();

    foreach(weapon in primary_weapons) {
      var_e8bf1fc3923add59 = self getweaponammostock(weapon);
      max_stock_ammo = utility::get_max_stock_ammo(weapon, 0);

      if(var_e8bf1fc3923add59 > max_stock_ammo) {
        self setweaponammostock(weapon, max_stock_ammo);
      }
    }
  }
}

function function_ed0d022be49e35b1(params) {
  params.var_a9f9aee762e9e903 = 1;
  function_cadf2d49d2505379(params);
}

function function_cadf2d49d2505379(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_free_throw")) {
    if(isDefined(params.grenade.equipmentref) || params.var_a9f9aee762e9e903) {
      percentchance = level.zombie_augments[#"z_mod_free_throw"].var_bdac387423954252 ?? 0.25;
      percentchance *= 100;
      ref = params.grenade.equipmentref;

      if(params.var_a9f9aee762e9e903) {
        params.grenade = {};
        ref = "equip_adrenaline";
      }

      if(ref != "equip_combataxe") {
        if(utility::percent_chance(percentchance)) {
          println("<dev string:x24>");
          params.grenade.var_86a92c8c1a46b058 = 1;
          equipment_mp::incrementequipmentammo(ref);
        }
      }
    }
  }
}

function private function_9dc60f118603d711(weapon) {
  self endon(#"death_or_disconnect");

  while(!self hasweapon(weapon) || self isswitchingweapon()) {
    waitframe();
  }
}

function function_6aa78523c1e4e229(params) {
  self endon(#"death_or_disconnect");
  var_a75ddc371981ddbe = params.var_101633ed971732ba;

  if(isDefined(var_a75ddc371981ddbe)) {
    function_9dc60f118603d711(var_a75ddc371981ddbe);
    waitframe();
  } else {
    return;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_multi_pack") && !level.var_d387a7914df3c24a.var_63da2ef147f344a4) {
    if(!isDefined(self.var_d5e9cda5ffc651c5)) {
      self.var_d5e9cda5ffc651c5 = 0;
    }

    percentchance = level.zombie_augments[#"z_mod_multi_pack"].var_8c228a1f06f37e98 ?? 0.25;
    percentchance *= 100;
    var_a4ad20290b0c2922 = self.var_d5e9cda5ffc651c5 * 25;
    percentchance += var_a4ad20290b0c2922;
    percentchance = clamp(percentchance, 0, 100);

    if(utility::percent_chance(percentchance)) {
      self.var_d5e9cda5ffc651c5 = 0;
      primaries = self getweaponslistprimaries();
      var_dc69483a8a00cde9 = utility::callsharedfunc(#"zombie", #"get_pap_level", var_a75ddc371981ddbe);
      var_cda00b399594f298 = primaries;

      foreach(weapon in primaries) {
        if(weapon == var_a75ddc371981ddbe) {
          var_cda00b399594f298 = arrayremove(var_cda00b399594f298, weapon);
        }
      }

      var_b371ef2bbc8d8a50 = [];

      foreach(weapon in var_cda00b399594f298) {
        if(utility::callsharedfunc(#"pack_a_punch", #"can_pap", weapon)) {
          var_7b7b33469c0aed47 = utility::callsharedfunc(#"zombie", #"get_pap_level", weapon);

          if(var_7b7b33469c0aed47 < var_dc69483a8a00cde9) {
            var_b371ef2bbc8d8a50[var_b371ef2bbc8d8a50.size] = weapon;
          }
        }
      }

      if(var_b371ef2bbc8d8a50.size > 0) {
        weaponindex = randomintrange(0, var_b371ef2bbc8d8a50.size);
        var_5a4589b715ea817e = var_b371ef2bbc8d8a50[weaponindex];
        var_335a2c9416f829af = utility::callsharedfunc(#"zombie", #"get_pap_level", var_5a4589b715ea817e);

        if(isDefined(var_5a4589b715ea817e)) {
          utility::callsharedfunc(#"pack_a_punch", #"pap_weapon", var_5a4589b715ea817e, var_335a2c9416f829af, undefined, undefined, undefined, 0, 1, var_dc69483a8a00cde9);
        }
      }

      return;
    }

    self.var_d5e9cda5ffc651c5++;
  }
}