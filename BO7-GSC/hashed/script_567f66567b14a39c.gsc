/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_567f66567b14a39c.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\throttle;

#namespace specialty_enemy_proximity_awareness;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_enemy_proximity_awareness", &function_50e86c090707a7b8, &function_5b4987bc9da7941f, [], &function_465a9a3a12bbca2e);
  }
}

function function_465a9a3a12bbca2e() {
  level.var_1013c37e11de189a = [];
  var_db9f6a4ca6243429 = 1;
  updaterate = undefined;
  queuelimit = 3;
  level.var_58a4ac2830ab8c23 = throttle::throttle_initialize("nearby_enemy_cache_throttle", var_db9f6a4ca6243429, updaterate, queuelimit);
  thread function_4756f289e657e354();
}

function function_50e86c090707a7b8() {
  self.var_2c3d8e5473ea14c0 = self.var_9842326056fd7207.var_f95dd41cb911cdf ?? 985;
  self.var_5b33b51490975a08 = self.var_2c3d8e5473ea14c0 * self.var_2c3d8e5473ea14c0;
  self.var_61bc5181b954da84 = self.var_9842326056fd7207.var_24ad6e20cd94b6e8;

  if(!arraycontains(level.var_1013c37e11de189a, self)) {
    level.var_1013c37e11de189a[level.var_1013c37e11de189a.size] = self;
    thread function_9e2662e1b22e197();

    thread function_54acb7fc5fa9ad66();
  }
}

function function_5b4987bc9da7941f() {
  if(arraycontains(level.var_1013c37e11de189a, self)) {
    level.var_1013c37e11de189a = arrayremove(level.var_1013c37e11de189a, self);
    self notify(#"hash_c6e04a3c2f623fd");
    function_8d329351a1742bb8();

    function_5b55df48ed1e8ca2();
  }

  self.var_2c3d8e5473ea14c0 = undefined;
  self.var_5b33b51490975a08 = undefined;
  self.var_84860fb3139916f9 = undefined;
}

function function_4756f289e657e354() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.var_1013c37e11de189a) {
      if(!isDefined(player)) {
        continue;
      }

      player function_83d39c7aa4638e8a();
    }

    waitframe();
  }
}

function function_83d39c7aa4638e8a() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c6e04a3c2f623fd");
  var_8d9f8fde8c3205bc = 0;

  foreach(otherplayer in self.var_71155dc4c8ba7582.players) {
    if(!isDefined(otherplayer)) {
      continue;
    }

    if(player::isinlaststand(otherplayer)) {
      continue;
    }

    assert(otherplayer != self);

    if(self.team != otherplayer.team && isalive(otherplayer) && !otherplayer.var_d8921f45ab85950) {
      distsq = distancesquared(self.origin, otherplayer.origin);

      if(distsq <= self.var_5b33b51490975a08) {
        var_8d9f8fde8c3205bc = 1;
        break;
      }
    }
  }

  self.var_84860fb3139916f9 = var_8d9f8fde8c3205bc;
  function_3b931665f9ee86f(var_8d9f8fde8c3205bc);
}

function function_3b931665f9ee86f(enemynear) {
  self setclientomnvar("ui_perk_enemy_nearby", enemynear);

  if(enemynear) {
    self notify(#"hash_11819d3ea0f79479");

    if(self.var_61bc5181b954da84 && isDefined(self.perks["specialty_alertness"])) {
      namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_alertness");
    }
  }
}

function private function_9e2662e1b22e197() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c6e04a3c2f623fd");

  while(true) {
    function_7d8162af5126e739();
    wait 1;
    throttle::throttle_wait_in_queue(level.var_58a4ac2830ab8c23, self);
  }
}

function private function_7d8162af5126e739() {
  if(!isDefined(self.var_71155dc4c8ba7582)) {
    self.var_71155dc4c8ba7582 = {};
  }

  self.var_71155dc4c8ba7582.players = [];
  var_da4df5fb25b252cd = self;
  nearbyplayers = getplayersinradius(self.origin, self.var_2c3d8e5473ea14c0 * 2, undefined, 0, var_da4df5fb25b252cd);

  foreach(player in nearbyplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(player.team != self.team && player::isreallyalive(player)) {
      self.var_71155dc4c8ba7582.players[self.var_71155dc4c8ba7582.players.size] = player;
    }
  }
}

function function_8d329351a1742bb8() {
  self setclientomnvar("ui_perk_enemy_nearby", 0);
  self.var_71155dc4c8ba7582 = undefined;
}

function function_54acb7fc5fa9ad66() {
  self endon(#"hash_5343917a2c879699");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.outlinedplayers)) {
    self.outlinedplayers = [];
  }

  while(isDefined(self.perks["<dev string:x24>"])) {
    if(getdvarint(@ "hash_2033c39d83146094", 0)) {
      sphere(self.origin, self.var_2c3d8e5473ea14c0);

      foreach(player in level.players) {
        if(!isDefined(player)) {
          continue;
        }

        playeroutlined = 0;

        if(player::isreallyalive(player)) {
          dist = distance(player.origin, self.origin);

          if(dist <= self.var_2c3d8e5473ea14c0) {
            playeroutlined = 1;

            if(!arraycontains(self.outlinedplayers, player)) {
              outline = player.team == self.team ? "<dev string:x48>" : "<dev string:x5e>";
              player hudoutlineenableforclient(self, outline);
              self.outlinedplayers[self.outlinedplayers.size] = player;
            }
          }
        }

        if(!playeroutlined && arraycontains(self.outlinedplayers, player)) {
          player hudoutlinedisableforclient(self);
          self.outlinedplayers = arrayremove(self.outlinedplayers, player);
        }
      }
    }

    waitframe();
  }
}

function function_5b55df48ed1e8ca2() {
  self notify(#"hash_5343917a2c879699");

  if(self.outlinedplayers.size > 0) {
    foreach(player in self.outlinedplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player hudoutlinedisableforclient(self);
    }
  }

  self.outlinedplayers = undefined;
}

# /