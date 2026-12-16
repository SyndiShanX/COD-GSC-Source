/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27dfe8338e018e01.gsc
**********************************************/

#using script_4c835add53e48abe;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\utility\player;
#using scripts\zm\zm_utility;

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

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player function_347b9b0d161d82a8();
    }
  }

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
  self notify("84527c1ab57955f3");
  self endon("84527c1ab57955f3");
  self endon(#"disconnect");
  wait 0.5;
  thread function_347b9b0d161d82a8();
}

function private function_90fbd895de4e36d6(params) {
  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 <= level.var_65cedb384457695e.var_221f8a198c178951) {
    foreach(player in level.players) {
      if(isPlayer(player)) {
        player thread function_b6ceb2338f4003d8();
      }
    }
  }
}

function private function_347b9b0d161d82a8() {
  self notify("4c8da63ba88b8f5");
  self endon("4c8da63ba88b8f5");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"disconnect");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  if(self) {
    zm_utility::function_d47920bb0d5fa327();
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
    var_9a27771c6247a0b2 = item_weapon::function_fb81bd2fe070faa6(self.var_cc1262e66dbb1c79) ?? 0;
    zm_utility::function_92275a9d3969d91d(undefined, undefined, 1, 1, 1);
    self switchtoweaponimmediate(self.var_cc1262e66dbb1c79);

    if(item_weapon::function_fb81bd2fe070faa6(self.var_cc1262e66dbb1c79) < var_9a27771c6247a0b2) {
      item_weapon::function_40e1cbd0e1f47d1a(self.var_cc1262e66dbb1c79, var_9a27771c6247a0b2, 1);
    }
  }
}

function private function_2d939e1662c7312e() {
  self notify("64d3c56db19945c4");
  self endon("64d3c56db19945c4");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  if(self) {
    zm_utility::function_663d59490abc834f(undefined, undefined, undefined, undefined, undefined, 1);
  }
}