/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3bdb5206acb499de.gsc
**********************************************/

#using script_5560f3066718e34c;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace Vintage;

function autoexec init() {
  level thread function_4a91ce569dd2198e();
}

function function_4a91ce569dd2198e() {
  level endon(#"game_ended");
  utility::flag_wait("onStartGameTypeFinished");
  level.vintageModeEnabled = utility::callsharedfunc(#"game", #"getmatchrulesdata", "commonOption", "vintageModeEnabled");

  if(level.vintageModeEnabled) {
    callback::add(#"loadout_given", &function_9cd6f2e7c37b4eea);
    callback::add(#"player_spawned", &onspawnplayer);
    callback::add(#"player_connect", &onplayerconnect);
    level.var_8f92f9719855e8f1 = &function_79227851d2d572a;
    var_dbd11175f8be1bef = getscriptbundle(level.gamemodebundle.defaultknife);
    var_2e110f5bdd70938a = var_dbd11175f8be1bef.asset;
    knifeweapon = weapon_utility::function_d2c8356dc369d9ce(var_2e110f5bdd70938a);
    level.var_7271fd8a60a05e16 = knifeweapon;
  }
}

function function_9cd6f2e7c37b4eea(params) {
  val::set("Vintage", "slide", 0);

  if(isDefined(self.perks["specialty_melee_infinite_tac_sprint"])) {
    perk::removeperk("specialty_melee_infinite_tac_sprint");
  }

  if(!isDefined(self.perks["specialty_looper"])) {
    perk::giveperk("specialty_looper");
  }

  if(!isDefined(self.perks["specialty_melee_without_swap"])) {
    perk::giveperk("specialty_melee_without_swap");
  }

  waitframe();

  if(isDefined(self.perks["specialty_hand_to_hand"])) {
    perk::removeperk("specialty_hand_to_hand");
  }

  function_b31abf7e6e7d3da3();
}

function onspawnplayer(params) {
  val::set("Vintage", "slide", 0);
  val::set("Vintage", "mount_top", 0);
  val::set("Vintage", "mount_side", 0);
  val::set("Vintage", "execution_attack", 0);
}

function onplayerconnect(params) {
  self endon(#"disconnect");
  level waittill(#"player_spawned");
  waitframe();
  thread function_560c1f004f962310();
}

function private function_b31abf7e6e7d3da3() {
  var_1d76ae9c9be1ea95 = self.var_cc1262e66dbb1c79;

  if(var_1d76ae9c9be1ea95 === level.var_7271fd8a60a05e16) {
    return;
  }

  if(self hasweapon(var_1d76ae9c9be1ea95)) {
    self takeweapon(var_1d76ae9c9be1ea95);
  }

  self giveweapon(level.var_7271fd8a60a05e16);
  weapon::function_b4c9549dee5d0fc5(level.var_7271fd8a60a05e16);
  self assignweaponmeleeslot(level.var_7271fd8a60a05e16);
}

function private function_79227851d2d572a() {
  var_bb7c5ef1945a7e0b = [];

  foreach(streakname in getarraykeys(level.cratedata.ksweights)) {
    if(killstreakisrestricted(streakname)) {
      var_bb7c5ef1945a7e0b[var_bb7c5ef1945a7e0b.size] = streakname;
    }
  }

  return var_bb7c5ef1945a7e0b;
}

function private function_560c1f004f962310() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(level.matchcountdowntime <= 2 || getdvarint(@ "hash_fa2d5369cdc37f2a", 1) == 0) {
    return;
  }

  pbgpostfxbundlestart(self, %"sat_mp_intro_classic_bw");

  while(level.matchcountdowntime >= 2) {
    waitframe();
  }

  pbgpostfxbundleend(self, %"sat_mp_intro_classic_bw");
}