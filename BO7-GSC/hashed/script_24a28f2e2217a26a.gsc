/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24a28f2e2217a26a.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace specialty_armor_salvaging;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"player_death", &onplayerdeath);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_armor_salvaging", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {}

function function_eff5d9a49fdbc5cd() {}

function onplayerdeath(params) {
  player = params.attacker;

  if(!isDefined(player.perks["specialty_armor_salvaging"])) {
    return;
  }

  player namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_armor_salvaging");
}