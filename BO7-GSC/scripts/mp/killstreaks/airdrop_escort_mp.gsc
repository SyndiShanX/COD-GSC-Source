/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\airdrop_escort_mp.gsc
********************************************************/

#using script_4d66352382e22218;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\points;

#namespace airdrop_escort_mp;

function airdrop_escort_init() {
  killstreaks::registerkillstreak("airdrop_escort", &airdrop_escort::function_fb85603965ac497a);
  utility::registersharedfunc(#"airdrop_escort", #"attachxrays", &airdrop_escort_attachxrays);
  bundle = level.streakglobals.streakbundles["airdrop_escort"];

  if(bundle.var_442269833ef7493a) {
    killstreaks::registerkillstreakdamagedealingweapon("airdrop_escort", bundle.var_442269833ef7493a, #"large");
  }

  callback::add(#"player_death", &on_player_killed);
}

function airdrop_escort_attachxrays(escortheli) {
  escortheli setentityhudoutlinedata(3, escortheli.team);
  return escortheli;
}

function on_player_killed(deathdata) {
  if(!isDefined(deathdata.objweapon)) {
    return;
  }

  killstreakweaponname = killstreak::getkillstreaknamefromweapon(deathdata.objweapon);
  var_f20961c4adb60b79 = killstreakweaponname == "airdrop_escort";

  if(!var_f20961c4adb60b79) {
    return;
  }

  if(!isDefined(deathdata.attacker.var_2caafa207b756de9)) {
    deathdata.attacker.var_2caafa207b756de9 = 1;
  } else {
    deathdata.attacker.var_2caafa207b756de9++;
  }

  if(deathdata.attacker.var_2caafa207b756de9 == 3) {
    deathdata.attacker thread points::doscoreevent(#"escort_chopper_triple");
  }
}