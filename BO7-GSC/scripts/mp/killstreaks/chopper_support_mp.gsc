/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\chopper_support_mp.gsc
*********************************************************/

#using scripts\mp\killstreaks\chopper_support.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\mp\killstreaks\killstreaks;

#namespace chopper_support_mp;

function init() {
  bundle = level.streakglobals.streakbundles["airdrop_escort"];

  if(isDefined(bundle) && isDefined(bundle.var_442269833ef7493a)) {
    killstreaks::registerkillstreakdamagedealingweapon("airdrop_escort", bundle.var_442269833ef7493a, #"large");
  }

  killstreaks::registerkillstreak("chopper_support", &chopper_support::tryusechoppersupportfromstruct);
  utility::registersharedfunc(#"chopper_support", #"set_vehicle_hit_damage_data", &chopper_support_set_vehicle_hit_damage_data);
}

function chopper_support_set_vehicle_hit_damage_data(ref, hitstokill) {
  vehicle_damage::set_vehicle_hit_damage_data(ref, hitstokill);
}