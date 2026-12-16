/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61e9127abbb5a38.gsc
*********************************************/

#using script_2d9d24f7c63ac143;
#using script_b7a9ce0a2282b79;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\weapon;
#using scripts\mp\utility\weapon_utility;
#using scripts\mp\vehicles\vehicle_occupancy_mp;

#namespace namespace_cddb6b2963e32c9;

function function_faff2840425790a8(params) {
  utility::registersharedfunc(#"vehicle_occupancy", #"takeriotshield", &function_3582bd0ee0ca9a);
  utility::registersharedfunc(#"vehicle_occupancy", #"giveriotshield", &function_1080dd3d44909748);
}

function function_3582bd0ee0ca9a(player, vehicle, newseatid) {
  riotshieldweapon = undefined;
  riotshieldiscurrentprimary = undefined;
  var_cd7bb6f332ee144e = undefined;
  primaryweapons = player getweaponslistprimaries();

  foreach(weapon in primaryweapons) {
    if(isnullweapon(weapon)) {
      continue;
    }

    if(weapon_utility::isriotshield(weapon)) {
      assert(!isDefined(riotshieldweapon), "<dev string:x24>");
      riotshieldweapon = weapon;

      if(issameweapon(riotshieldweapon, player getcurrentprimaryweapon())) {
        riotshieldiscurrentprimary = 1;
      }

      continue;
    }

    if(!isDefined(var_cd7bb6f332ee144e) && !weapon::ismeleeoverrideweapon(weapon) && !weapon::isunderwaterweapon(weapon) && !weapon::isclimbweapon(weapon)) {
      noaltweapon = weapon getnoaltweapon();

      if(noaltweapon.inventorytype != "primary") {
        continue;
      }

      var_cd7bb6f332ee144e = weapon;
    }
  }

  if(!isDefined(riotshieldweapon) && namespace_b89e5a196c93a093::isbackpackinventoryenabled() && namespace_b89e5a196c93a093::function_787d2ebb0cc2e86f(player)) {
    var_4ca7d90975eacf7f = namespace_b89e5a196c93a093::function_3b4976a12ea5037b(player);

    if(isDefined(var_4ca7d90975eacf7f) && weapon_utility::isriotshield(var_4ca7d90975eacf7f)) {
      riotshieldweapon = var_4ca7d90975eacf7f;
    }
  }

  weaponindex = 0;

  if(isDefined(riotshieldweapon)) {
    if(namespace_b89e5a196c93a093::isbackpackinventoryenabled()) {
      for(i = 0; i < 3; i++) {
        weapontocheck = br_pickups::function_5ef22d170cdde55e(player, i);

        if(weapontocheck == riotshieldweapon) {
          weaponindex = i;

          if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
            weaponmetadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(player, i);
            player.var_35b1b399022505ec = weaponmetadata;
          }

          break;
        }
      }
    }

    if(weaponindex == 2) {
      namespace_b89e5a196c93a093::function_f7c0ab39bb3170f(player);
    } else {
      player br_pickups::function_7cb2e2086cfb9b78(riotshieldweapon);
    }

    player.riotshieldtaken = riotshieldweapon;
    player.riotshieldiscurrentprimary = riotshieldiscurrentprimary;

    if(riotshieldiscurrentprimary) {
      vehicle_occupancy_mp::vehicle_occupancy_mp_updateriotshield(player, vehicle, newseatid);
    }

    assert(isDefined(var_cd7bb6f332ee144e), "<dev string:x76>");
    player class::riotshieldonweaponchange(var_cd7bb6f332ee144e);
    player notify(#"hash_bf31e449aff1066f");
    player endon(#"hash_bf31e449aff1066f");
    player childthread inventory_utility::forcevalidweapon(var_cd7bb6f332ee144e);
  }
}

function function_1080dd3d44909748(player, fromdeath, fromlaststand) {
  if(isDefined(player.riotshieldtaken)) {
    if(!fromdeath) {
      player item_weapon::function_96add18b226ff731(player.riotshieldtaken, 1);
      player class::trackriotshield_tryreset();

      if(player.riotshieldiscurrentprimary) {
        player notify(#"hash_bf31e449aff1066f");
        player endon(#"hash_bf31e449aff1066f");

        if(!fromlaststand) {
          player childthread inventory_utility::_switchtoweaponimmediate(player.riotshieldtaken);
        }
      }
    }

    player.riotshieldtaken = undefined;
    player.riotshieldiscurrentprimary = undefined;
    player notify(#"hash_bf31e449aff1066f");
  }
}