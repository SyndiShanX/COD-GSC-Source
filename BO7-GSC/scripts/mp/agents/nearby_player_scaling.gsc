/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\agents\nearby_player_scaling.gsc
*******************************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\throttle;

#namespace namespace_b58ecb41379ae0b1;

function function_fa733ec969f8f024() {
  assert(self.aisettings.var_d1a3cff26e5fd54a, "<dev string:x24>");
  thread function_fa1e3caa61dfaaa4();
}

function function_fa1e3caa61dfaaa4() {
  self endon(#"death");

  if(!isDefined(level.search_for_nearby_players_throttle)) {
    level.search_for_nearby_players_throttle = throttle::throttle_initialize("search_for_nearby_players_throttle", 1, 0.5);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.search_for_nearby_players_throttle, self);
    self.nearbyplayers = getplayersinradius(self.origin, self.var_a9921441cd6db952);
    var_619ddb65b66555b = self.nearbyplayers.size - 1;
    var_72c66249ccc63a24 = -1;

    foreach(nearbyplayer in self.nearbyplayers) {
      if(!player::isinlaststand(nearbyplayer)) {
        var_72c66249ccc63a24++;
      }
    }

    self._blackboard.var_606bf8ea1f70975d = abs(var_619ddb65b66555b * self.var_b102d7d6e24e96d);
    self._blackboard.var_7963b0f3595635be = abs(var_72c66249ccc63a24 * self.var_b102d7d6e24e96d);
    waitframe();
  }
}