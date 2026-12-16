/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\airdrop_multiple_mp.gsc
**********************************************************/

#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\killstreaks\killstreaks;

#namespace airdrop_multiple_mp;

function airdrop_multiple_init() {
  killstreaks::registerkillstreak("airdrop_multiple", &airdrop::tryuseairdropmarkerfromstruct);
  utility::registersharedfunc(#"airdrop_multiple", #"monitordamage", &airdrop_multiple_monitordamage);
}

function airdrop_multiple_monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken) {
  damage::monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken);
}