/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\airstrike_mp.gsc
***************************************************/

#using scripts\mp\killstreaks\airstrike.gsc;
#using scripts\common\utility;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\mapselect;
#using scripts\mp\spawnlogic;
#using scripts\mp\utility\weapon_utility;

#namespace airstrike_mp;

function init() {
  utility::registersharedfunc(#"airstrike", #"airstrike_params", &init_airstrike_params);
  utility::registersharedfunc(#"airstrike", #"getselectmappoint", &airstrike_getmapselectpoint);
  utility::registersharedfunc(#"airstrike", #"hash_bc456c37cf700436", &airstrike_startmapselectsequence);
  utility::registersharedfunc(#"airstrike", #"addspawninfluencer", &airstrike_addspawninfluencer);
}

function init_airstrike_params() {
  level endon(#"game_ended");

  if(!level.var_efe904b9522300b6) {
    level waittill(#"hash_64c4c3e529bcdb13");
  }

  level.airstrikesettings = [];
  streakbundles = level.streakglobals.streakbundles;
  bundle = streakbundles["precision_airstrike"];

  if(!level.var_80c8fcefb5ff5fe7 || bundle) {
    killstreaks::registerkillstreak("precision_airstrike", &airstrike::tryuseairstrikefromstruct);
    level.airstrikesettings["precision_airstrike"] = {
      #deployweaponobj: weapon_utility::function_d2c8356dc369d9ce(bundle.deployweaponname ?? "iw9_spotter_scope_mp"), #var_a9893cd64762fe63: "ks_airstrike_mp", #modelbase: "veh8_mil_air_alfa10", #streakname: "precision_airstrike"};
  }

  bundle = streakbundles["show_force"];

  if(!level.var_80c8fcefb5ff5fe7 || bundle) {
    level.airstrikesettings["show_force"] = {
      #deployweaponobj: weapon_utility::function_d2c8356dc369d9ce(bundle.deployweaponname ?? "iw9_spotter_scope_mp"), #var_a9893cd64762fe63: "ks_airstrike_mp", #modelbase: "veh8_mil_air_alfa10", #streakname: "show_force"};
  }

  bundle = streakbundles["napalm_strike"];

  if(!level.var_80c8fcefb5ff5fe7 || bundle) {
    level.airstrikesettings["napalm_strike"] = {
      #deployweaponobj: weapon_utility::function_d2c8356dc369d9ce(bundle.deployweaponname ?? "iw9_spotter_scope_mp"), #var_a9893cd64762fe63: "ks_airstrike_mp", #modelbase: "veh8_mil_air_alfa10", #streakname: "napalm_strike"};
  }

  bundle = streakbundles["multi_airstrike"];

  if(!level.var_80c8fcefb5ff5fe7 || bundle) {
    killstreaks::registerkillstreak("multi_airstrike", &airstrike::tryuseairstrikefromstruct);
    level.airstrikesettings["multi_airstrike"] = {
      #deployweaponobj: makeweapon(bundle.deployweaponname ?? mapselect::mapselect_getweapon()), #var_a9893cd64762fe63: "ks_airstrike_mp", #modelbase: "veh8_mil_air_alfa10", #streakname: "multi_airstrike"};
  }

  bundle = streakbundles["fuel_airstrike"];

  if(!level.var_80c8fcefb5ff5fe7 || bundle) {
    killstreaks::registerkillstreak("fuel_airstrike", &airstrike::tryuseairstrikefromstruct);
    level.airstrikesettings["fuel_airstrike"] = {
      #deployweaponobj: makeweapon(bundle.deployweaponname ?? mapselect::mapselect_getweapon()), #var_a9893cd64762fe63: "ks_fuelstrike_mp", #modelbase: "veh9_mil_air_suniform25_mp", #streakname: "fuel_airstrike"
    };
  }
}

function airstrike_getmapselectpoint(streakinfo, selectnum, directionalselection) {
  return mapselect::function_ec95e9f1b6d329fb(streakinfo, selectnum, directionalselection);
}

function airstrike_startmapselectsequence(navmesh, directionalselection, directionaltype, selectortype, streakinfo) {
  mapselect::function_74e31405d43e142(navmesh, directionalselection, directionaltype, selectortype, streakinfo);
}

function airstrike_addspawninfluencer(influencerdef, pos, friendlyteam, playerowner, parentent) {
  spawnlogic::addspawninfluencer(influencerdef, pos, friendlyteam, playerowner, parentent);
}