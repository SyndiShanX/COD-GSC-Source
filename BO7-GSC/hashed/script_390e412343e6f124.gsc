/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_390e412343e6f124.gsc
**********************************************/

#using script_5b77eb93d54c2f86;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\mp\sentientpoolmanager;

#namespace hover_jet_mp;

function init() {
  killstreaks::registerkillstreak("hover_jet", &hover_jet::tryusehoverjetfromstruct);
  utility::registersharedfunc("hover_jet", #"set_vehicle_hit_damage_data", &function_6391e1672631fc73);
  utility::registersharedfunc("hover_jet", #"registersentient", &hover_jet_registersentient);
}

function function_6391e1672631fc73(ref, hitstokill) {
  vehicle_damage::set_vehicle_hit_damage_data(ref, hitstokill);
}

function hover_jet_registersentient(threatbiasgroup, var_7abeff39c291fc41) {
  sentientpoolmanager::registersentient(threatbiasgroup, var_7abeff39c291fc41);
}