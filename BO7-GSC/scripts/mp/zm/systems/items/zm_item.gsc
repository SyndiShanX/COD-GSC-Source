/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\items\zm_item.gsc
***************************************************/

#using script_1ade2fa7cae9593d;
#using scripts\mp\zm\systems\items\zm_item_armor.gsc;
#using scripts\mp\zm\systems\items\zm_item_perk.gsc;
#using scripts\mp\zm\systems\items\zm_item_ammo.gsc;
#using scripts\mp\zm\systems\items\zm_item_currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\omnvar_utility;
#using scripts\common\utility;

#namespace namespace_c1746ced58d135d7;

function function_970b74565837c2a7() {
  level.var_4b952efbd94b6032 = &namespace_7f8334b5f4a2e36::function_5799dc3336ba7d41;
  level.var_820a394c85bc5b35 = &namespace_d6096a6db923f0c3::function_8f66f3d6c219c850;
  level.var_22064d9de4434e37 = &namespace_ce0d1389bbef234f::function_cbcd7e6da76a5262;
  level.var_d290474db0c22fc4 = &namespace_ad7ab9bb7572fe2c::function_25345dc374999c2b;
  callback::add("lootcache_looted", &function_17ec67ddca962aaf);
  level.var_5c489f2dd81149e9 = 1;
}

function function_17ec67ddca962aaf(params) {
  var_5bbef368f279847b = 0;
  i = 0;

  while(i < params.items.size) {
    item = params.items[i];
    typename = loot::function_52cf8374c44a4ff5(item.lootid);

    if(typename == "weapon" && isDefined(item.weapondata)) {
      if(var_5bbef368f279847b >= 4) {
        assertmsg("<dev string:x24>" + 4 + "<dev string:x2a>");
        break;
      }

      params.player omnvar_utility::setcachedclientomnvar("ui_zm_loot_container_index_" + var_5bbef368f279847b, i);
      params.player omnvar_utility::setcachedclientomnvar("ui_zm_loot_container_rarity_" + var_5bbef368f279847b, item.weapondata.rarity ?? 0);
      params.player omnvar_utility::setcachedclientomnvar("ui_zm_loot_container_pap_" + var_5bbef368f279847b, item.weapondata.paplv ?? 0);
      params.player omnvar_utility::setcachedclientomnvar("ui_zm_loot_container_ammomod_" + var_5bbef368f279847b, utility::callsharedfunc(#"ammo_mod", #"hash_ddbe3f904027bd04", item.weapondata.ammomod) ?? 0);
      var_5bbef368f279847b += 1;
    }

    i += 1;
  }

  i = var_5bbef368f279847b;

  while(i < 4) {
    params.player omnvar_utility::setcachedclientomnvar("ui_zm_loot_container_index_" + i, -1);
    i += 1;
  }
}