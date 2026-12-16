/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\tripwire_mp.gsc
**************************************/

#using script_3c8ea7f78632414c;
#using scripts\mp\poi;

#namespace tripwire_mp;

function ontripwirecreate(tripwire) {
  tripwire.script_poi = poi::poi_findpoioriginisin(tripwire.origin);
}

function ontripwiredefused(player, tripwire) {
  player thread points::doscoreevent(#"dmz_trap_defused");
}