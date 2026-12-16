/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\hover_jet_mp.gsc
***************************************************/

#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\mp\killstreaks\hover_jet;
#using scripts\mp\killstreaks\killstreaks;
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