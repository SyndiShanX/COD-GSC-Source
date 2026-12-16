/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c358123ec4d3dda.gsc
**********************************************/

#using script_33fda96b9f626dbe;
#using script_4ed13028b7b8af2c;
#using scripts\mp\supers\teleport.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\utility\player_utility;

#namespace namespace_489050737b1ecf9c;

function private autoexec __init__system__() {
  system::register(#"hash_7d3fbc4922a78475", undefined, undefined, &function_6fa292cfed14044d);
}

function private function_6fa292cfed14044d() {
  level.var_3d3aa757f9edca6c = spawnStruct();
  level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1 = [];
  level.var_3d3aa757f9edca6c.starttriggers = [];
  level.var_3d3aa757f9edca6c.var_978947e3294d0c16 = [];
  level.var_3d3aa757f9edca6c.var_24fc43d4d6586275 = [];
  level.var_3d3aa757f9edca6c.var_a8a8293e43b2f52b = getnoentvolumearray("covert_parkour_path_trigger", #script_noteworthy);
  level.var_3d3aa757f9edca6c.markers = getentitylessscriptablearray("covert_parkour_markers", #script_noteworthy);

  if(!getdvarint(@ "hash_d43b6584c7a63efc", 1) || level.var_a67a07be9f1df1cc || level.var_3d3aa757f9edca6c.var_a8a8293e43b2f52b.size <= 0) {
    thread function_525750797a43c01e(5);
    return;
  }

  namespace_fb52902d3d69cd0e::function_ca660988c89ba0b1();

  foreach(triggerent in level.var_3d3aa757f9edca6c.var_a8a8293e43b2f52b) {
    if(issubstr(triggerent.targetname, "covert_parkour_path_trigger_start")) {
      level.var_3d3aa757f9edca6c.starttriggers[level.var_3d3aa757f9edca6c.starttriggers.size] = triggerent;
      continue;
    }

    if(issubstr(triggerent.targetname, "covert_parkour_path_trigger_end")) {
      level.var_3d3aa757f9edca6c.var_978947e3294d0c16[level.var_3d3aa757f9edca6c.var_978947e3294d0c16.size] = triggerent;
      continue;
    }

    if(issubstr(triggerent.targetname, "covert_parkour_path_trigger_lava")) {
      level.var_3d3aa757f9edca6c.var_24fc43d4d6586275[level.var_3d3aa757f9edca6c.var_24fc43d4d6586275.size] = triggerent;
    }
  }

  if(level.var_3d3aa757f9edca6c.starttriggers.size <= 0 || level.var_3d3aa757f9edca6c.var_978947e3294d0c16.size <= 0 || level.var_3d3aa757f9edca6c.var_24fc43d4d6586275.size <= 0) {
    return;
  }

  thread function_80566ef288558f1();

  thread function_129cd72eb2d4d49e();
}

function private function_80566ef288558f1() {
  level endon(#"game_ended");

  while(level.var_3d3aa757f9edca6c.starttriggers.size > 0) {
    foreach(player in level.players) {
      if(player && !arraycontains(level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1, player)) {
        touchent = player getistouchingentities(level.var_3d3aa757f9edca6c.starttriggers);

        if(touchent && touchent.size > 0) {
          level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1[level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1.size] = player;
          player thread function_a05926b0ec94ff7d(touchent[0]);
        }
      }
    }

    wait 1;
  }
}

function function_a05926b0ec94ff7d(var_2a1e6b73f0c0bd1e) {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_d63b4d52c676760 = function_56e408d4d4d71f07(var_2a1e6b73f0c0bd1e);
  self playsoundtoplayer("uin_ob_ec_starter", self);

  while(true) {
    if(!self.var_d63b4d52c676760) {
      function_2f4a3d7cbb503e21(self);
      return;
    }

    touchent = self getistouchingentities(level.var_3d3aa757f9edca6c.var_24fc43d4d6586275);

    if(touchent && touchent.size > 0 || function_fb22c4d7da8aedd2()) {
      self playsoundtoplayer("uin_ob_ec_fail", self);
      function_2f4a3d7cbb503e21(self);
      return;
    }

    if(self istouching(self.var_d63b4d52c676760)) {
      if(arraycontains(level.var_3d3aa757f9edca6c.var_978947e3294d0c16, self.var_d63b4d52c676760)) {
        self playsoundtoplayer("uin_ob_ec_finish", self);
        function_693ce2085e87b18b(var_2a1e6b73f0c0bd1e, self, self.var_d63b4d52c676760);
        function_2f4a3d7cbb503e21(self);
        return;
      }

      self.var_d63b4d52c676760 = function_56e408d4d4d71f07(self.var_d63b4d52c676760);
    }

    wait 0.1;
  }
}

function private function_2f4a3d7cbb503e21(player) {
  player.var_d63b4d52c676760 = undefined;
  level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1 = arrayremove(level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1, player);
}

function private function_693ce2085e87b18b(var_2a1e6b73f0c0bd1e, player, var_a976735d29e809e1) {
  level.var_3d3aa757f9edca6c.starttriggers = arrayremove(level.var_3d3aa757f9edca6c.starttriggers, var_2a1e6b73f0c0bd1e);
  function_c29b834dc3187674(var_2a1e6b73f0c0bd1e, 1, 0);

  if(var_a976735d29e809e1.target) {
    rewardstruct = utility::getStruct(var_a976735d29e809e1.target, "targetname");

    if(rewardstruct) {
      level callback::callback(#"hash_91f2a0e70afebfe1", {
        #var_348c69fddae40dc6: #"hash_bb4dd3a6d8438047", #player: player
      });
      namespace_fb52902d3d69cd0e::function_22f5cae566348e23("itemspawnlist:sat_ob_cover_parkour_itemspawnlist", rewardstruct.origin, rewardstruct.angles);
      return;
    }
  }

  level callback::callback(#"hash_91f2a0e70afebfe1", {
    #var_348c69fddae40dc6: #"hash_bb4dd3a6d8438047", #player: player
  });
  namespace_fb52902d3d69cd0e::function_22f5cae566348e23("itemspawnlist:sat_ob_cover_parkour_itemspawnlist", var_a976735d29e809e1.origin, var_a976735d29e809e1.angles);
}

function private function_56e408d4d4d71f07(trigger) {
  if(isDefined(trigger)) {
    foreach(vol in level.var_3d3aa757f9edca6c.var_a8a8293e43b2f52b) {
      if(vol && vol.targetname == trigger.target) {
        return vol;
      }
    }
  }
}

function private function_c29b834dc3187674(var_31524a8e1e1d798d, visible, active) {
  foreach(marker in level.var_3d3aa757f9edca6c.markers) {
    if(marker.target != var_31524a8e1e1d798d.targetname) {
      continue;
    }

    if(visible) {
      if(active) {
        marker setscriptablepartstate(#"base", #"active");
      } else {
        marker setscriptablepartstate(#"base", #"inactive");
      }

      continue;
    }

    marker setscriptablepartstate(#"base", #"hidden");
  }
}

function private function_525750797a43c01e(delay = 0) {
  level endon(#"game_ended");

  if(delay > 0) {
    wait delay;
  }

  foreach(marker in level.var_3d3aa757f9edca6c.markers) {
    marker setscriptablepartstate(#"base", #"hidden");
  }
}

function private function_fb22c4d7da8aedd2() {
  if(self isskydiving()) {
    return true;
  }

  if(self function_41360f0bcfc012aa()) {
    return true;
  }

  if(player_utility::function_c0192d3e90f65e0e(self)) {
    return true;
  }

  if(teleport::function_29441fcf4c563596()) {
    return true;
  }

  if(super_mega_jump::function_d030d60e3764de0f()) {
    return true;
  }

  return false;
}

function private function_129cd72eb2d4d49e() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_460622ef6d06ed9d", 0)) {
      foreach(triggerent in level.var_3d3aa757f9edca6c.var_a8a8293e43b2f52b) {
        spherecolor = (1, 0.65, 0);

        if(arraycontains(level.var_3d3aa757f9edca6c.starttriggers, triggerent)) {
          spherecolor = (0, 1, 0);
        } else if(arraycontains(level.var_3d3aa757f9edca6c.var_978947e3294d0c16, triggerent)) {
          spherecolor = (1, 0, 0);
        }

        orientedbox(triggerent.origin, triggerent.size_max + triggerent.size_min, triggerent.angles, spherecolor);
        var_6ba4beaccd55e61 = function_56e408d4d4d71f07(triggerent);

        if(var_6ba4beaccd55e61) {
          line(triggerent.origin, var_6ba4beaccd55e61.origin, (0, 0, 1));
        }
      }

      foreach(player in level.var_3d3aa757f9edca6c.var_29efdb6c1417ca1) {
        if(player.var_d63b4d52c676760) {
          sphere(player.var_d63b4d52c676760.origin, 30, (1, 1, 0));
        }
      }
    }

    waitframe();
  }
}

# /