/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b5c3028255f05a7.gsc
*********************************************/

#using scripts\mp\br\gametypes\br_rewards.gsc;
#using scripts\mp\airdrop_loadout_crate.gsc;

#namespace ftue_loadout;

function function_4e21c3136e045675(player, position, callback) {
  thread airdrop_loadout_crate::spawnLoadoutCrate(player, position, 4);
  level thread br_rewards::managedropbags();

  if(isDefined(callback)) {
    player thread function_1a91a9ce85fb9904(callback);
  }
}

function function_70e44dcf20375ded() {
  return level.br_crates;
}

function function_c1609cabe21411c7(callback) {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "open_loadout_bag") {
      self[[callback]]();
      return;
    }

    waitframe();
  }
}

function function_1d0412b603b07201(callback) {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "exit_loadout_bag") {
      self[[callback]](-1);
      return;
    } else if(channel == "class_select") {
      self[[callback]](class);
      return;
    }

    waitframe();
  }
}

function function_1a91a9ce85fb9904(callback) {
  self endon(#"death");
  self endon(#"disconnect");

  for(originalcratecount = level.br_crates.size; originalcratecount == level.br_crates.size; originalcratecount = level.br_crates.size) {
    waitframe();

    if(level.br_crates.size < originalcratecount) {}
  }

  self[[callback]](level.br_crates);
}