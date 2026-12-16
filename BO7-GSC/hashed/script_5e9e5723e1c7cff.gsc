/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e9e5723e1c7cff.gsc
*********************************************/

#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;

#namespace namespace_d3dd64bcf10dab59;

function initialize() {
  game_type = game_utility::getgametype();

  switch (game_type) {
    case #"hash_5ff8e011d5b9d1c8":
      level.var_e4b03a4f3e97879c = &function_509cb2a3b9b8407d;
      break;
    default:
      break;
  }

  setomnvar("ui_action_park", 1);
}

function private function_509cb2a3b9b8407d() {
  if(!(game["roundsPlayed"] > 0)) {
    dialog::leaderdialogonplayer(#"hash_210b9fd2e42a69c7");
  }

  return true;
}