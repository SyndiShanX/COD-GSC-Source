/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_live_spectate.gsc
******************************************************/

#using script_2bf5529af94c9a0;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\devgui;
#using scripts\common\values;

#namespace namespace_320d494e3dbfe75c;

function function_fbde45a76358209f() {
  level thread function_a7b158e0d1eadded();
}

function function_5647f60a40d71849() {
  assert(isPlayer(self));

  if(self.sessionstate != "playing") {
    return false;
  }

  self.game_extrainfo |= 8192;
  self setclientomnvar("ui_live_spectating", 1);
  player::updatesessionstate("playing_but_spectating");
  val::set("live_spectator", "freezecontrols", 1);
  self playerhide();
  self.var_54dec5b9f9d27d13 = {
    #last_weapon: self getcurrentweapon(), #var_e4da6aaf8c3e5eef: self.angles, #var_cda33ecbacfadce1: self.origin
  };
  thread function_ba27f9651266040a();
  return true;
}

function private function_ba27f9651266040a() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f4dbe727257d1899");
  level thread game_utility::fadetoblackforplayerkeepui(self, 1, 0);
  thread function_3a3af80cb6be411();

  while(true) {
    self waittill(#"spectating_cycle_start", var_78c287b7f36f9491);

    if(isalive(var_78c287b7f36f9491)) {
      thread function_50074921030a5854(var_78c287b7f36f9491);
      continue;
    }

    if(!self getspectatingplayer()) {
      thread function_794d0c5793d9aed3();
    }
  }
}

function private function_3a3af80cb6be411() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_f4dbe727257d1899");
  level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0);
}

function private function_50074921030a5854(var_78c287b7f36f9491) {
  self notify(#"hash_40f5e21aaf013a5e");
  self endon(#"hash_40f5e21aaf013a5e");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f4dbe727257d1899");
  var_78c287b7f36f9491 endon(#"death_or_disconnect");
  self waittill(#"spectating_cycle");

  if(!self.var_54dec5b9f9d27d13.var_5b534aa9868e423d) {
    level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0.25);
  }

  self.var_54dec5b9f9d27d13.var_5b534aa9868e423d = var_78c287b7f36f9491;
  thread function_ce53dc56c1ce0d4c();
}

function private function_ce53dc56c1ce0d4c() {
  self notify(#"hash_8a028f98a4a0ddc8");
  self endon(#"hash_8a028f98a4a0ddc8");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f4dbe727257d1899");
  self.var_54dec5b9f9d27d13.var_5b534aa9868e423d waittill(#"death_or_disconnect");
  self.var_54dec5b9f9d27d13.var_5b534aa9868e423d = undefined;
  level thread game_utility::fadetoblackforplayerkeepui(self, 1, 1);
}

function function_794d0c5793d9aed3() {
  assert(isPlayer(self));
  self notify(#"hash_f4dbe727257d1899");

  if(self.sessionstate != "playing_but_spectating") {
    return;
  }

  if(self isspectatinganyone()) {
    stopspectateplayer(self getentitynumber(), 1, 0);
  }

  self.game_extrainfo &= ~8192;
  self setclientomnvar("ui_live_spectating", 0);
  player::updatesessionstate("playing");
  val::reset_all("live_spectator");
  self playershow();
  inventory_utility::forcevalidweapon(self.var_54dec5b9f9d27d13.last_weapon);

  if(self.var_54dec5b9f9d27d13) {
    self setOrigin(self.var_54dec5b9f9d27d13.var_cda33ecbacfadce1);
    self setplayerangles(self.var_54dec5b9f9d27d13.var_e4da6aaf8c3e5eef);
    self.var_54dec5b9f9d27d13 = undefined;
  }
}

function private function_a7b158e0d1eadded() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x38>", "<dev string:x3e>", &function_2f9a5ce4a324d87a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x50>", "<dev string:x55>", &function_2f9a5ce4a324d87a, 0);
  devgui::function_77df7fe7dd273e10();
}

function private function_2f9a5ce4a324d87a(params) {
  player = level.players[0];

  if(!player) {
    return;
  }

  var_9dbdac7950a921f1 = istrue(int(params[0]));

  if(var_9dbdac7950a921f1) {
    player function_5647f60a40d71849();
    return;
  }

  player function_794d0c5793d9aed3();
}

# /