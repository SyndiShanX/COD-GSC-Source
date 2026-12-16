/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20fe5f41ebb88fae.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_444d1a4a1ebc176d;

function private autoexec init() {
  level.var_65df62f6a75eea2e = ["team_two_hundred", "team_players", "ignored_by_zombies"];

  foreach(var_4eca0a22161f8b69 in level.var_65df62f6a75eea2e) {
    if(!threatbiasgroupexists(var_4eca0a22161f8b69)) {
      createthreatbiasgroup(var_4eca0a22161f8b69);
    }
  }

  setignoremegroup("ignored_by_zombies", "team_two_hundred");
  level callback::add(#"player_spawned", &function_13b44aa789560876);
  level callback::add("on_agent_spawned", &function_1fe0963c623edfc7);
  utility::registersharedfunc(#"player", #"hash_d1ade7b3c059cba9", &function_7852f419c0d0211c);
  utility::registersharedfunc(#"ai", #"hash_d1ade7b3c059cba9", &function_f43555c7933ed3d3);
  utility::flag_wait("sentientpoolmanager_initialized");
  setignoremegroup("Tactical_Static", "team_two_hundred");
}

function private function_13b44aa789560876(params) {
  self setthreatbiasgroup("team_players");
}

function private function_1fe0963c623edfc7(params) {
  if(isDefined(self.team) && threatbiasgroupexists(self.team)) {
    self setthreatbiasgroup(self.team);
  }
}

function private function_7852f419c0d0211c(source, var_1a52166ad44834e7) {
  assert(isPlayer(self));
  assert(isstring(source));

  if(!isDefined(self.var_82df83e451515a80)) {
    self.var_82df83e451515a80 = [];
  }

  self.var_82df83e451515a80[source] = var_1a52166ad44834e7 ? 1 : undefined;

  if(self.var_82df83e451515a80.size > 0) {
    self setthreatbiasgroup("ignored_by_zombies");
    return;
  }

  self setthreatbiasgroup("team_players");
}

function private function_f43555c7933ed3d3(source, var_1a52166ad44834e7) {
  assert(!isPlayer(self));
  assert(isstring(source));

  if(!isDefined(self.var_82df83e451515a80)) {
    self.var_82df83e451515a80 = [];
  }

  self.var_82df83e451515a80[source] = var_1a52166ad44834e7 ? 1 : undefined;

  if(self.var_82df83e451515a80.size > 0) {
    self setthreatbiasgroup("ignored_by_zombies");
    return;
  }

  if(isDefined(self.team) && threatbiasgroupexists(self.team)) {
    self setthreatbiasgroup(self.team);
    return;
  }

  self setthreatbiasgroup();
}