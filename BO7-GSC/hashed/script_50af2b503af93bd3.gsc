/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50af2b503af93bd3.gsc
**********************************************/

#using script_26ccbfe3954cacf4;
#using scripts\mp\bots\bots_gametype_br_super;
#using scripts\mp\gamelogic;

#namespace namespace_2558014eb7af24fb;

function function_54405d0334fe0dc1(taskid) {
  if(!self.var_e2512b84b839d80f && !gamelogic_mp::inprematch()) {
    thread bots_gametype_br_super::function_2a2373e4cc4e8da0();
  }

  return anim.success;
}

function tryrecycle(taskid) {
  thread function_91fa8d1378b56350();
  return anim.success;
}

function private function_91fa8d1378b56350() {
  self endon(#"bot_suspended");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  waitframe();
  isprematch = gamelogic_mp::inprematch();
  stuck = self._blackboard.var_2db8ab07db535ea2;

  if(!isprematch && !self.infil_complete) {
    self._blackboard.desiredzoneindex = -1;
    self.infil_complete = 1;
    recycletype = stuck ? 3 : 0;

    if(manager::tryrecycle(recycletype)) {
      return;
    }
  }

  if(stuck) {
    while(self isskydiving()) {
      if(manager::tryrecycle(3)) {
        return;
      }

      wait 1;
    }
  }
}