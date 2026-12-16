/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7cbfe210db707399.gsc
**********************************************/

#namespace usability;

function setselfusable(caller) {
  self makeusable();

  foreach(player in level.players) {
    if(player != caller) {
      self disableplayeruse(player);
      continue;
    }

    self enableplayeruse(player);
  }
}

function setallunusable() {
  foreach(player in level.players) {
    self disableplayeruse(player);
  }
}

function maketeamusable(team) {
  self makeusable();
  thread _updateteamusable(team);
}

function _updateteamusable(team) {
  self endon(#"death");

  for(;;) {
    foreach(player in level.players) {
      if(player.team == team) {
        self enableplayeruse(player);
        continue;
      }

      self disableplayeruse(player);
    }

    level waittill(#"joined_team");
  }
}

function makeenemyusable(owner, var_ff1e87ed03e2d434) {
  self makeusable();
  thread _updateenemyusable(owner, var_ff1e87ed03e2d434);
}

function _updateenemyusable(owner, var_ff1e87ed03e2d434) {
  self endon(#"death");
  team = owner.team;

  for(;;) {
    if(level.teambased) {
      foreach(player in level.players) {
        if(var_ff1e87ed03e2d434) {
          if(player.team != team || player == owner) {
            self enableplayeruse(player);
          } else {
            self disableplayeruse(player);
          }

          continue;
        }

        if(player.team != team) {
          self enableplayeruse(player);
          continue;
        }

        self disableplayeruse(player);
      }
    } else {
      foreach(player in level.players) {
        if(var_ff1e87ed03e2d434) {
          self enableplayeruse(player);
          continue;
        }

        if(player != owner) {
          self enableplayeruse(player);
          continue;
        }

        self disableplayeruse(player);
      }
    }

    level waittill(#"joined_team");
  }
}

function notusableforjoiningplayers(owner) {
  self notify(#"hash_96c6f62d408b7564");
  self endon(#"death");
  level endon(#"game_ended");
  owner endon(#"death_or_disconnect");
  self endon(#"hash_96c6f62d408b7564");
  self endon(#"makeexplosiveunusable");

  while(true) {
    level waittill(#"player_spawned", player);

    if(isDefined(self) && isDefined(player) && player != owner) {
      self disableplayeruse(player);
    }
  }
}

function notusableafterownerchange(owner, equipment) {
  self notify(#"notusableafterownerchange");
  self endon(#"death");
  level endon(#"game_ended");
  owner endon(#"death_or_disconnect");
  self endon(#"notusableafterownerchange");
  self endon(#"makeexplosiveunusable");

  while(true) {
    equipment waittill(#"ownerchanged");
    self disableplayeruse(owner);
  }
}