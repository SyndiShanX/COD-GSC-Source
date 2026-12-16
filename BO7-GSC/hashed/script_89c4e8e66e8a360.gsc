/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_89c4e8e66e8a360.gsc
*********************************************/

#using script_4f9ce8d249a99f4a;

#namespace ftue_firing;

function function_dc79f33e8ed5962e(player, checkads, ondamagedcallback) {
  thread function_f37fbea0ec6248f2(player, checkads, ondamagedcallback);
}

function private function_f37fbea0ec6248f2(player, checkads, ondamagedcallback) {
  self endon(#"entitydeleted");
  level endon(#"game_ended");
  player endon(#"disconnect");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, weapon);

    if((!checkads || player player::isplayerads()) && attacker == player) {
      if(isDefined(ondamagedcallback)) {
        self[[ondamagedcallback]](player);
      }

      return;
    }
  }
}