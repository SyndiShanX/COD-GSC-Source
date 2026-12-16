/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_421025dcb9e47029.gsc
**********************************************/

#using script_2bf5529af94c9a0;
#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_a821669669ac920f;

function private autoexec __init__system__() {
  system::register(#"hash_36731bb58129611c", undefined, &function_2c1c5e725370bf5c, undefined);
}

function function_2c1c5e725370bf5c() {
  level thread function_840aacd7f774a133();
}

function function_840aacd7f774a133() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_39bf11727a9ce582", &function_4247becf44165c0b, &function_d4ea7408e7420c06);
}

function function_4247becf44165c0b() {
  callback::add(#"player_spawned", &on_player_spawned);

  foreach(player in level.players) {
    if(isalive(player)) {
      player thread function_49a79d0559b8364d();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_d4ea7408e7420c06() {
  callback::remove(#"player_spawned", &on_player_spawned);

  foreach(player in level.players) {
    if(isalive(player)) {
      player thread function_2d939e1662c7312e();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x5b>");
}

function private on_player_spawned(params) {
  self notify(#"hash_efa65cc8a55595f6");
  self endon(#"hash_efa65cc8a55595f6");
  self endon(#"death_or_disconnect");
  wait 0.5;
  thread function_49a79d0559b8364d();
}

function private function_49a79d0559b8364d() {
  self notify(#"hash_6c9cfdf55672d798");
  self endon(#"hash_6c9cfdf55672d798");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"death_or_disconnect");

  if(player::isinlaststand(self)) {
    self waittill(#"last_stand_exit");
    wait 1;
  }

  self.var_432159241a2f9367 = 1;
  self.var_83480e7607063d3f = 1;
  self.var_73e2de392faa52c6 = 1;
  val::set("relic_challenge_only_pistol", "weapon_pickup", 0);
  zm_utility::function_d47920bb0d5fa327("relicchallenge_onlypaplevel1pistol");
  zm_utility::function_92275a9d3969d91d();
  var_fa2b4cb4e911b7d = common_item::function_e36125b8d87d8baf(%"hash_3c01690ec4a77914", 1)[0];
  var_9111214b26b8700f = getscriptbundle(var_fa2b4cb4e911b7d);
  var_6828becb300b1c44 = item_weapon::function_e3101668a21a4237(var_9111214b26b8700f);
  var_f03db5d04b29d6eb = weapon::buildweapon(var_9111214b26b8700f.baseweapon, var_6828becb300b1c44.attachments);
  inventory_utility::_giveweapon(var_f03db5d04b29d6eb);
  inventory_utility::_switchtoweapon(var_f03db5d04b29d6eb);
  var_1d63258cbafca655 = utility::callsharedfunc(#"pack_a_punch", #"pap_weapon", var_f03db5d04b29d6eb, 0);
}

function private function_2d939e1662c7312e() {
  self notify(#"hash_d826f96f7d43002c");
  self endon(#"hash_d826f96f7d43002c");
  zm_utility::function_663d59490abc834f();
  self.var_432159241a2f9367 = undefined;
  self.var_83480e7607063d3f = undefined;
  self.var_73e2de392faa52c6 = undefined;
  val::reset("relic_challenge_only_pistol", "weapon_pickup");
}