/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\loadout_drop.gsc
**********************************************/

#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\mp\scripted_weapons.gsc;
#using scripts\common\ae_utility;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_tracking;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\supers;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\weapons;

#namespace loadout_drop;

function autoexec main() {
  loadoutdrop_init();
}

function loadoutdrop_init() {
  utility::flag_wait("supers_initialized");
  level.var_80309d660c76314c = 1;
  weapons::registerusedcallback("deploy_loadout_drop", &loadoutdrop_used);
  supers_mp::function_48aaa60b2ce7b8a1("super_loadout_drop", undefined, undefined, &function_4c342ce1321196c, undefined, undefined, undefined, undefined, undefined, undefined);
}

function function_4c342ce1321196c() {
  thread function_49851cc8b575dccc();
  return true;
}

function function_49851cc8b575dccc() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  streakinfo = killstreak_utility::createstreakinfo("loadout_drop", self);
  streakinfo.deployweaponobj = scripted_weapons::function_caecacdee1ff27f4(#"deploy_loadout_drop");

  if(isDefined(level.var_d6dbcfd3322e6005)) {
    streakinfo.var_21f1b0b4d8d3ea8f = level.var_d6dbcfd3322e6005;
  }

  val::set("giveDropWeapon", "killstreaks", 0);
  deployresult = killstreakdeploy::streakdeploy_doweaponfireddeploy(streakinfo, streakinfo.deployweaponobj, "grenade_fire");
  val::reset_all("giveDropWeapon");

  if(deployresult) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    battlechatter_mp::playkillstreakdeploydialog(streakinfo.streakname);

    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      [[utility::getsharedfunc(#"supers", #"superusefinished")]]();
      challenges::function_a0936b0e5b4550f3("super_loadout_drop", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
    }

    return;
  }

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/cannot_use_generic");
  }

  if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    [[utility::getsharedfunc(#"supers", #"superusefinished")]](1);
  }
}

function loadoutdrop_used(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  streakinfo = killstreak_utility::createstreakinfo("loadout_drop", self);
  deployweapon = utility::function_d0cb6b33aff40a94(#"deploy_loadout_drop") ?? "deploy_loadout_drop_mp";
  streakinfo.deployweaponobj = makeweapon(deployweapon);

  if(!vehicle_tracking::reserve_vehicle() || !level.var_80309d660c76314c) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/air_space_too_crowded");
    }

    return false;
  }

  thread airdrop::airdropmarkerfired(streakinfo, streakinfo.deployweaponobj, grenade);
  return true;
}