/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b57cd46f8d6def5.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_c6548bbb40039850;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_392a02d2215c3496);
  system::function_eca4bddb3f37e51b();
  utility::registersharedfunc(#"hash_5bf8a33fe38b663d", #"hash_30545f2ddec3de8e", &function_1d42a93c0fe32d35);
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"lightray_big_game", "lightmend_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"lightray_dual_action", "lightmend_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"lightray_booster_shot", "lightmend_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"shatterblast_big_game", "shatterblast_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"shatterblast_blast_chain", "shatterblast_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"shatterblast_blast_shield", "shatterblast_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"brainrot_big_game", "brainrot_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"brainrot_bloat", "brainrot_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"brainrot_plague", "brainrot_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"cryofreeze_big_game", "cryofreeze_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"cryofreeze_ice_cloud", "cryofreeze_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"cryofreeze_aoe_proc", "cryofreeze_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"shadowvortex_big_game", "shadowvortex_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"shadowvortex_topple_danger", "shadowvortex_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"shadowvortex_blackhole", "shadowvortex_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"napalmburst_big_game", "napalmburst_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"napalmburst_petrol", "napalmburst_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"napalmburst_pyro", "napalmburst_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"deadwire_big_game", "deadwire_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"deadwire_chain_lightning", "deadwire_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"deadwire_lightning_strike", "deadwire_exotic_mod_3");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"fw_big_game", "fw_exotic_mod_1");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"fw_fire_wheel", "fw_exotic_mod_2");
  utility::callsharedfunc(#"zombie", #"hash_5ce026fb7bbda595", #"fw_farfalle", "fw_exotic_mod_3");
}

function function_392a02d2215c3496(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("lightmend_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("lightmend_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("lightmend_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("shatterblast_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("shatterblast_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("shatterblast_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("brainrot_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("brainrot_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("brainrot_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("cryofreeze_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("cryofreeze_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("cryofreeze_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("shadowvortex_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("shadowvortex_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("shadowvortex_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("napalmburst_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("napalmburst_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("napalmburst_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("deadwire_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("deadwire_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("deadwire_exotic_mod_3");
    level[[params.var_bf34439fc0ca3cec]]("fw_exotic_mod_1");
    level[[params.var_bf34439fc0ca3cec]]("fw_exotic_mod_2");
    level[[params.var_bf34439fc0ca3cec]]("fw_exotic_mod_3");
  }
}

function function_1d42a93c0fe32d35() {
  var_56af95c2bb8c7c4e = level.var_bb86f77304f193c4;
  var_8091617738070ebb = var_56af95c2bb8c7c4e.zombie_augments;

  foreach(var_358c2e9b08399e08 in var_8091617738070ebb) {
    if(var_358c2e9b08399e08.augmentbundle) {
      var_70e5342442c350 = getscriptbundle(var_358c2e9b08399e08.augmentbundle);
      utility::callsharedfunc(#"zombie", #"hash_d99535fac86238ac", var_70e5342442c350.augmentname, 1);
    }
  }
}