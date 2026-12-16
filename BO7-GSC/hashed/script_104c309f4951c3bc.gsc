/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_104c309f4951c3bc.gsc
**********************************************/

#using scripts\mp\zm\points.gsc;
#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_14f8419fd6eb8dd8;

function private autoexec __init__system__() {
  system::register(#"hash_dc3dcc783fb28471", undefined, &function_9357508e27a6d931, undefined);
}

function function_9357508e27a6d931() {
  level thread function_bf474ceccfbf2b24();
}

function function_bf474ceccfbf2b24() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"bullets_cost_essence", &function_747874059618c262, &function_3ec8a3a681c0ce41);
}

function function_747874059618c262() {
  callback::add(#"player_connect", &on_player_connect);

  foreach(player in level.players) {
    player thread function_6acafa027ecf87eb();
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_3ec8a3a681c0ce41() {
  callback::remove(#"player_connect", &on_player_connect);
  wait 1;

  iprintlnbold("<dev string:x58>");
}

function private on_player_connect(params) {
  thread function_6acafa027ecf87eb();
}

function private function_6acafa027ecf87eb() {
  self notify(#"hash_ba88952c88d614ee");
  self endon(#"hash_ba88952c88d614ee");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  self endon(#"disconnect");

  while(level.var_65cedb384457695e) {
    self waittill(#"weapon_fired");
    weapon = self getcurrentweapon();

    if(weapon.classname) {
      switch (weapon.classname) {
        case #"hash_690c0d6a821b42e":
          points::function_b660af7031bca4bd(100);
          break;
        default:
          points::function_b660af7031bca4bd(100);
          break;
      }
    }
  }
}