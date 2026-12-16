/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19e2031c0479b1b2.gsc
**********************************************/

#using script_2e13fba0234d3dc4;
#using script_3c8ea7f78632414c;
#using script_629fd7d4479d556d;
#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\common\utility;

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