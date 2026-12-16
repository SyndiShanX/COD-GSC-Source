/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\recon_drone_mp.gsc
*****************************************************/

#using scripts\mp\killstreaks\recon_drone.gsc;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\killstreaks\helper_drone;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\utility\inventory_utility;

#namespace recon_drone_mp;

function autoexec main() {
  recondrone_init();
}

function recondrone_init() {
  killstreaks::registerkillstreak("radar_drone_recon", &helper_drone::tryusehelperdronefromstruct);
  utility::registersharedfunc(#"reconDrone", #"hash_66946d6fe4c28180", &function_232ce837d5ac04cf);
}

function function_21dabd50ac2f7() {
  if(!isDefined(level.superglobals.staticsuperdata["super_recon_drone"])) {
    return;
  }

  level.superglobals.staticsuperdata["super_recon_drone"].var_1836be75d110dd2f = &recon_drone::function_ec5bc8c2dd7b60b4;
}

function function_232ce837d5ac04cf() {
  if(isbrgamemode() && !flags::gameflag("prematch_fade_done")) {
    thread function_b897400ae3e62135();
  }
}

function function_b897400ae3e62135() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");
  flags::gameflagwait("prematch_fade_done");
  objweapon = makeweapon("ks_remote_drone_mp");

  if(self hasweapon(objweapon)) {
    inventory_utility::_takeweapon(objweapon);
  }
}