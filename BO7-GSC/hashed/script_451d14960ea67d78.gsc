/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_451d14960ea67d78.gsc
**********************************************/

#using script_6995a3eb7d571a9f;

#namespace namespace_48301ef448d5ebec;

function function_b68a9dbf11c6ad2c(taskid) {
  profilestart();
  clear();

  if(!function_27a4865a5652889b()) {
    profilestop();
    return anim.failure;
  }

  self.var_c8d50b6b9dff4afd = {
    #var_462eb822e04261c2: 0, #var_285b5c853f99808e: gettime()
  };
  score = self._blackboard.var_494f3828f7e60cb;
  threshold = level.var_d4909c0acc55763c.var_f85906b0c2ac3122;

  if(score < threshold) {
    profilestop();
    return anim.failure;
  }

  function_505f3ef61fafc99c();
  profilestop();
  return anim.success;
}

function function_411e89a6dceefa7f(taskid) {
  profilestart();
  var_9c59d77c78951729 = gettime() - self.var_c8d50b6b9dff4afd.var_285b5c853f99808e > 3000;

  if(var_9c59d77c78951729) {
    self._blackboard.var_4648fba0a58fbff0 = 4;
    profilestop();
    return anim.failure;
  }

  if(!isDefined(self.var_c8d50b6b9dff4afd.deployresult)) {
    profilestop();
    return anim.running;
  }

  if(self.var_c8d50b6b9dff4afd.deployresult) {
    self._blackboard.var_4648fba0a58fbff0 = 1;
    profilestop();
    return anim.success;
  } else {
    self._blackboard.var_4648fba0a58fbff0 = 2;
    profilestop();
    return anim.failure;
  }

  profilestop();
}

function function_b2c6ad07bc1e0361(taskid) {
  profilestart();
  self notify(#"hash_a5c9bbd5a0d37b21");
  self._blackboard.var_9f322ac54fb17be4 = 0;

  if(self.var_c8d50b6b9dff4afd && self._blackboard.var_4648fba0a58fbff0 != 1) {
    self.var_c8d50b6b9dff4afd.var_462eb822e04261c2 = gettime();
    thread KillstreakDawg_RetryThread();
  }

  profilestop();
  return anim.success;
}

function private KillstreakDawg_RetryThread() {
  self notify(#"hash_886afc365c00c3a4");
  self endon(#"hash_886afc365c00c3a4");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"KillstreakDawg_RetryThread");
  threshold = level.var_d4909c0acc55763c.var_f85906b0c2ac3122;

  while(function_27a4865a5652889b()) {
    if(self.var_c8d50b6b9dff4afd.var_462eb822e04261c2 > 0 && gettime() - self.var_c8d50b6b9dff4afd.var_462eb822e04261c2 >= 3000 && self._blackboard.var_494f3828f7e60cb >= threshold && function_4cf1216935ee66()) {
      self._blackboard.var_7d1197a09a48b06b = 1;
      return;
    }

    wait 0.25;
  }
}

function private function_c9772a96d7e565cc() {
  self notify(#"hash_9938056b406208e7");
  self endon(#"hash_9938056b406208e7");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a5c9bbd5a0d37b21");
  var_5ecd7d059e53ef43 = 10;
  var_5ef073059e7a20fd = 30;
  var_5dcd37deb66bc6d3 = 90;
  var_b063363857801a8a = 10;
  var_8213592a9a265920 = 360 / var_5dcd37deb66bc6d3;
  var_99797bff39d27387 = (var_5ef073059e7a20fd - var_5ecd7d059e53ef43) / var_b063363857801a8a + 1;

  while(gettime() - self.var_c8d50b6b9dff4afd.var_285b5c853f99808e <= 3000) {
    angles = self getplayerangles();
    var_6f2bb28c32422ec1 = angles[1];

    for(var_7a4a9dbcc79c0ca3 = 0; var_7a4a9dbcc79c0ca3 < var_8213592a9a265920; var_7a4a9dbcc79c0ca3++) {
      yaw = var_6f2bb28c32422ec1 + var_7a4a9dbcc79c0ca3 * var_5dcd37deb66bc6d3;
      currentangles = self getplayerangles();
      pitch = clamp(currentangles[0], var_5ecd7d059e53ef43, var_5ef073059e7a20fd);
      var_14fe5cb41e06c30d = pitch < var_5ef073059e7a20fd ? 1 : -1;

      for(var_b8f0365df6e79668 = 0; var_b8f0365df6e79668 < var_99797bff39d27387; var_b8f0365df6e79668++) {
        pitch += var_b063363857801a8a * var_14fe5cb41e06c30d;
        self setplayerangles((pitch, yaw, angles[2]));
        wait 0.25;

        if(self.var_c8d50b6b9dff4afd.var_ef727c3ceab7d1d6) {
          self notify(#"weapon_fired", self.var_c8d50b6b9dff4afd.weaponobj);
          return;
        }

        if(pitch < var_5ecd7d059e53ef43 || pitch > var_5ef073059e7a20fd) {
          break;
        }
      }
    }

    waitframe();
  }
}

function private function_4cf1216935ee66() {
  slotnumber = 1;
  streakitem = killstreaks::getkillstreakinslot(slotnumber);
  return killstreaks::cantriggerkillstreak(streakitem, slotnumber);
}

function private function_505f3ef61fafc99c() {
  self.var_c8d50b6b9dff4afd.var_462eb822e04261c2 = 0;
  self._blackboard.var_9f322ac54fb17be4 = 1;
  self._blackboard.var_4648fba0a58fbff0 = 3;
  thread killstreaks::dokillstreakaction(undefined, 1);
  thread function_c9772a96d7e565cc();
}

function private function_27a4865a5652889b() {
  var_a8f6f778bfcb23b1 = killstreaks::getselectedkillstreak();
  return var_a8f6f778bfcb23b1.streakname == "dawg" && var_a8f6f778bfcb23b1.available;
}

function private clear() {
  self notify(#"KillstreakDawg_RetryThread");
  self notify(#"hash_a5c9bbd5a0d37b21");
  self._blackboard.var_9f322ac54fb17be4 = 0;
  self._blackboard.var_4648fba0a58fbff0 = 0;
  self._blackboard.var_7d1197a09a48b06b = 0;
  self.var_c8d50b6b9dff4afd = undefined;
}