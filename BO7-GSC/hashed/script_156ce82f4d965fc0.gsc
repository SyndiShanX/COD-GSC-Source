/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_156ce82f4d965fc0.gsc
**********************************************/

#using scripts\mp\common\equipment\molotov.gsc;
#using script_50689c1d9e3ef00a;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;
#using scripts\mp\damage;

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