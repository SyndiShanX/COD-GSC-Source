/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\jugg_mosh.gsc
**********************************************/

#using script_2ad7dff7e51218da;
#using script_a195974d0e328b0;
#using scripts\common\callbacks;

#namespace jugg_mosh;

function init() {
  connect_event_aggregator::registeronconnectcallback(&onplayerconnect);
  callback::add(#"player_spawned", &onplayerspawned);
}

function onplayerconnect() {
  player = self;
  player thread function_37487fea3df2b612();
}

function function_37487fea3df2b612() {
  player = self;
  player endon(#"death_or_disconnect");

  while(true) {
    player iprintlnbold("juggermosh - remove me");
    wait 2;
  }
}

function onplayerspawned(params) {
  if(getdvarint(@ "hash_672437747e65ed17", 0)) {
    return;
  }

  player = self;
  player thread juggernaut::activatejugg();
}