/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\archetypes\archassault.gsc
*************************************************/

#using script_3c8ea7f78632414c;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace archassault;

function applyarchetype() {
  equipextras();
}

function equipextras() {}

function removearchetype() {}

function auraquickswap_run() {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");
  self setclientomnvar("ui_aura_quickswap", 0);

  while(true) {
    self waittill(#"got_a_kill");
    auraplayers = utility::playersincylinder(self.origin, 384);

    foreach(player in auraplayers) {
      if(player.team != self.team) {
        continue;
      }

      player thread auraquickswap_bestowaura(self);
    }
  }
}

function auraquickswap_bestowaura(player) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_5c5cb178e55e713");
  level endon(#"game_ended");

  if(self != player) {
    player thread points::doscoreevent(#"buff_teammate");
  }

  self setclientomnvar("ui_aura_quickswap", 1);
  perk::giveperk("specialty_fastreload");
  self playlocalsound("mp_overcharge_on");
  thread cleanupafterplayerdeath();
  wait 5;
  self playlocalsound("mp_overcharge_off");
  self notify(#"hash_45d96ad11e50daa");
  perk::removeperk("specialty_fastreload");
  self setclientomnvar("ui_aura_quickswap", 0);
}

function cleanupafterplayerdeath() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"death");
  self setclientomnvar("ui_aura_quickswap", 0);
}