/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_green_screen\mp_sat_green_screen.gsc
***********************************************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_green_screen\gen\mp_sat_green_screen_art;
#using scripts\mp\maps\mp_sat_green_screen\mp_sat_green_screen_fx;
#using scripts\mp\maps\mp_sat_green_screen\mp_sat_green_screen_lighting;
#using scripts\mp\weapons;

#namespace mp_sat_green_screen;

function main() {
  mp_sat_green_screen_art::main();
  namespace_bb8dbd67651f88b4::main();
  namespace_387141738681042::main();
  level.var_f0f4fdb2281e1851 = 1;
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_green_screen");
  callback::add(#"player_spawned", &on_player_spawn);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  function_96c44a30352c34b();
}

function function_688f87c194439d9c() {}

function function_96c44a30352c34b() {
  level.onplayerconnect = &on_player_connect;
  level.weapondropfunction = &function_9329ad54446c1cbe;
}

function private on_player_connect(e_player) {
  e_player thread function_beabcc9dd4496701();

  if(isbot(e_player)) {
    return;
  }

  e_player thread function_b53d6be7f4ad1344();
  e_player notifyonplayercommand("clean_map", "+actionslot 2");
}

function private on_player_spawn(params) {
  if(getdvarint(@ "hash_b91dae0c465ca9b3", 1)) {
    player::hideminimap(1);
  }
}

function private function_beabcc9dd4496701() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"death");
    var_8b17ee2294ae2a72 = self getcorpseentity();

    if(isDefined(var_8b17ee2294ae2a72)) {
      var_8b17ee2294ae2a72 thread function_6358e3d0935d98ef();
    }
  }
}

function private function_b53d6be7f4ad1344() {
  level endon(#"hash_594245877812755f");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"clean_map");
    level notify(#"clean_map");
  }
}

function private function_9329ad54446c1cbe(e_attacker, str_means_of_death, var_fc36b12ec007438f, n_damage) {
  e_weapon_drop = weapons::dropweaponfordeath(e_attacker, str_means_of_death, var_fc36b12ec007438f, n_damage);

  if(isDefined(e_weapon_drop)) {
    e_weapon_drop thread function_f15aeeeb79e99d8d();
  }
}

function private function_f15aeeeb79e99d8d() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    level waittill(#"clean_map");
    self delete();
  }
}

function private function_6358e3d0935d98ef() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    level waittill(#"clean_map");
    self delete();
  }
}