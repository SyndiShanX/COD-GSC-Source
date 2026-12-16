/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ca76aab8686283e.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace namespace_d9325bef6644379d;

function private autoexec __init__system__() {
  system::register(#"hash_e302f22da8a6e48c", "phoenix_up", &pre_main, undefined);
}

function private pre_main() {
  utility::registersharedfunc("phoenix_up", #"activation", &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  players = level.players;

  foreach(player in players) {
    if(self.team != player.team) {
      continue;
    }

    var_9d4c98c8e1cd476c = 0;

    if(isDefined(level.var_6965477c3d0b042a) && self[[level.var_6965477c3d0b042a]](player, 1, 1)) {
      var_9d4c98c8e1cd476c = 1;
    } else if(player.inlaststand) {
      var_9d4c98c8e1cd476c = 1;
    }

    if(var_9d4c98c8e1cd476c) {
      player thread bgb::function_cc02815a6734823c();
      player playlocalsound(#"hash_3a4755d3fdba9362");
      player laststand::function_75e6bc3d39e1f2bb(self, "last_stand_bgb");
    }
  }
}