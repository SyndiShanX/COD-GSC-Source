/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e854badb29157f.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6984e56172349a4d;

function private autoexec __init__system__() {
  system::register(#"hash_d71e8f979d280088", undefined, &function_db0ade89b0b07998, undefined);
}

function private function_db0ade89b0b07998() {
  utility::registersharedfunc(#"hash_bfef14c27a599b88", #"hash_5d319eff2d9589f", &function_466eb736ece0e34a);
}

function function_466eb736ece0e34a(player) {
  var_13ea0140aca9171e = teams::function_bf897b798fb184b7(player);

  if(var_13ea0140aca9171e) {
    squad = teams::getsquadmates(player.team, player.sessionsquadid, 0);
    return squad;
  }

  return [player];
}