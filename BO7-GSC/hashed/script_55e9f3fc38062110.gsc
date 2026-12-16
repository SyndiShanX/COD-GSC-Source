/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55e9f3fc38062110.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\gamelogic;
#using scripts\mp\weapons;

#namespace impact_grenade;

function private autoexec function_2e156f7b4a6033d3() {
  level callback::add("init_grenade", &init);
}

function private init(params) {
  weapons::registerusedcallback("impact_grenade", &used);
}

function private used(grenade) {
  grenade thread watch_stuck();
}

function private watch_stuck() {
  self endon(#"impact_death_delay");
  thread cleanup_watcher();
  self waittill(#"projectile_impact_player", stuckto);

  if(isPlayer(stuckto)) {
    self.owner thread gamelogic_mp::threadedsetweaponstatbyname(self.weapon_object, 1, "special_hits");
  }
}

function private cleanup_watcher() {
  self waittill(#"death");
  waitframe();
  self notify(#"impact_death_delay");
}