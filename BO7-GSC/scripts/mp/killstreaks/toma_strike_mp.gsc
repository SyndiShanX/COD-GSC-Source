/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\toma_strike_mp.gsc
*****************************************************/

#using scripts\common\utility;
#using scripts\killstreaks\toma_strike;
#using scripts\mp\damage;
#using scripts\mp\equipment\molotov;
#using scripts\mp\killstreaks\killstreaks;

#namespace toma_strike_mp;

function init() {
  killstreaks::registerkillstreak("toma_strike", &toma_strike::tryusetomastrikefromstruct);
  utility::registersharedfunc(#"toma_strike", #"monitordamage", &toma_strike_monitordamage);
  utility::registersharedfunc(#"toma_strike", #"molotov_branch_draw_hits", &toma_strike_molotov_branch_draw_hits);
  bundle = level.streakglobals.streakbundles["toma_strike"];

  if(isDefined(bundle) && isDefined(bundle.toma_weapon_name)) {
    killstreaks::registerkillstreakdamagedealingweapon("toma_strike", bundle.toma_weapon_name, #"medium");
  }

  if(isDefined(bundle) && isDefined(bundle.deployweaponname)) {
    killstreaks::registerkillstreakdamagedealingweapon("toma_strike", bundle.deployweaponname, #"donotregister");
  }
}

function toma_strike_monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken) {
  damage::monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken);
}

function toma_strike_molotov_branch_draw_hits() {
  thread molotov::molotov_branch_draw_hits();
}