/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\gunship_mp.gsc
*************************************************/

#using scripts\mp\killstreaks\gunship.gsc;
#using scripts\common\missilelauncher;
#using scripts\common\utility;
#using scripts\killstreaks\toma_strike;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace gunship_mp;

function init() {
  killstreaks::registerkillstreak("gunship", &gunship::tryusegunshipfromstruct);
  utility::registersharedfunc(#"gunship", #"hash_9f5916152dc84f2a", &gunship_findboxcenter);
  utility::registersharedfunc(#"gunship", #"getbombingpoint", &gunship_getbombingpoint);
  utility::registersharedfunc(#"gunship", #"attachxrays", &gunship_attachxrays);
  utility::registersharedfunc(#"gunship", #"hash_aad609da4b585443", &weapons::lockonlaunchers_gettargetarray);
  utility::registersharedfunc(#"gunship", #"resetmissilelauncherlocking", &missilelauncher::resetmissilelauncherlocking);
  utility::registersharedfunc(#"gunship", #"hash_b0da44ffae9de781", &missilelauncher::missilelauncher_finalizelock);
  utility::registersharedfunc(#"gunship", #"stingtargstruct_create", &missilelauncher::stingtargstruct_create);
  utility::registersharedfunc(#"gunship", #"stingtargstruct_getoffsets", &missilelauncher::stingtargstruct_getoffsets);
  utility::registersharedfunc(#"gunship", #"stingtargstruct_getorigins", &missilelauncher::stingtargstruct_getorigins);
  utility::registersharedfunc(#"gunship", #"hash_87abf7a064255a7d", &missilelauncher::stingtargstruct_getinreticle);
  utility::registersharedfunc(#"gunship", #"hash_b5b0702830fbc1d9", &missilelauncher::stingtargstruct_isinreticle);
  utility::registersharedfunc(#"gunship", #"hash_8e84281c4043bbcb", &missilelauncher::stingtargstruct_getinlos);
  utility::registersharedfunc(#"gunship", #"softsighttest", &missilelauncher::softsighttest);
}

function gunship_findboxcenter(mins, maxs) {
  return spawnlogic::findboxcenter(mins, maxs);
}

function gunship_getbombingpoint(centerpoint, var_d0b84b2215b34610) {
  var_9e3443da58c12508 = toma_strike::tomastrike_getrandombombingpoint(centerpoint, var_d0b84b2215b34610);
  return var_9e3443da58c12508.point;
}

function gunship_attachxrays(gunship) {
  gunship setentityhudoutlinedata(3, gunship.team);
  return gunship;
}

function function_1e8307a2c306ba5f(channel, weaponindex) {
  if(channel != "gunship_weapon_selection") {
    return;
  }

  self notify("gunship_switch_weapon_" + weaponindex);
}