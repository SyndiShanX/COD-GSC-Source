/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c31a91c9bc0e9a1.gsc
*********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_dac04870182a72d9;

function private autoexec __init__system__() {
  system::register(#"hash_da6f6a80d88c95a4", undefined, &function_5b333b319e92e764, undefined);
}

function function_5b333b319e92e764() {
  level thread function_5dc567afe2da8565();
}

function function_5dc567afe2da8565() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_fc67bbd10c9059d", &function_1f4d06d96f6d9ad5, &function_1541e9ac4042a7c8);
}

function function_1f4d06d96f6d9ad5() {
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_1541e9ac4042a7c8() {
  callback::remove(#"player_spawned", &on_player_spawned);
  callback::remove("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6);

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player thread function_2d939e1662c7312e();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x5e>");
}

function private on_player_spawned(params) {
  self notify(#"hash_b436acf76ce67b96");
  self endon(#"hash_b436acf76ce67b96");
  self endon(#"disconnect");
  wait 0.5;
  thread function_347b9b0d161d82a8();
}

function private function_90fbd895de4e36d6(params) {
  if(level.var_65cedb384457695e.var_189abf4197963d87 == 1) {
    return;
  } else if(level.var_65cedb384457695e.var_189abf4197963d87 == 2) {
    foreach(player in level.players) {
      if(isPlayer(player)) {
        player function_347b9b0d161d82a8();
      }
    }

    if(level.players[0]) {
      level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");
    }

    return;
  }

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 <= level.var_65cedb384457695e.var_221f8a198c178951) {
    foreach(player in level.players) {
      if(isPlayer(player)) {
        player thread function_b6ceb2338f4003d8();
      }
    }

    if(level.players[0]) {
      level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");
    }
  }
}

function private function_347b9b0d161d82a8() {
  self notify(#"hash_d364921417866c96");
  self endon(#"hash_d364921417866c96");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"disconnect");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  if(self) {
    zm_utility::function_d47920bb0d5fa327("relicchallenge_allweaponstakenperwave");
    thread function_b6ceb2338f4003d8();
  }
}

function private function_b6ceb2338f4003d8() {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"disconnect");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  if(self) {
    zm_utility::function_92275a9d3969d91d(undefined, undefined, undefined, 1, 1);
    weaponname = "sat_me_knife_mp";
    forcedweapon = weapon_utility::function_d2c8356dc369d9ce(weaponname);
    self giveweapon(forcedweapon);
    weapon::function_b4c9549dee5d0fc5(forcedweapon);
    item_weapon::function_40e1cbd0e1f47d1a(forcedweapon, 0);
    self switchtoweaponimmediate(forcedweapon);
  }
}

function private function_2d939e1662c7312e() {
  self notify(#"hash_f9ba519cdd5333d3");
  self endon(#"hash_f9ba519cdd5333d3");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  if(self) {
    zm_utility::function_663d59490abc834f(undefined, 1, 1, 1, undefined, undefined);
  }
}