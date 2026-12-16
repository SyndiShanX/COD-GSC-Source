/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67400fd270992d79.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\mp\playerhealth;

#namespace specialty_sprint_health_regen;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_fbcf235a14780d06);
  level callback::add(#"sprint_begin", &function_112311fd68e46b6a);
  level callback::add(#"sprint_end", &function_43ce797bc10c8f8e);
  level callback::add(#"player_damaged", &onplayerdamaged);
}

function private function_fbcf235a14780d06(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_sprint_health_regen", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;
  player.var_621ea2ab38d50c90 = player.var_9842326056fd7207.var_621ea2ab38d50c90;
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_621ea2ab38d50c90 = undefined;
  self setclientomnvar("ui_perk_sprint_health_regen_state", -1);
}

function private function_112311fd68e46b6a(params) {
  player = self;
  player thread function_c75dbbf218cafacf();
}

function private function_c75dbbf218cafacf() {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_3ad73e424198c7ff");
  level endon(#"game_ended");

  if(!isDefined(player.var_621ea2ab38d50c90)) {
    return;
  }

  wait player.var_621ea2ab38d50c90;

  if(isDefined(player) && isDefined(player.perks["specialty_sprint_health_regen"])) {
    if(player.health < player.maxhealth) {
      playerhealth::forcehealthregen(player, 1, 1, {
        #var_a979d89e08fec370: 1
      });
      player namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_grenadier");
    }
  }
}

function private onplayerdamaged(params) {
  player = params.victim;

  if(isPlayer(player) && player issprinting() && isDefined(player.perks["specialty_sprint_health_regen"])) {
    player function_43ce797bc10c8f8e();
    player thread function_c75dbbf218cafacf();
  }
}

function private function_43ce797bc10c8f8e(params) {
  player = self;
  player notify(#"hash_3ad73e424198c7ff");
}