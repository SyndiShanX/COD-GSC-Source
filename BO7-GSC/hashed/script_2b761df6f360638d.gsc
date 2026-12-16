/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b761df6f360638d.gsc
**********************************************/

#using script_2f6c6e8ca64c368c;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_58d691f3d2a8e7e5;

function private autoexec __init__system__() {
  system::register(#"hash_99da6b883a20a96e", undefined, undefined, &function_6fa292cfed14044d);
}

function private function_6fa292cfed14044d() {
  if(!getdvarint(@ "hash_b77055dec23c23c5", 1)) {
    return;
  }

  if(level.var_a67a07be9f1df1cc) {
    return;
  }

  namespace_fb52902d3d69cd0e::function_ca660988c89ba0b1();
  level.var_2a17909a75002f85 = spawnStruct();
  level.var_2a17909a75002f85.var_29efdb6c1417ca1 = [];
  level.var_2a17909a75002f85.var_5f64ce8efc842df6 = [];
  thread function_c4722f3812ef7bb8();

  thread function_bbdad85e46a41933();
}

function private function_c4722f3812ef7bb8() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(player && player isskydiving()) {
        if(!arraycontains(level.var_2a17909a75002f85.var_29efdb6c1417ca1, player) && !arraycontains(level.var_2a17909a75002f85.var_5f64ce8efc842df6, player)) {
          player thread function_f1043d66cf4d1e33();
          player thread function_8a46f8511e9e2444();
          level.var_2a17909a75002f85.var_29efdb6c1417ca1[level.var_2a17909a75002f85.var_29efdb6c1417ca1.size] = player;
        }
      }
    }

    foreach(player in level.var_2a17909a75002f85.var_29efdb6c1417ca1) {
      if(player && !player isskydiving()) {
        player notify(#"hash_5337a9ee24495b6a");
        level.var_2a17909a75002f85.var_29efdb6c1417ca1 = arrayremove(level.var_2a17909a75002f85.var_29efdb6c1417ca1, player);
      }
    }

    wait 0.5;
  }
}

function function_f1043d66cf4d1e33() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_5337a9ee24495b6a");
  var_a2efaa1efefc49dc = getdvarint(@ "hash_4d1d0f657d3debe8", 8000);
  starttime = -1;
  var_7aaa4a0ed09455ee = 0;

  while(true) {
    if(function_386c04bf5098b49()) {
      if(starttime < 0) {
        starttime = gettime();
      }

      var_7aaa4a0ed09455ee = gettime() - starttime;
    } else {
      starttime = -1;
      var_7aaa4a0ed09455ee = 0;
    }

    self.var_a12a0fa9b7c7362e = var_7aaa4a0ed09455ee >= var_a2efaa1efefc49dc;
    waitframe();
  }
}

function function_8a46f8511e9e2444() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_5337a9ee24495b6a");
  var_ddac7074575c2baa = undefined;

  while(true) {
    self waittill(#"touch", var_ddac7074575c2baa);

    if(var_ddac7074575c2baa && var_ddac7074575c2baa function_1f1b25b5a195f1fe()) {
      if(self.var_a12a0fa9b7c7362e) {
        self playsoundtoplayer("uin_ob_ec_flying_impact", self);
        var_295cea9484b9a76e = getdvarint(@ "hash_46bcb66af5aad380", 1300);
        var_ddac7074575c2baa dodamage(var_295cea9484b9a76e, self.origin, self, undefined, "MOD_EXPLOSIVE");
        waitframe();

        if(self && var_ddac7074575c2baa) {
          if(utility::is_dead_or_dying(var_ddac7074575c2baa)) {
            thread function_8bcb7582e3d498d7(self);
          }
        }

        return;
      }
    }
  }
}

function private function_386c04bf5098b49() {
  return self isskydiving() && !self isinfreefall();
}

function private function_1f1b25b5a195f1fe() {
  if(isai(self)) {
    return true;
  }

  return false;
}

function private function_8bcb7582e3d498d7(player) {
  level endon(#"game_ended");
  level.var_2a17909a75002f85.var_5f64ce8efc842df6[level.var_2a17909a75002f85.var_5f64ce8efc842df6.size] = player;
  level callback::callback(#"hash_91f2a0e70afebfe1", {
    #var_348c69fddae40dc6: #"hash_efc27a44b70f66c1", #player: player
  });
  wait 2;

  if(!player) {
    return;
  }

  var_3e3512662e3f03da = player.origin + anglesToForward(player.angles) * 60;
  var_3e3512662e3f03da = getclosestpointonnavmesh(var_3e3512662e3f03da);
  var_3e3512662e3f03da = utility::drop_to_ground(var_3e3512662e3f03da, 100);
  var_3e3512662e3f03da += (0, 0, 15);
  namespace_fb52902d3d69cd0e::function_22f5cae566348e23("itemspawnlist:sat_ob_cover_flying_itemspawnlist", var_3e3512662e3f03da, (0, 0, 0));
}

function private function_bbdad85e46a41933() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_83d4f2cfde3f327a", 0)) {
      foreach(player in level.var_2a17909a75002f85.var_29efdb6c1417ca1) {
        if(player == level.players[0]) {
          textcolor = player.var_a12a0fa9b7c7362e ? (0, 1, 0) : (1, 0, 0);
          printtoscreen2d(50, 350, "<dev string:x24>" + player.var_a12a0fa9b7c7362e, textcolor);
        }

        enemies = getaiarrayinradius(player.origin, 10000);

        foreach(enemy in enemies) {
          sphere(enemy.origin, 20, (1, 0, 0));
        }
      }
    }

    waitframe();
  }
}

# /