/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fe9d79f45d5b5ce.gsc
*********************************************/

#using script_400030cfadc03f31;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace airdrop_multiple_mp;

function airdrop_multiple_init() {
  killstreaks::registerkillstreak("airdrop_multiple", &airdrop::tryuseairdropmarkerfromstruct);
  utility::registersharedfunc(#"airdrop_multiple", #"monitordamage", &airdrop_multiple_monitordamage);
}

function airdrop_multiple_monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken) {
  damage::monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken);
}