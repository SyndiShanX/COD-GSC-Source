/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\active_env\diving_board.gsc
******************************************************/

#using script_208a12cbcccbfa63;

#namespace diving_board;

function diving_board() {
  self.var_8abdc31b7aa24442 = 1.1;
  trigger::makeenterexittrigger(self, &diving_board_enter, &diving_board_exit);
}

function private diving_board_enter(e_player, trigger) {
  if(isPlayer(e_player) && isalive(e_player)) {
    e_player endon(#"hash_4d57cad2ace4aa85");
    e_player = e_player;
    e_player notifyonplayercommand("jump_pressed", "+gostand");
    e_player waittill(#"jump_pressed");
    v_up = (0, 0, 1);
    var_d9e30a46916d7631 = e_player getvelocity();
    var_62b4bbfd072d7da9 = var_d9e30a46916d7631 + var_d9e30a46916d7631 * v_up * trigger.var_8abdc31b7aa24442;
    e_player setvelocity(var_62b4bbfd072d7da9);

    if(level.var_72b8953c48ac73ee) {
      self playSound("emt_diving_board");
    }
  }
}

function private diving_board_exit(e_player, trigger) {
  if(isPlayer(e_player)) {
    e_player notify(#"hash_4d57cad2ace4aa85");
  }
}