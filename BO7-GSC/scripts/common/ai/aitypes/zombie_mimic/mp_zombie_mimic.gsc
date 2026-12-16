/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mimic\mp_zombie_mimic.gsc
**********************************************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_prop_spawn.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_3dbdcc9d4b222028;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_559af509a83b6172)) {
    return;
  }

  level.var_559af509a83b6172 = 1;
  level thread namespace_a3764ff99ce0cd56::function_de819190b982b94e();
  level.var_29b254229e44041c = "mimicproplist:jup_mimic_prop_list_default";
  namespace_a3764ff99ce0cd56::function_e38030e0f56f312b(1, &namespace_a3764ff99ce0cd56::function_931cd02a834f49f7, &function_38ee6a14779dd269);

  if(!isDefined(level.var_35b49e9ab3037480)) {
    aitypes = agent_utils::function_a1bcd6f672257d86("zombie_mimic");
    level.var_35b49e9ab3037480 = utility::array_random(aitypes);
  }

  level callback::add("mimic_spawned", &function_6d7e0baa4663e4b);
  level callback::add("on_entity_hidden_in_prop", &function_e6e4d173c6451de8);
}

function private function_6d7e0baa4663e4b(params) {
  weapon::registerkillstreakweaponmap("zombie_mimic", self.grenadeweapon.basename);
}

function private function_38ee6a14779dd269(var_59c5d992491bc5c4) {
  if(var_59c5d992491bc5c4.interact ishintinoperable() || !var_59c5d992491bc5c4.interact function_45c212dce7227aa7() || !var_59c5d992491bc5c4.interact isusable()) {
    return false;
  }

  if(var_59c5d992491bc5c4.interact isscriptable() && var_59c5d992491bc5c4.interact getscriptablehaspart("base") && var_59c5d992491bc5c4.interact getscriptablepartstate("base") == "power_off") {
    return false;
  }

  return true;
}

function private function_e6e4d173c6451de8(params) {
  level endon(#"game_ended");
  self notify(#"hash_680d8f6a58819720");
  self endon(#"hash_680d8f6a58819720");
  var_82209d06b3fad29d = self.var_82209d06b3fad29d;
  self waittill(#"death", killer, meansofdeath);

  if(meansofdeath != "MOD_DESPAWN") {
    return;
  }

  if(!isarray(var_82209d06b3fad29d)) {
    return;
  }

  foreach(prop in var_82209d06b3fad29d) {
    if(!isDefined(prop)) {
      continue;
    }

    if(isDefined(prop.var_8aa77779eb1a5e0b)) {
      [[prop.var_8aa77779eb1a5e0b]]();
    }

    level thread namespace_a3764ff99ce0cd56::function_c727c09ec08aed83(prop);
  }
}