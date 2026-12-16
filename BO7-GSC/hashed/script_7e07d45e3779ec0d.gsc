/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e07d45e3779ec0d.gsc
**********************************************/

#using scripts\mp\superdeploy.gsc;
#using scripts\mp\common\equipment\advanced_supply_drop.gsc;
#using scripts\mp\br\gametypes\br_armory_kiosk.gsc;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_gametype_truckwar.gsc;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_spawn;
#using scripts\mp\challenges;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;

#namespace vehicle_drop;

function function_7d294a933f391ac0() {
  thread function_e545185f44c8c490();
  return true;
}

function function_e545185f44c8c490() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  superinfo = supers_mp::getcurrentsuper();

  if(isDefined(level.var_d6dbcfd3322e6005)) {
    superinfo.var_21f1b0b4d8d3ea8f = level.var_d6dbcfd3322e6005;
  }

  val::set("giveDropWeapon", "killstreaks", 0);
  deployresult = superdeploy::superdeploy_doweaponfireddeploy(superinfo, makeweapon("deploy_vehicle_drop_mp"), "grenade_fire");
  val::reset_all("giveDropWeapon");

  if(deployresult) {
    self notify(#"hash_9d962d5d615b5103");

    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      [[utility::getsharedfunc(#"supers", #"superusefinished")]]();
      challenges::function_a0936b0e5b4550f3("super_vehicle_drop", 0);
    }

    return;
  }

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("MP/CANNOT_USE_GENERIC");
  }

  if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    [[utility::getsharedfunc(#"supers", #"superusefinished")]](1);
  }
}

function function_e3edb34cf2a878dd(grenade) {
  player = self;
  player endon(#"disconnect");
  player endon(#"hash_92ef961de50d23da");
  grenade waittill(#"death");
  waitframe();

  if(isDefined(player.super)) {
    player supers_mp::superusefinished(1);
  }
}

function vehicledrop_used(grenade) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  grenade endon(#"explode_end");

  if(!isDefined(self)) {
    return;
  }

  if(br_gametype_truckwar::function_5600eb428823ffdb()) {}

  grenade thread script::notifyafterframeend("death", "explode_end");
  thread function_e3edb34cf2a878dd(grenade);

  if(isDefined(level.var_8828b182d5497d81)) {
    level thread advanced_supply_drop::function_c414630139a61b21(self, grenade);
  }

  grenade waittill(#"explode", position);
  self notify(#"hash_92ef961de50d23da");

  if(outofbounds::ispointinoutofbounds(position)) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    if(isDefined(self.super)) {
      supers_mp::superusefinished(1);
    }

    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("SUPER_MP/VEHICLE_DROP_CANNOT_USE_OOB");
    }

    return;
  }

  var_29458fc5f38e47e1 = game_utility::getgametype() == "truckwar";
  spawndata = spawnStruct();
  spawndata.origin = position;
  spawndata.angles = self.angles;
  spawndata.var_c95d646de6b9216c = 1;
  spawndata.var_adf88eb9d76dbcc6 = 1;
  spawndata.var_5deb24d6fac0806b = 1;
  spawndata.var_be20d52d9ea88e67 = 1;
  itemdata = spawnStruct();
  itemdata.ref = "veh9_mil_lnd_mrap";

  if(!vehicle_spawn::function_c49e68f891a06e6f(spawndata.origin, itemdata.ref)) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    if(isDefined(self.super)) {
      supers_mp::superusefinished(1);
    }

    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("SUPER_MP/VEHICLE_DROP_CANNOT_USE_OOB");
    }
  }

  self notify(#"hash_8402fa3eff0ffb91");
  thread br_gametype_dmz::showdmzsplash("truckwar_vehicle_deploying", level.teamdata[self.team]["players"]);
  thread br_armory_kiosk::function_29e5da897c7fb1fa(itemdata, spawndata, var_29458fc5f38e47e1);
  return 1;
}

function function_1147d252fa28e09f(equipmentref) {
  return equipmentref == "equip_advanced_vehicle_drop";
}