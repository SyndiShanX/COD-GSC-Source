/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19764fb2f1405a23.gsc
**********************************************/

#using script_4ed13028b7b8af2c;
#using scripts\common\scriptable;
#using scripts\common\swim_common;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e66b4ea1b71994bb;

function private autoexec __init__system__() {
  system::register(#"hash_ec97f9888fce1fd8", undefined, undefined, &function_6fa292cfed14044d);
}

function private function_6fa292cfed14044d() {
  if(!getdvarint(@ "hash_a232b15d01623e9b", 1)) {
    return;
  }

  if(level.var_a67a07be9f1df1cc) {
    return;
  }

  namespace_fb52902d3d69cd0e::function_ca660988c89ba0b1();
  level.var_fc42d3458476acb = spawnStruct();
  level.var_fc42d3458476acb.var_29efdb6c1417ca1 = [];
  level.var_fc42d3458476acb.starttriggers = [];
  level.var_fc42d3458476acb.var_a8a8293e43b2f52b = getnoentvolumearray("covert_underwater_path_trigger", #script_noteworthy);
  level.var_fc42d3458476acb.var_491847e095ef9a1d = getentitylessscriptablearray("covert_underwater_portal", #script_noteworthy);

  if(level.var_fc42d3458476acb.var_a8a8293e43b2f52b.size <= 0) {
    return;
  }

  foreach(triggerent in level.var_fc42d3458476acb.var_a8a8293e43b2f52b) {
    if(issubstr(triggerent.targetname, "covert_underwater_path_trigger_start")) {
      level.var_fc42d3458476acb.starttriggers[level.var_fc42d3458476acb.starttriggers.size] = triggerent;
    }
  }

  if(level.var_fc42d3458476acb.starttriggers.size <= 0) {
    return;
  }

  scriptable::scriptable_addusedcallbackbypart("sat_ob_cover_underwater_portal", &function_154c71bd0a2ec74b);
  function_e9c1e1b72474021e();
  thread function_250e0b329483e4d6();

  thread function_97429e71dab64419();
}

function private function_e9c1e1b72474021e() {
  pathindex = 0;

  foreach(var_651601f7d6dbc126 in level.var_fc42d3458476acb.starttriggers) {
    var_651601f7d6dbc126.var_699b5576e94a9210 = pathindex;

    for(curpoint = function_56e408d4d4d71f07(var_651601f7d6dbc126); isDefined(curpoint); curpoint = function_56e408d4d4d71f07(curpoint)) {
      curpoint.var_699b5576e94a9210 = pathindex;

      foreach(portal in level.var_fc42d3458476acb.var_491847e095ef9a1d) {
        if(portal.target == curpoint.targetname) {
          portal.var_699b5576e94a9210 = pathindex;
        }
      }
    }

    pathindex++;
  }
}

function private function_250e0b329483e4d6() {
  level endon(#"game_ended");

  while(level.var_fc42d3458476acb.starttriggers.size > 0) {
    foreach(player in level.players) {
      if(player && !arraycontains(level.var_fc42d3458476acb.var_29efdb6c1417ca1, player)) {
        touchent = player getistouchingentities(level.var_fc42d3458476acb.starttriggers);

        if(touchent && touchent.size > 0) {
          var_651601f7d6dbc126 = touchent[0];

          if(var_651601f7d6dbc126) {
            function_f83808dbc3089857(var_651601f7d6dbc126.var_699b5576e94a9210, 1);
            thread function_9c84c18e1fb7807c(player, var_651601f7d6dbc126);
          }
        }
      }
    }

    wait 1;
  }
}

function private function_9c84c18e1fb7807c(player, var_651601f7d6dbc126) {
  level.var_fc42d3458476acb.var_29efdb6c1417ca1[level.var_fc42d3458476acb.var_29efdb6c1417ca1.size] = player;
  player function_a05926b0ec94ff7d(var_651601f7d6dbc126);
  function_2f4a3d7cbb503e21(player);
}

function private function_2f4a3d7cbb503e21(var_1e4f04ca560fc5f) {
  var_129626907b8b6140 = var_1e4f04ca560fc5f.var_a9e8314de753f7fb.var_699b5576e94a9210;
  var_4b817d03ea31828f = 1;

  foreach(player in level.var_fc42d3458476acb.var_29efdb6c1417ca1) {
    if(player && player != var_1e4f04ca560fc5f && player.var_a9e8314de753f7fb && player.var_a9e8314de753f7fb.var_699b5576e94a9210 == var_129626907b8b6140) {
      var_4b817d03ea31828f = 0;
      break;
    }
  }

  if(var_4b817d03ea31828f) {
    function_f83808dbc3089857(var_129626907b8b6140, 0);
  }

  var_1e4f04ca560fc5f.var_a9e8314de753f7fb = undefined;
  level.var_fc42d3458476acb.var_29efdb6c1417ca1 = arrayremove(level.var_fc42d3458476acb.var_29efdb6c1417ca1, var_1e4f04ca560fc5f);
}

function function_a05926b0ec94ff7d(var_2a1e6b73f0c0bd1e) {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_a9e8314de753f7fb = function_56e408d4d4d71f07(var_2a1e6b73f0c0bd1e);
  function_6af0fbab0720efb7(self);
  self playsoundtoplayer("uin_ob_ec_starter", self);

  while(true) {
    if(!self.var_a9e8314de753f7fb) {
      return;
    }

    if(!self isswimunderwater()) {
      self playsoundtoplayer("uin_ob_ec_fail", self);
      return;
    }

    if(self istouching(self.var_a9e8314de753f7fb)) {
      function_6af0fbab0720efb7(self);

      if(!isDefined(self.var_a9e8314de753f7fb.target) || issubstr(self.var_a9e8314de753f7fb.target, "covert_underwater_reward")) {
        self playsoundtoplayer("uin_ob_ec_finish", self);
        function_693ce2085e87b18b(var_2a1e6b73f0c0bd1e, self, self.var_a9e8314de753f7fb);
        return;
      }

      self playsoundtoplayer("uin_ob_ec_swim_ping", self);
      self.var_a9e8314de753f7fb = function_56e408d4d4d71f07(self.var_a9e8314de753f7fb);
    }

    wait 0.1;
  }
}

function private function_6af0fbab0720efb7(player) {
  player swim_common::function_e59f9853946b5d19(95, &function_fac1d46d1ed0f91e);
}

function private function_fac1d46d1ed0f91e() {
  return 0.75;
}

function private function_56e408d4d4d71f07(trigger) {
  if(isDefined(trigger)) {
    foreach(vol in level.var_fc42d3458476acb.var_a8a8293e43b2f52b) {
      if(vol && vol.targetname == trigger.target) {
        return vol;
      }
    }
  }
}

function function_154c71bd0a2ec74b(instance, part, state, player, bautouse, usestring) {
  destination = function_56e408d4d4d71f07(instance);

  if(destination) {
    player setOrigin(destination.origin);
    player setplayerangles(destination.angles, 0);
  }
}

function private function_693ce2085e87b18b(var_2a1e6b73f0c0bd1e, player, var_a976735d29e809e1) {
  function_f83808dbc3089857(var_2a1e6b73f0c0bd1e.var_699b5576e94a9210, 0);
  level.var_fc42d3458476acb.starttriggers = arrayremove(level.var_fc42d3458476acb.starttriggers, var_2a1e6b73f0c0bd1e);

  if(var_a976735d29e809e1.target) {
    rewardstruct = utility::getStruct(var_a976735d29e809e1.target, "targetname");

    if(rewardstruct) {
      namespace_fb52902d3d69cd0e::function_22f5cae566348e23("itemspawnlist:sat_ob_cover_underwater_itemspawnlist", rewardstruct.origin, rewardstruct.angles);
      return;
    }
  }

  namespace_fb52902d3d69cd0e::function_22f5cae566348e23("itemspawnlist:sat_ob_cover_underwater_itemspawnlist", var_a976735d29e809e1.origin, var_a976735d29e809e1.angles);
}

function private function_f83808dbc3089857(var_129626907b8b6140, enabled) {
  foreach(portal in level.var_fc42d3458476acb.var_491847e095ef9a1d) {
    if(portal.var_699b5576e94a9210 == var_129626907b8b6140) {
      if(enabled) {
        portal setscriptablepartstate(#"sat_ob_cover_underwater_portal", #"usable");
        continue;
      }

      portal setscriptablepartstate(#"sat_ob_cover_underwater_portal", #"inactive");
    }
  }
}

function private function_97429e71dab64419() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_168550e064eadd0c", 0)) {
      foreach(triggerent in level.var_fc42d3458476acb.var_a8a8293e43b2f52b) {
        spherecolor = (0, 0, 1);

        if(arraycontains(level.var_fc42d3458476acb.starttriggers, triggerent)) {
          spherecolor = (0, 1, 0);
        } else if(!isDefined(triggerent.target)) {
          spherecolor = (1, 0, 0);
        }

        orientedbox(triggerent.origin, triggerent.size_max + triggerent.size_min, triggerent.angles, spherecolor);
        var_6ba4beaccd55e61 = function_56e408d4d4d71f07(triggerent);

        if(var_6ba4beaccd55e61) {
          line(triggerent.origin, var_6ba4beaccd55e61.origin, (0, 0, 1));
        }
      }

      foreach(portal in level.var_fc42d3458476acb.var_491847e095ef9a1d) {
        if(portal) {
          var_302c7c8882da22c3 = (0.3, 0, 0.3);

          if(portal getscriptablepartstate(#"sat_ob_cover_underwater_portal", 1) == #"usable") {
            var_302c7c8882da22c3 = (1, 0, 1);
          }
        }

        sphere(portal.origin, 40, var_302c7c8882da22c3);
        var_6ba4beaccd55e61 = function_56e408d4d4d71f07(portal);

        if(var_6ba4beaccd55e61) {
          line(portal.origin, var_6ba4beaccd55e61.origin, var_302c7c8882da22c3);
        }
      }

      foreach(player in level.var_fc42d3458476acb.var_29efdb6c1417ca1) {
        if(player.var_a9e8314de753f7fb) {
          sphere(player.var_a9e8314de753f7fb.origin, 30, (1, 1, 0));
        }
      }
    }

    waitframe();
  }
}

# /