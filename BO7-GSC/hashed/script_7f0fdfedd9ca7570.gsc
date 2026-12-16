/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f0fdfedd9ca7570.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\shellshock_utility;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_a8526bd2e01c9b3e;

function function_8bf6a89a142feeb1() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_64cde68d1172cf61);

  level thread function_395326b6ec8300ee();
}

function function_c3f2e0c169dfe5ed() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_2d19329c64eab014 = [];
  self.var_f8e129e8b7f6ba01 = settings.tornadolifetime;
  self.var_14ff3d060de7c5f7 = settings.var_ade159a6b27ffd4f;
  self.var_86090ad5aee7bdd9 = settings.var_86090ad5aee7bdd9;
  self.tornadodamageradius = settings.tornadodamageradius;
  self.var_5f9cdcd6bbc3841c = squared(settings.tornadodamageradius);
  self.var_e6a8c182f0e6901d = settings.var_e6a8c182f0e6901d;
  self.var_360dda343f526300 = getdvarfloat(@ "hash_d410daa4699445fe", settings.var_360dda343f526300);
  self.var_425c09d6e8bf4c43 = getdvarfloat(@ "hash_5926469fc7dc7faf", settings.var_425c09d6e8bf4c43);
  self.var_988e1bfb776e699b = settings.var_988e1bfb776e699b ?? 3;
  self.var_d9037c74882a3b18 = getdvarfloat(@ "hash_6ef872e1a040a6e1", settings.var_d9037c74882a3b18) ?? 0.25;
  self.var_a5a4e39aeb96e4ad = getdvarfloat(@ "hash_23bd2cde573b95cc", settings.var_a5a4e39aeb96e4ad) ?? 1.5;
  self.var_98715bf756ba6514 = settings.var_98715bf756ba6514;
  self.var_e82e63f50a607637 = settings.var_e82e63f50a607637;
  self.var_dd99906788c15b95 = settings.var_dd99906788c15b95 ?? 300;
  self.var_982244ebf9619479 = squared(self.var_dd99906788c15b95);
  self.var_a4af7d404c2a92a5 = settings.var_a4af7d404c2a92a5;
  self.var_49a974a214e8d409 = squared(self.var_a4af7d404c2a92a5);
  self.var_b90aaedb81c8d467 = [getdvarfloat(@ "hash_fdf0ce480a111fa0", settings.var_b90a70db81c84c0d), getdvarfloat(@ "hash_fdf0d1480a112639", settings.var_b90a6ddb81c84574), getdvarfloat(@ "hash_fdf0d0480a112406", settings.var_b90a6edb81c847a7)];
  self.var_ce6e5d33ab5ea76a = settings.var_fe12bfa8542e7e5d ?? 500;
  self.var_ef2f055a632af5b4 = settings.var_9a1d4ab1db3bd7af ?? 2000;
  self.var_ea022a0944ad3fcc = settings.var_ea022a0944ad3fcc ?? 0.5;
  self.var_adca1a32a7df5d82 = settings.var_adca1a32a7df5d82 ?? 1.5;
  self.var_c4bd7e49583497f4 = settings.var_c4bd7e49583497f4 ?? 300;
  self.var_10c97cdb05c79ce1 = settings.var_10c97cdb05c79ce1 ?? 800;
  self.var_707c906407d968a4 = settings.var_707c906407d968a4 ?? 200;
  self.var_522fe5be5b52b8df = getdvarfloat(@ "hash_50bc1e8d2216c833", settings.var_25838747641bede2 ?? 80);
  self.var_e54cb8ede5cf2011 = getdvarfloat(@ "hash_51d0fc593af72b33", settings.var_e54cb8ede5cf2011 ?? 600);
  self.var_1aae8b7acfda8c13 = 0;
  self.var_7900bbbb6dec0637 = 2;
  self.var_d07937101f7ccc9f = clampint(level.players.size + 1, self.var_7900bbbb6dec0637, 4);
  function_e9b9e11cee8c27bc(settings.var_9596e7e00a4fa254);
  function_5bcf086a3ac09f6c(self.origin, 600);
  thread function_aaf0637ef9f5bb2a();
}

function function_4f58ed009caaafa1() {
  self.var_15b01419a0d56fdc = undefined;
  self.var_2d19329c64eab014 = undefined;
  self.var_f8e129e8b7f6ba01 = undefined;
  self.var_14ff3d060de7c5f7 = undefined;
  self.var_86090ad5aee7bdd9 = undefined;
  self.var_5f9cdcd6bbc3841c = undefined;
  self.var_e6a8c182f0e6901d = undefined;
  self.var_360dda343f526300 = undefined;
  self.var_425c09d6e8bf4c43 = undefined;
  self.var_988e1bfb776e699b = undefined;
  self.var_d9037c74882a3b18 = undefined;
  self.var_a5a4e39aeb96e4ad = undefined;
  self.var_98715bf756ba6514 = undefined;
  self.var_e82e63f50a607637 = undefined;
  self.var_dd99906788c15b95 = undefined;
  self.var_982244ebf9619479 = undefined;
  self.var_a4af7d404c2a92a5 = undefined;
  self.var_49a974a214e8d409 = undefined;
  self.var_b90aaedb81c8d467 = undefined;
  self.var_ce6e5d33ab5ea76a = undefined;
  self.var_ef2f055a632af5b4 = undefined;
  self.var_ea022a0944ad3fcc = undefined;
  self.var_adca1a32a7df5d82 = undefined;
  self.var_c4bd7e49583497f4 = undefined;
  self.var_10c97cdb05c79ce1 = undefined;
  self.var_707c906407d968a4 = undefined;
  self.var_1aae8b7acfda8c13 = undefined;
  self.var_7900bbbb6dec0637 = undefined;
  self.var_d07937101f7ccc9f = undefined;
  self.var_522fe5be5b52b8df = undefined;
  self.var_e54cb8ede5cf2011 = undefined;
  self notify(#"hash_12b544c8e38efc9a");
}

function function_e9b9e11cee8c27bc(cooldownseconds) {
  self.var_9596e7e00a4fa254 = cooldownseconds;
}

function function_eb67cab25bd84134(phase) {
  self.var_8c04f7c1944e758 = phase;
}

function function_487be135af565351(var_2fffdfe566ff40) {
  self.var_7900bbbb6dec0637 = var_2fffdfe566ff40;
  self.var_d07937101f7ccc9f = clampint(level.players.size + 1, self.var_7900bbbb6dec0637, 4);
}

function function_5bcf086a3ac09f6c(var_6ffdf2ceff7e2473, var_38aa3f2c3b2291e9 = 600) {
  assert(var_38aa3f2c3b2291e9 > 0, "<dev string:x24>");
  self.var_15b01419a0d56fdc = {};
  self.var_15b01419a0d56fdc.var_6ffdf2ceff7e2473 = var_6ffdf2ceff7e2473;
  self.var_15b01419a0d56fdc.var_38aa3f2c3b2291e9 = var_38aa3f2c3b2291e9;
}

function function_c1f639281246500a(var_25d18cb99405e382) {
  self.var_522fe5be5b52b8df = var_25d18cb99405e382;
  self.var_2d19329c64eab014 = function_5713d46873b29625(self.var_2d19329c64eab014);

  foreach(var_89546108fbcc3ad2 in self.var_2d19329c64eab014) {
    var_89546108fbcc3ad2.var_25d18cb99405e382 = var_25d18cb99405e382;
  }
}

function function_ff73a4d09eb571b0(var_89546108fbcc3ad2, var_8f61e3baa2dcac8d) {
  assert(arraycontains(self.var_2d19329c64eab014, var_89546108fbcc3ad2), "<dev string:x4d>");
  assert(isvector(var_8f61e3baa2dcac8d), "<dev string:x88>");
  var_89546108fbcc3ad2.var_8f61e3baa2dcac8d = var_8f61e3baa2dcac8d;
}

function function_d302635cc6e02bdd() {
  self.var_2d19329c64eab014 = function_5713d46873b29625(self.var_2d19329c64eab014);

  foreach(var_89546108fbcc3ad2 in self.var_2d19329c64eab014) {
    function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2);
  }
}

function function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2) {
  if(!var_89546108fbcc3ad2 || var_89546108fbcc3ad2.var_55d1fc33b72fc9ac) {
    return;
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      if(player.var_f71c86cc6fcf9cd == var_89546108fbcc3ad2) {
        var_f11557bc9c349a62 = 0;

        foreach(var_490e5065fb568bf9 in self.var_2d19329c64eab014) {
          if(isDefined(var_490e5065fb568bf9) && var_490e5065fb568bf9 != var_89546108fbcc3ad2) {
            if(distance2dsquared(var_490e5065fb568bf9.origin, player.origin) < self.var_982244ebf9619479) {
              var_f11557bc9c349a62 = 1;
              break;
            }
          }
        }

        if(!var_f11557bc9c349a62) {
          var_89546108fbcc3ad2 function_bbf665e055741600(player, "off");
        }

        player.var_f71c86cc6fcf9cd = undefined;
      }

      if(player.var_754003c0046ec31b == var_89546108fbcc3ad2) {
        player.var_754003c0046ec31b = undefined;
      }
    }
  }

  self.var_2d19329c64eab014 = arrayremove(self.var_2d19329c64eab014, var_89546108fbcc3ad2);

  if(var_89546108fbcc3ad2.anchorent) {
    var_89546108fbcc3ad2.anchorent delete();
  }

  var_89546108fbcc3ad2 setscriptablepartstate("base", "despawn");
  var_89546108fbcc3ad2.var_55d1fc33b72fc9ac = 1;
  var_89546108fbcc3ad2 notify(#"hash_c2f97cd42822cf3d");
  var_89546108fbcc3ad2 function_385d5746703d4a6a();
  var_89546108fbcc3ad2 thread utility::function_439f7faeb95d2028(1);
}

function function_c40d8c7dad9b7976() {
  if(!self.var_2d19329c64eab014) {
    return;
  }

  function_d302635cc6e02bdd();

  foreach(player in level.players) {
    function_bbf665e055741600(player, "off");
  }
}

function private function_64cde68d1172cf61(params) {
  foreach(var_89546108fbcc3ad2 in self.var_2d19329c64eab014) {
    if(isDefined(var_89546108fbcc3ad2)) {
      function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2);
    }
  }
}

function private function_aaf0637ef9f5bb2a() {
  self notify(#"hash_a460af2058588a5c");
  self endon(#"hash_a460af2058588a5c");
  self endon(#"death");
  self endon(#"hash_12b544c8e38efc9a");

  while(true) {
    self waittill(#"hash_ada976f961789ad1");
    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 1);
    waitmsg = utility::waittill_any_in_array_or_timeout(["armor_break_start", "hibernation_start", "idle_loop_end"], 2);

    if(waitmsg == "idle_loop_end") {
      self.var_fbd2b9707b5bd16f = 1;
      function_ff42fc633dc464c4();
      asm::function_7256f5ba459c840b("tornado_winged_attack_in");
      self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
      thread function_33372a1b94be2b52();
      utility::waittill_notify_or_timeout("winged_tornado_attack_end", 12);
      self.var_fbd2b9707b5bd16f = undefined;
      self.var_6a8cf624c493c50b = gettime();

      if(self.var_f9e48b7ff2c39654.size + 1 > 6) {
        self.var_f9e48b7ff2c39654[self.var_f9e48b7ff2c39654.size - 1] = undefined;
      }

      self.var_f9e48b7ff2c39654 = arraycombine(["winged_tornado_attack"], self.var_f9e48b7ff2c39654);
      continue;
    }

    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
  }
}

function private function_ff42fc633dc464c4() {
  traversalattributes = {};
  traversalattributes.startpos = self.origin;
  traversalattributes.endpos = self.origin;
  traversalattributes.angles = self.angles;

  if(traversalattributes.startpos && traversalattributes.endpos && traversalattributes.angles) {
    self settraversalattributes(traversalattributes.startpos, traversalattributes.endpos, traversalattributes.angles, traversalattributes.endpos);
  }
}

function private function_33372a1b94be2b52() {
  self notify(#"hash_7447ec880326731b");
  self endon(#"hash_7447ec880326731b");
  self endon(#"death");
  self endon(#"winged_tornado_attack_end");

  while(true) {
    self waittill(#"hash_44f079fa56788e72");
    var_52cd2a1b1fee4268 = function_5d71e84d297d223a();

    if(isDefined(var_52cd2a1b1fee4268)) {
      thread function_8bbe02be5742aadb(var_52cd2a1b1fee4268, (0, vectortoyaw(var_52cd2a1b1fee4268 - self.origin), 0));
    }
  }
}

function private function_fea42ab23e32668b() {
  var_adfac6b0273b6ad = 35;

  if(!self) {
    return;
  }

  var_3569f8693ddeb680 = [];
  currentplayerindex = 0;
  activeplayers = arrayrandomize(self.var_c15224f047a275e5);
  var_c962ec5b95a1cf0 = getdvarint(@ "hash_710214172cd8c65d", 1);

  if(activeplayers.size > 0) {
    for(i = 0; i < self.var_d07937101f7ccc9f; i++) {
      playertarget = activeplayers[currentplayerindex];
      var_3f85e4df1ef10b02 = var_c962ec5b95a1cf0 && (playertarget.ignoreme && !playertarget.var_f468cf5c9e75db1 || playertarget.notarget || playertarget.var_1136ead1ffb2b240 || playertarget getthreatbiasgroup() == "ignored_by_zombies" || playertarget.inlaststand);
      var_17530d9e25ed70e2 = vectornormalize2(self.origin - playertarget.origin);

      if(i == activeplayers.size - 1 && self.var_d07937101f7ccc9f != activeplayers.size) {
        if(var_3f85e4df1ef10b02) {
          for(j = 0; j < 2; j++) {
            randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
            var_52cd2a1b1fee4268 = getclosestpointonnavmesh(randompoint);

            if(!var_52cd2a1b1fee4268) {
              var_52cd2a1b1fee4268 = self.var_4827856486127f11.var_8b6823e8677d5878;
            }

            var_52cd2a1b1fee4268 = utility::drop_to_ground(var_52cd2a1b1fee4268);
            var_3569f8693ddeb680[var_3569f8693ddeb680.size] = var_52cd2a1b1fee4268;
          }
        } else {
          var_abdf0c3dfc312feb = rotatepointaroundvector((0, 0, 1), var_17530d9e25ed70e2, var_adfac6b0273b6ad);
          var_52cd2a1b1fee4268 = utility::drop_to_ground(getclosestpointonnavmesh(playertarget.origin + self.var_86090ad5aee7bdd9 * var_abdf0c3dfc312feb));
          var_3569f8693ddeb680[var_3569f8693ddeb680.size] = var_52cd2a1b1fee4268;
          var_a29724aa9b8abd7d = rotatepointaroundvector((0, 0, 1), var_17530d9e25ed70e2, var_adfac6b0273b6ad * -1);
          var_52cd2a1b1fee4268 = utility::drop_to_ground(getclosestpointonnavmesh(playertarget.origin + self.var_86090ad5aee7bdd9 * var_a29724aa9b8abd7d));
          var_3569f8693ddeb680[var_3569f8693ddeb680.size] = var_52cd2a1b1fee4268;
        }

        break;
      }

      if(var_3f85e4df1ef10b02) {
        randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
        var_52cd2a1b1fee4268 = getclosestpointonnavmesh(randompoint);

        if(!var_52cd2a1b1fee4268) {
          var_52cd2a1b1fee4268 = self.var_4827856486127f11.var_8b6823e8677d5878;
        }

        var_52cd2a1b1fee4268 = utility::drop_to_ground(var_52cd2a1b1fee4268);
      } else {
        var_52cd2a1b1fee4268 = utility::drop_to_ground(getclosestpointonnavmesh(playertarget.origin + self.var_86090ad5aee7bdd9 * var_17530d9e25ed70e2));
      }

      var_3569f8693ddeb680[var_3569f8693ddeb680.size] = var_52cd2a1b1fee4268;
      currentplayerindex++;
    }

    return var_3569f8693ddeb680;
  }
}

function private function_5d71e84d297d223a() {
  var_adfac6b0273b6ad = 35;

  if(!self.var_f67f91df3faf9e3f || self.var_f67f91df3faf9e3f >= self.var_d07937101f7ccc9f) {
    self.var_3ef45dbc2328820b = arrayrandomize(self.var_c15224f047a275e5);
    self.var_f67f91df3faf9e3f = 0;
    self.var_e933ab5e6490275 = 0;
  }

  i = self.var_f67f91df3faf9e3f;
  activeplayers = self.var_3ef45dbc2328820b;
  currentplayerindex = self.var_e933ab5e6490275;
  var_c962ec5b95a1cf0 = getdvarint(@ "hash_710214172cd8c65d", 1);
  var_52cd2a1b1fee4268 = undefined;

  if(activeplayers.size > 0) {
    playertarget = activeplayers[currentplayerindex];

    if(!isDefined(playertarget)) {
      self.var_f67f91df3faf9e3f++;
      return;
    }

    var_3f85e4df1ef10b02 = var_c962ec5b95a1cf0 && (playertarget.ignoreme && !playertarget.var_f468cf5c9e75db1 || playertarget.notarget || playertarget.var_1136ead1ffb2b240 || playertarget getthreatbiasgroup() == "ignored_by_zombies" || playertarget.inlaststand);
    var_17530d9e25ed70e2 = vectornormalize2(self.origin - playertarget.origin);

    if(i == activeplayers.size - 1 && self.var_d07937101f7ccc9f != activeplayers.size) {
      if(var_3f85e4df1ef10b02) {
        randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
        var_52cd2a1b1fee4268 = getclosestpointonnavmesh(randompoint);

        if(!var_52cd2a1b1fee4268) {
          var_52cd2a1b1fee4268 = self.var_4827856486127f11.var_8b6823e8677d5878;
        }

        var_52cd2a1b1fee4268 = utility::drop_to_ground(var_52cd2a1b1fee4268);
      } else {
        var_abdf0c3dfc312feb = rotatepointaroundvector((0, 0, 1), var_17530d9e25ed70e2, var_adfac6b0273b6ad);
        var_52cd2a1b1fee4268 = utility::drop_to_ground(getclosestpointonnavmesh(playertarget.origin + self.var_86090ad5aee7bdd9 * var_abdf0c3dfc312feb));
      }
    } else if(i > activeplayers.size - 1 && self.var_d07937101f7ccc9f != activeplayers.size) {
      if(var_3f85e4df1ef10b02) {
        randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
        var_52cd2a1b1fee4268 = getclosestpointonnavmesh(randompoint);

        if(!var_52cd2a1b1fee4268) {
          var_52cd2a1b1fee4268 = self.var_4827856486127f11.var_8b6823e8677d5878;
        }

        var_52cd2a1b1fee4268 = utility::drop_to_ground(var_52cd2a1b1fee4268);
      } else {
        var_a29724aa9b8abd7d = rotatepointaroundvector((0, 0, 1), var_17530d9e25ed70e2, var_adfac6b0273b6ad * -1);
        var_52cd2a1b1fee4268 = utility::drop_to_ground(getclosestpointonnavmesh(playertarget.origin + self.var_86090ad5aee7bdd9 * var_a29724aa9b8abd7d));
      }
    } else {
      if(var_3f85e4df1ef10b02) {
        randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
        var_52cd2a1b1fee4268 = getclosestpointonnavmesh(randompoint);

        if(!var_52cd2a1b1fee4268) {
          var_52cd2a1b1fee4268 = self.var_4827856486127f11.var_8b6823e8677d5878;
        }

        var_52cd2a1b1fee4268 = utility::drop_to_ground(var_52cd2a1b1fee4268);
      } else {
        var_52cd2a1b1fee4268 = utility::drop_to_ground(getclosestpointonnavmesh(playertarget.origin + self.var_86090ad5aee7bdd9 * var_17530d9e25ed70e2));
      }

      self.var_e933ab5e6490275++;
    }
  }

  self.var_f67f91df3faf9e3f++;
  return var_52cd2a1b1fee4268;
}

function private function_8bbe02be5742aadb(var_52cd2a1b1fee4268, spawnangles) {
  self endon(#"death");
  assert(isDefined(self.var_14ff3d060de7c5f7), "<dev string:xdc>");
  Tornado = utility::spawn_model(self.var_14ff3d060de7c5f7, var_52cd2a1b1fee4268, spawnangles ?? (0, 0, 0));

  if(!isDefined(self.var_2d19329c64eab014)) {
    self.var_2d19329c64eab014 = [];
  }

  self.var_2d19329c64eab014[self.var_2d19329c64eab014.size] = Tornado;
  Tornado.owner = self;
  Tornado.team = self.team;
  Tornado.speed = self.var_b90aaedb81c8d467[self.var_aaa137c3d26e323e - 1];
  Tornado.basespeed = Tornado.speed;
  Tornado.offsetdirection = self.var_1aae8b7acfda8c13 % 3;
  self.var_1aae8b7acfda8c13++;
  Tornado setscriptablepartstate("impact", "on");
  wait 0.1;
  Tornado setscriptablepartstate("base", "move");
  Tornado thread function_b9f608fec11a7545();
  Tornado thread function_8fcd7b9af5e7db0();
  Tornado thread function_3b166c3580f9c68a();
  Tornado thread function_fd82795a07690997();
  Tornado thread function_6286715cb1353030();
  Tornado thread function_e6cc75409d57e9a0();
  return Tornado;
}

function private function_b9f608fec11a7545() {
  self endon(#"death");
  self.owner endon(#"death");
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = var_89546108fbcc3ad2.owner;

  while(true) {
    if(var_89546108fbcc3ad2.var_1887aca4206260e6) {
      wait 0.1;
      continue;
    }

    potentialtarget = undefined;
    closestdistsq = undefined;
    var_c962ec5b95a1cf0 = getdvarint(@ "hash_710214172cd8c65d", 1);
    var_ac1ba83c9e0a6a2d = var_50ae732bcc047b35 function_f017e352a29a57a1(var_89546108fbcc3ad2.origin, var_50ae732bcc047b35.var_a4af7d404c2a92a5, var_c962ec5b95a1cf0);

    if(var_ac1ba83c9e0a6a2d.size > 0) {
      foreach(var_6a489cc91ef7ba in var_ac1ba83c9e0a6a2d) {
        if(!var_89546108fbcc3ad2 function_cb7590cfaf46aded(var_6a489cc91ef7ba)) {
          continue;
        }

        var_3e4d67be86840ef8 = distancesquared(var_6a489cc91ef7ba.origin, var_89546108fbcc3ad2.origin);

        if(!closestdistsq || var_3e4d67be86840ef8 < closestdistsq) {
          potentialtarget = var_6a489cc91ef7ba;
          closestdistsq = var_3e4d67be86840ef8;
        }
      }

      if(potentialtarget) {
        var_89546108fbcc3ad2 function_89e1dbd92afdad33(potentialtarget);
      }
    }

    wait 0.1;
  }
}

function private function_cb7590cfaf46aded(var_6a489cc91ef7ba) {
  if(!isPlayer(var_6a489cc91ef7ba) || isai(var_6a489cc91ef7ba) || !isDefined(var_6a489cc91ef7ba.team) || var_6a489cc91ef7ba.team == self.team) {
    return false;
  }

  var_89546108fbcc3ad2 = self;

  if(isDefined(var_6a489cc91ef7ba.var_df84ed0d5103a89a) && var_6a489cc91ef7ba.var_df84ed0d5103a89a != var_89546108fbcc3ad2) {
    if(distancesquared(var_89546108fbcc3ad2.origin, var_6a489cc91ef7ba.origin) >= distancesquared(var_6a489cc91ef7ba.var_df84ed0d5103a89a.origin, var_6a489cc91ef7ba.origin)) {
      return false;
    }
  }

  if(var_89546108fbcc3ad2.var_1887aca4206260e6 && var_6a489cc91ef7ba == var_89546108fbcc3ad2.var_abd905c22192cba8) {
    return false;
  }

  return true;
}

function private function_89e1dbd92afdad33(player) {
  var_89546108fbcc3ad2 = self;

  if(isDefined(player)) {
    if(isDefined(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53) && player != var_89546108fbcc3ad2.var_d5fa49c17f6e9c53) {
      var_89546108fbcc3ad2 function_385d5746703d4a6a();
    }

    var_89546108fbcc3ad2.var_d5fa49c17f6e9c53 = player;
    player.var_df84ed0d5103a89a = var_89546108fbcc3ad2;

    if(!isDefined(var_89546108fbcc3ad2.var_4b79f02d647a0220) || distancesquared(var_89546108fbcc3ad2.var_4b79f02d647a0220, player.origin) > 4000) {
      var_89546108fbcc3ad2.var_4b79f02d647a0220 = player.origin;
      var_89546108fbcc3ad2 notify(#"seek_new_target");
    }
  }
}

function private function_385d5746703d4a6a() {
  var_89546108fbcc3ad2 = self;

  if(!isDefined(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53)) {
    return;
  }

  var_89546108fbcc3ad2.var_d5fa49c17f6e9c53.var_df84ed0d5103a89a = undefined;
  var_89546108fbcc3ad2.var_d5fa49c17f6e9c53 = undefined;
  var_89546108fbcc3ad2.var_4b79f02d647a0220 = undefined;
}

function private function_8fcd7b9af5e7db0() {
  self endon(#"death");
  self.owner endon(#"death");
  var_89546108fbcc3ad2 = self;
  var_89546108fbcc3ad2.destination = function_72eb7c7f40b0d612();
  var_89546108fbcc3ad2 thread function_5a2552a24a760745();
  var_89546108fbcc3ad2 thread function_af4ad618616bae1();
  var_89546108fbcc3ad2 thread function_82dd2efdfebdceb();
  var_89546108fbcc3ad2 thread function_a474d6fecc058b1d();

  while(true) {
    function_817866302340a75();
    result = var_89546108fbcc3ad2 utility::waittill_any_timeout(60, "seek_new_target", "reached_destination", "stuck_seeking_target");

    if(result == "reached_destination" || result == "seek_new_target") {
      var_89546108fbcc3ad2.destination = function_72eb7c7f40b0d612();
    }

    function_8a6daf5fd07c3b65();

    if(result == "<dev string:x116>" || result == "<dev string:x12a>") {
      function_122fa5a6988de19f("<dev string:x13a>");
      continue;
    }

    if(result == "<dev string:x155>") {
      function_122fa5a6988de19f("<dev string:x16a>");
    }
  }
}

function private function_72eb7c7f40b0d612() {
  var_d730cbdee7f394c2 = 10;
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = var_89546108fbcc3ad2.owner;

  if(var_89546108fbcc3ad2.var_1887aca4206260e6 && var_89546108fbcc3ad2.var_abd905c22192cba8) {
    return var_89546108fbcc3ad2 function_385ae2ffcafd7280(var_89546108fbcc3ad2.var_abd905c22192cba8);
  }

  if(isalive(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53) && !var_89546108fbcc3ad2.var_d5fa49c17f6e9c53.var_f468cf5c9e75db1) {
    return var_89546108fbcc3ad2.var_d5fa49c17f6e9c53.origin;
  }

  for(i = 0; i < var_d730cbdee7f394c2; i++) {
    var_65247e74fbc0419d = var_89546108fbcc3ad2 function_4aad082baf252738(var_50ae732bcc047b35.var_15b01419a0d56fdc.var_6ffdf2ceff7e2473, var_50ae732bcc047b35.tornadodamageradius + var_50ae732bcc047b35.var_522fe5be5b52b8df) ? var_89546108fbcc3ad2.origin : var_50ae732bcc047b35.var_15b01419a0d56fdc.var_6ffdf2ceff7e2473;
    var_ec66870bc15714d4 = getrandomnavpoint(var_65247e74fbc0419d, var_50ae732bcc047b35.var_15b01419a0d56fdc.var_38aa3f2c3b2291e9);

    if(isDefined(var_ec66870bc15714d4) && !var_89546108fbcc3ad2 function_4aad082baf252738(var_ec66870bc15714d4, var_50ae732bcc047b35.tornadodamageradius + var_50ae732bcc047b35.var_522fe5be5b52b8df)) {
      return var_ec66870bc15714d4;
    }
  }

  if(!var_89546108fbcc3ad2 function_4aad082baf252738(var_50ae732bcc047b35.var_15b01419a0d56fdc.var_6ffdf2ceff7e2473, var_50ae732bcc047b35.tornadodamageradius + var_50ae732bcc047b35.var_522fe5be5b52b8df)) {
    return var_89546108fbcc3ad2.origin;
  }
}

function private function_4aad082baf252738(pos, var_f4d8d0c3f40d993c) {
  foreach(TALISMAN in level.var_dd5901c8d0def54b.var_fc6581781f302d0e) {
    if(TALISMAN.state == "active" && distancesquared(pos, TALISMAN.scriptable.origin) <= squared(var_f4d8d0c3f40d993c + 240)) {
      return true;
    }
  }

  return false;
}

function private function_6286715cb1353030() {
  self notify(#"hash_807e9ba044a7ba2d");
  self endon(#"hash_807e9ba044a7ba2d");
  self endon(#"death");
  self endon(#"hash_c2f97cd42822cf3d");
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = var_89546108fbcc3ad2.owner;

  while(true) {
    TALISMAN = undefined;
    level waittill(#"hash_7748191fb2849b3b", TALISMAN);

    if(!TALISMAN) {
      continue;
    }

    var_26ea947b7089df3b = TALISMAN.scriptable.origin;

    if(distance2dsquared(var_89546108fbcc3ad2.origin, var_26ea947b7089df3b) < squared(240) || distance2dsquared(var_89546108fbcc3ad2.anchorent.origin, var_26ea947b7089df3b) < squared(240)) {
      var_50ae732bcc047b35 function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2);
      return;
    }

    if(isDefined(var_89546108fbcc3ad2.destination) && distance2dsquared(var_89546108fbcc3ad2.destination, var_26ea947b7089df3b) < squared(240)) {
      var_89546108fbcc3ad2 function_385d5746703d4a6a();
      var_89546108fbcc3ad2 notify(#"seek_new_target");
    }
  }
}

function private function_5a2552a24a760745() {
  self notify(#"hash_46c75a7fa9ea34a2");
  self endon(#"hash_46c75a7fa9ea34a2");
  self endon(#"death");
  var_89546108fbcc3ad2 = self;

  while(true) {
    if(isDefined(var_89546108fbcc3ad2.destination) && distancesquared(var_89546108fbcc3ad2.origin, var_89546108fbcc3ad2.destination) < 400) {
      var_89546108fbcc3ad2 notify(#"reached_destination");
    }

    if(isDefined(var_89546108fbcc3ad2.anchorent) && isDefined(var_89546108fbcc3ad2.destination) && distancesquared(var_89546108fbcc3ad2.anchorent.origin, var_89546108fbcc3ad2.destination) < 400) {
      var_89546108fbcc3ad2 notify(#"reached_destination");
    }

    wait 0.5;
  }
}

function private function_af4ad618616bae1() {
  self notify(#"hash_4d6c9a352a398e7c");
  self endon(#"hash_4d6c9a352a398e7c");
  self endon(#"death");
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;
  var_72abf532b2dda3a7 = getdvarint(@ "hash_66c9934511430732", 100);
  var_588879b2b78e2267 = getdvarint(@ "hash_169fa59344eccdd4", 1000);
  var_887093f10ed79140 = getdvarint(@ "hash_15aa17a786b7ecd4", 10000);
  var_96c166b725f23d7f = getdvarint(@ "hash_d0654444f6b31744", 5);
  curtime = gettime();
  var_5dd94ba48e71295b = var_89546108fbcc3ad2.origin;
  stucktime = curtime;
  var_88a2d2b6b154e2fb = curtime;
  var_2ba0b97e19df6a5d = 0;
  var_a318e640346aa041 = 0;

  while(true) {
    var_2ba0b97e19df6a5d += distance(var_5dd94ba48e71295b, var_89546108fbcc3ad2.origin);
    var_5dd94ba48e71295b = var_89546108fbcc3ad2.anchorent.origin ?? var_89546108fbcc3ad2.origin;
    curtime = gettime();

    if(curtime > stucktime + var_588879b2b78e2267) {
      stucktime = curtime;
      var_2ba0b97e19df6a5d = 0;
      var_a318e640346aa041++;

      if(var_a318e640346aa041 > var_96c166b725f23d7f) {
        var_50ae732bcc047b35 function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2);
        return;
      } else {
        var_89546108fbcc3ad2 notify(#"stuck_seeking_target");
      }
    } else if(curtime > var_88a2d2b6b154e2fb + var_887093f10ed79140) {
      var_50ae732bcc047b35 function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2);
      return;
    }

    if(var_2ba0b97e19df6a5d > var_72abf532b2dda3a7) {
      stucktime = curtime;
      var_2ba0b97e19df6a5d = 0;
      var_a318e640346aa041 = 0;
    }

    if(isalive(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53)) {
      var_88a2d2b6b154e2fb = curtime;

      if(distancesquared(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53.origin, var_89546108fbcc3ad2.origin) < var_50ae732bcc047b35.var_a221500bc6423651 || isDefined(var_89546108fbcc3ad2.anchorent) && distancesquared(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53.origin, var_89546108fbcc3ad2.anchorent.origin) < var_50ae732bcc047b35.var_a221500bc6423651) {
        stucktime = curtime;
      }
    }

    wait 0.2;
  }
}

function private function_82dd2efdfebdceb() {
  self endon(#"death");
  self.owner endon(#"death");
  var_7796b1817ac9fa60 = getdvarfloat(@ "hash_6b24aa669509e982", 3);
  var_a7553f503eb8c176 = getdvarfloat(@ "hash_f1856e062beacacd", 0.5);
  var_89546108fbcc3ad2 = self;
  var_89546108fbcc3ad2.var_25d18cb99405e382 = var_89546108fbcc3ad2.owner.var_522fe5be5b52b8df;
  var_89546108fbcc3ad2.var_fc22d93af32b62b9 = rotatepointaroundvector((0, 0, 1), (var_89546108fbcc3ad2.var_25d18cb99405e382, 0, 0), randomfloat(360));

  while(true) {
    var_daa590b83d7e972 = length(var_89546108fbcc3ad2.var_fc22d93af32b62b9);

    if(abs(var_daa590b83d7e972 - var_89546108fbcc3ad2.var_25d18cb99405e382) > var_a7553f503eb8c176) {
      if(var_89546108fbcc3ad2.var_25d18cb99405e382 <= 0) {
        var_89546108fbcc3ad2.var_fc22d93af32b62b9 = (0, 0, 0);
      } else if(var_daa590b83d7e972 > 0.01) {
        var_89546108fbcc3ad2.var_fc22d93af32b62b9 = vectorNormalize(var_89546108fbcc3ad2.var_fc22d93af32b62b9) * var_89546108fbcc3ad2.var_25d18cb99405e382;
      } else {
        var_89546108fbcc3ad2.var_fc22d93af32b62b9 = (var_89546108fbcc3ad2.var_25d18cb99405e382, 0, 0);
      }
    }

    var_89546108fbcc3ad2.var_fc22d93af32b62b9 = rotatepointaroundvector((0, 0, 1), var_89546108fbcc3ad2.var_fc22d93af32b62b9, var_7796b1817ac9fa60);
    waitframe();
  }
}

function private function_a474d6fecc058b1d() {
  self notify(#"hash_ea5d1e28e50f60fc");
  self endon(#"hash_ea5d1e28e50f60fc");
  self endon(#"death");
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;

  while(true) {
    var_9eee70b7611aa079 = 0;

    foreach(TALISMAN in level.var_dd5901c8d0def54b.var_fc6581781f302d0e) {
      if(TALISMAN.state == "active" && distance2dsquared(var_89546108fbcc3ad2.origin, TALISMAN.scriptable.origin) < squared(var_50ae732bcc047b35.tornadodamageradius + 240)) {
        var_9eee70b7611aa079 = 1;
        break;
      }
    }

    var_89546108fbcc3ad2.var_25d18cb99405e382 = var_9eee70b7611aa079 ? 0 : var_50ae732bcc047b35.var_522fe5be5b52b8df;
    waitframe();
  }
}

function private function_817866302340a75() {
  var_89546108fbcc3ad2 = self;
  function_f1dacb7ed52e58fb();

  if(var_89546108fbcc3ad2.var_8f61e3baa2dcac8d) {
    var_89546108fbcc3ad2.destination = var_89546108fbcc3ad2.var_8f61e3baa2dcac8d;
  }

  if(!isDefined(var_89546108fbcc3ad2.destination)) {
    return;
  }

  var_7e6bd1eb3e9b960 = function_f0a5665d6c4c1d7d(var_89546108fbcc3ad2.destination);

  function_6bedaf5c1ad1100f(var_7e6bd1eb3e9b960);

  disttodest = distance(var_89546108fbcc3ad2.origin, var_7e6bd1eb3e9b960);
  pointspacing = disttodest < 500 ? disttodest / 10 : 50;

  if(disttodest > 4000) {
    var_7e6bd1eb3e9b960 = var_89546108fbcc3ad2.origin + vectorNormalize(var_7e6bd1eb3e9b960 - var_89546108fbcc3ad2.origin) * 4000 * 0.5;
  }

  if(!isDefined(var_89546108fbcc3ad2.anchorent)) {
    var_89546108fbcc3ad2.anchorent = var_89546108fbcc3ad2 utility::spawn_tag_origin();
  }

  splinepoints = var_89546108fbcc3ad2.anchorent findsplinepath(getclosestpointonnavmesh(var_89546108fbcc3ad2.anchorent.origin), getclosestpointonnavmesh(var_7e6bd1eb3e9b960), 200, 200, pointspacing, anglesToForward(var_89546108fbcc3ad2.anchorent.angles), (0, 0, 0), 100, 0.25, 0, "small_veh_jump", undefined, 0, 2);

  if(!splinepoints || splinepoints.size <= 2) {
    return;
  }

  if(splinepoints.size >= 48) {
    splinepoints = utility::array_slice(splinepoints, 0, 47);
  }

  splinepoints[splinepoints.size - 1] = undefined;
  var_dcfed6d41060c405 = function_43f8b1e8138fb1d4(splinepoints, var_89546108fbcc3ad2.speed);

  if(var_dcfed6d41060c405) {
    var_89546108fbcc3ad2.anchorent notify(#"stop_curve");
    var_89546108fbcc3ad2.anchorent thread utility::function_2159dd4196ff4b81(splinepoints, var_dcfed6d41060c405, 1, 1, 1, 0.5, 0.5, getdvarint(@ "hash_eb616e38b746993"));

    if(!var_89546108fbcc3ad2.var_75af098b6a153562) {
      var_89546108fbcc3ad2.var_75af098b6a153562 = 1;
      var_89546108fbcc3ad2 thread function_bef77f900cac0334(var_89546108fbcc3ad2.anchorent);
    }

    var_89546108fbcc3ad2.destination = splinepoints[splinepoints.size - 1];
  }
}

function private function_bef77f900cac0334(anchorent) {
  self endon(#"death");
  var_89546108fbcc3ad2 = self;

  while(true) {
    if(isDefined(anchorent) && isDefined(var_89546108fbcc3ad2.var_fc22d93af32b62b9)) {
      var_89546108fbcc3ad2.origin = anchorent.origin + var_89546108fbcc3ad2.var_fc22d93af32b62b9;
    }

    waitframe();
  }
}

function private function_f1dacb7ed52e58fb() {
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;

  if(!isalive(var_89546108fbcc3ad2.var_d5fa49c17f6e9c53)) {
    var_89546108fbcc3ad2.speed = var_89546108fbcc3ad2.basespeed;
    return;
  }

  var_af9ead3948ec52f0 = distance(var_89546108fbcc3ad2.origin, var_89546108fbcc3ad2.var_d5fa49c17f6e9c53.origin);
  speedmult = math::remap(clamp(var_af9ead3948ec52f0, var_50ae732bcc047b35.var_ce6e5d33ab5ea76a, var_50ae732bcc047b35.var_ef2f055a632af5b4), var_50ae732bcc047b35.var_ce6e5d33ab5ea76a, var_50ae732bcc047b35.var_ef2f055a632af5b4, var_50ae732bcc047b35.var_ea022a0944ad3fcc, var_50ae732bcc047b35.var_adca1a32a7df5d82);
  var_89546108fbcc3ad2.speed = var_89546108fbcc3ad2.basespeed * speedmult;
}

function private function_f0a5665d6c4c1d7d(destination) {
  var_8865056b23df3cb3 = 0.3;
  var_9210fe7c265ddec0 = 50;
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;

  if(var_89546108fbcc3ad2.offsetdirection == 2) {
    return destination;
  }

  disttotarget = distance(var_89546108fbcc3ad2.origin, destination);

  if(disttotarget <= var_50ae732bcc047b35.var_707c906407d968a4) {
    return destination;
  }

  var_168f213da8ff3c2d = math::remap(clamp(disttotarget, var_50ae732bcc047b35.var_707c906407d968a4, var_50ae732bcc047b35.var_10c97cdb05c79ce1), var_50ae732bcc047b35.var_707c906407d968a4, var_50ae732bcc047b35.var_10c97cdb05c79ce1, 0, 1);
  dirtotarget = vectorNormalize(destination - var_89546108fbcc3ad2.origin);
  var_6c85a309ebde60f9 = vectorcross(dirtotarget, (0, 0, 1));
  offsetamount = var_50ae732bcc047b35.var_c4bd7e49583497f4 * var_168f213da8ff3c2d;

  if(var_89546108fbcc3ad2.offsetdirection == 0) {
    offsetamount *= -1;
  }

  if(!var_6c85a309ebde60f9 || !offsetamount) {
    return destination;
  }

  newdestination = destination + var_6c85a309ebde60f9 * offsetamount;
  navtraceresult = navtrace(var_89546108fbcc3ad2.origin, newdestination, undefined, 1);

  if(navtraceresult["fraction"] < 1) {
    if(navtraceresult["fraction"] > var_8865056b23df3cb3) {
      newdestination = navtraceresult["position"] - var_6c85a309ebde60f9 * var_9210fe7c265ddec0;
    } else {
      return destination;
    }
  }

  navpoint = utility::drop_to_ground(getclosestpointonnavmesh(newdestination, var_89546108fbcc3ad2.origin));
  return navpoint ?? destination;
}

function private function_43f8b1e8138fb1d4(splinepoints, speed) {
  if(splinepoints.size < 2) {
    return 0;
  }

  time = 0;

  for(i = 0; i < splinepoints.size - 1; i++) {
    time += max(distance(splinepoints[i], splinepoints[i + 1]) / speed, 0.05);
  }

  return time;
}

function private function_3b166c3580f9c68a() {
  self endon(#"death");
  self endon(#"hash_c2f97cd42822cf3d");
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;
  var_ea37a8ad41387350 = [];
  var_2aee8bcbeff7f5c2 = var_50ae732bcc047b35.var_360dda343f526300;
  warningradius = var_50ae732bcc047b35.var_dd99906788c15b95;

  while(true) {
    wait 1;

    foreach(player in level.players) {
      if(player.var_f71c86cc6fcf9cd == self) {
        if(distance2dsquared(var_89546108fbcc3ad2.origin, player.origin) >= var_50ae732bcc047b35.var_982244ebf9619479) {
          var_f11557bc9c349a62 = 0;

          foreach(var_3d7d741ae4f95330 in var_50ae732bcc047b35.var_2d19329c64eab014) {
            if(isDefined(var_3d7d741ae4f95330) && var_3d7d741ae4f95330 != self) {
              if(distance2dsquared(var_3d7d741ae4f95330.origin, player.origin) < var_50ae732bcc047b35.var_982244ebf9619479) {
                var_f11557bc9c349a62 = 1;
                break;
              }
            }
          }

          if(!var_f11557bc9c349a62) {
            var_89546108fbcc3ad2 function_bbf665e055741600(player, "off");
          }

          player.var_f71c86cc6fcf9cd = undefined;

          if(player.var_754003c0046ec31b == self) {
            player.var_754003c0046ec31b = undefined;
          }

          var_ea37a8ad41387350[player getentitynumber()] = undefined;
        }
      }
    }

    var_5d15b8101cf0a2de = getplayersinradius(var_89546108fbcc3ad2.origin, warningradius);

    foreach(var_b69923574b3576d1 in var_5d15b8101cf0a2de) {
      if(!isalive(var_b69923574b3576d1) || var_b69923574b3576d1.inlaststand || !var_b69923574b3576d1 val::get("damage")) {
        continue;
      }

      if(var_89546108fbcc3ad2 function_45616b11354d9804(var_b69923574b3576d1)) {
        var_89546108fbcc3ad2 function_bbf665e055741600(var_b69923574b3576d1, "damage");
        var_b69923574b3576d1.var_f71c86cc6fcf9cd = self;
        entitynum = var_b69923574b3576d1 getentitynumber();
        var_92945b343e21d97c = !isDefined(var_ea37a8ad41387350[entitynum]) || utility::time_has_passed(var_ea37a8ad41387350[entitynum], var_2aee8bcbeff7f5c2);

        if((!isDefined(var_b69923574b3576d1.var_754003c0046ec31b) || var_b69923574b3576d1.var_754003c0046ec31b == self) && var_92945b343e21d97c) {
          var_b69923574b3576d1.var_754003c0046ec31b = self;

          if(!isDefined(var_ea37a8ad41387350[entitynum])) {
            var_ea37a8ad41387350[entitynum] = gettime();
          }

          damage = var_89546108fbcc3ad2 function_759fe0ba1b51378c(var_ea37a8ad41387350[entitynum]);
          var_925aac12b2c9ae62 = var_50ae732bcc047b35.var_a5a4e39aeb96e4ad;
          var_50ae732bcc047b35.var_a5a4e39aeb96e4ad = (var_925aac12b2c9ae62 ?? 1) * var_50ae732bcc047b35.var_a5a4e39aeb96e4ad;
          var_b69923574b3576d1 dodamage(damage, var_89546108fbcc3ad2.origin, var_50ae732bcc047b35, var_89546108fbcc3ad2, "MOD_ELEMENTAL_FIRE");
          var_50ae732bcc047b35.var_a5a4e39aeb96e4ad = var_925aac12b2c9ae62;
          level callback::callback("on_hornet_boss_tornado_damage_vo", {
            #player: var_b69923574b3576d1
          });

          if(!var_b69923574b3576d1.var_fdd36d6374b9f823) {
            var_b69923574b3576d1 shellshock_utility::_shellshock(%"hash_3e853b61f7d7058a", #"damage", 1.5);
            var_b69923574b3576d1 function_458830bd71386a04(var_50ae732bcc047b35, var_89546108fbcc3ad2.origin, var_50ae732bcc047b35.var_98715bf756ba6514, var_50ae732bcc047b35.var_e82e63f50a607637);
            var_89546108fbcc3ad2 notify(#"hash_558593d6b115229b", var_b69923574b3576d1);
          }
        }

        continue;
      }

      var_89546108fbcc3ad2 function_bbf665e055741600(var_b69923574b3576d1, "warn");
      var_b69923574b3576d1.var_f71c86cc6fcf9cd = self;

      if(var_b69923574b3576d1.var_754003c0046ec31b == self) {
        var_b69923574b3576d1.var_754003c0046ec31b = undefined;
      }

      var_ea37a8ad41387350[var_b69923574b3576d1 getentitynumber()] = undefined;
    }
  }
}

function private function_bbf665e055741600(player, state) {
  if(player.var_a5f922ce61fbfb77 != state) {
    player.var_a5f922ce61fbfb77 = state;
    player utility::function_7c10ea82c1e305b8("flame_tornado", state);
  }
}

function private function_45616b11354d9804(player) {
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;

  if(distance2dsquared(var_89546108fbcc3ad2.origin, player.origin) >= var_50ae732bcc047b35.var_5f9cdcd6bbc3841c) {
    return false;
  }

  heightdiff = player.origin[2] - var_89546108fbcc3ad2.origin[2];
  return heightdiff < var_50ae732bcc047b35.var_e6a8c182f0e6901d;
}

function private function_759fe0ba1b51378c(starttime) {
  var_50ae732bcc047b35 = self.owner;
  basedamage = var_50ae732bcc047b35.var_425c09d6e8bf4c43;
  var_b74178279ac39879 = (gettime() - starttime) / 1000;

  if(var_b74178279ac39879 <= var_50ae732bcc047b35.var_988e1bfb776e699b) {
    return basedamage;
  }

  return basedamage * self.owner.var_d9037c74882a3b18;
}

function private function_458830bd71386a04(var_50ae732bcc047b35, var_a0f576b42874afc9, var_2a9889351e7486b5, var_e5070b52534334ac) {
  var_47034541e404cfc2 = vectornormalize2(self.origin - var_a0f576b42874afc9);

  if(length(var_47034541e404cfc2) == 0) {
    var_47034541e404cfc2 = vectornormalize2(self.origin - var_50ae732bcc047b35.origin);
  }

  var_103add71c72eba2f = vectorcross(var_47034541e404cfc2, (0, 0, 1));
  var_2a9889351e7486b5 = getdvarfloat(@ "hash_21bfc2f5f654ff20", var_2a9889351e7486b5);
  var_e5070b52534334ac = getdvarfloat(@ "hash_63a5c8451997935d", var_e5070b52534334ac);
  var_e404e8a66729064f = rotatepointaroundvector(var_103add71c72eba2f, var_47034541e404cfc2, var_2a9889351e7486b5);
  self knockback(var_e404e8a66729064f, var_e5070b52534334ac, 1);
  thread function_fd8e17b0f00a4575(var_50ae732bcc047b35);
}

function private function_fd8e17b0f00a4575(var_50ae732bcc047b35) {
  self endon(#"death");
  var_f07ec2e26d68259f = 0.3;
  var_32122529ed44c380 = 1.5;
  self.var_fdd36d6374b9f823 = 1;
  wait var_f07ec2e26d68259f;

  if(isalive(self)) {
    while(!self isonground()) {
      waitframe();
    }
  }

  if(isalive(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"stop_current_movement_prediction");
  }

  if(isalive(self)) {
    wait var_32122529ed44c380;
  }

  self.var_fdd36d6374b9f823 = undefined;
}

function private function_fd82795a07690997() {
  self endon(#"death");
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = self.owner;
  wait var_50ae732bcc047b35.var_f8e129e8b7f6ba01;
  var_50ae732bcc047b35 function_e8a0b1a5c4fae6e2(var_89546108fbcc3ad2);
}

function private function_e6cc75409d57e9a0() {
  self notify(#"hash_eb80c0b9b3586a8c");
  self endon(#"hash_eb80c0b9b3586a8c");
  self endon(#"death");
  self endon(#"hash_c2f97cd42822cf3d");
  var_89546108fbcc3ad2 = self;

  while(true) {
    var_89546108fbcc3ad2 waittill(#"hash_558593d6b115229b", hitplayer);

    if(var_89546108fbcc3ad2.var_1887aca4206260e6) {
      continue;
    }

    var_89546108fbcc3ad2.var_1887aca4206260e6 = 1;
    var_89546108fbcc3ad2.var_abd905c22192cba8 = hitplayer;
    var_89546108fbcc3ad2 function_385d5746703d4a6a();
    var_89546108fbcc3ad2 notify(#"seek_new_target");
    wait 5;
    var_89546108fbcc3ad2.var_1887aca4206260e6 = undefined;
    var_89546108fbcc3ad2.var_abd905c22192cba8 = undefined;
  }
}

function private function_385ae2ffcafd7280(hitplayer) {
  var_6a5083523ffc3e81 = 10;
  var_89546108fbcc3ad2 = self;
  var_50ae732bcc047b35 = var_89546108fbcc3ad2.owner;
  var_c7c7f21154747ad5 = squared(var_50ae732bcc047b35.var_e54cb8ede5cf2011);

  for(i = 0; i < var_6a5083523ffc3e81; i++) {
    var_65247e74fbc0419d = var_50ae732bcc047b35.var_15b01419a0d56fdc.var_6ffdf2ceff7e2473;
    var_ec66870bc15714d4 = getrandomnavpoint(var_65247e74fbc0419d, var_50ae732bcc047b35.var_15b01419a0d56fdc.var_38aa3f2c3b2291e9);

    if(!var_ec66870bc15714d4) {
      continue;
    }

    var_76fb29413aefbab4 = 1;

    foreach(player in level.players) {
      if(isalive(player) && distancesquared(var_ec66870bc15714d4, player.origin) < var_c7c7f21154747ad5) {
        var_76fb29413aefbab4 = 0;
        break;
      }
    }

    if(var_76fb29413aefbab4 && !var_89546108fbcc3ad2 function_4aad082baf252738(var_ec66870bc15714d4, var_50ae732bcc047b35.tornadodamageradius + var_50ae732bcc047b35.var_522fe5be5b52b8df)) {
      return var_ec66870bc15714d4;
    }
  }

  if(isDefined(hitplayer)) {
    var_f0f4cc97d1d28b1d = vectornormalize2(var_89546108fbcc3ad2.origin - hitplayer.origin);

    if(length(var_f0f4cc97d1d28b1d) < 0.01) {
      randomangle = randomfloat(360);
      var_f0f4cc97d1d28b1d = (cos(randomangle), sin(randomangle), 0);
    }

    var_191f0bfb1ba7af49 = var_89546108fbcc3ad2.origin + var_f0f4cc97d1d28b1d * var_50ae732bcc047b35.var_e54cb8ede5cf2011;
    navpoint = utility::drop_to_ground(getclosestpointonnavmesh(var_191f0bfb1ba7af49, var_89546108fbcc3ad2.origin));

    if(navpoint && !var_89546108fbcc3ad2 function_4aad082baf252738(navpoint, var_50ae732bcc047b35.tornadodamageradius + var_50ae732bcc047b35.var_522fe5be5b52b8df)) {
      return navpoint;
    }
  }

  return var_50ae732bcc047b35.var_15b01419a0d56fdc.var_6ffdf2ceff7e2473;
}

function function_6f9caac5837a4d5d(taskid, params) {
  return self.var_aaa137c3d26e323e >= (self.var_8c04f7c1944e758 ?? 2);
}

function function_1cb2023a9be7540f(taskid, params) {
  var_4179dcbac8fecb02 = gettime() - (self.var_6a8cf624c493c50b ?? 0);
  var_68111c688f4f153b = clamp(math::remap(var_4179dcbac8fecb02, 0, utility::function_4b74c15943231980(self.var_9596e7e00a4fa254), 0, 1), 0, 1);
  return var_68111c688f4f153b;
}

function function_ed516f5f939ae3b3(taskid, params) {
  var_401071f96cde8f51 = 0;

  foreach(var_2bdea747682d42f1 in self.var_f9e48b7ff2c39654) {
    if(var_2bdea747682d42f1 == "winged_torando_attack") {
      var_401071f96cde8f51++;
    }
  }

  var_9a48b1aac439ed1d = clamp(math::remap(var_401071f96cde8f51, 3, 0, 0, 1), 0, 1);
  return var_9a48b1aac439ed1d;
}

function function_395326b6ec8300ee() {
  devgui::function_9082edeb5db93280("<dev string:x17c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x193>", "<dev string:x1ac>", &function_b48efaad2a5ab789);
  devgui::function_77df7fe7dd273e10();
}

function function_b48efaad2a5ab789(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1c5>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"hash_ada976f961789ad1");
  }
}

function private function_122fa5a6988de19f(message) {
  if(getdvarint(@ "hash_eb616e38b746993")) {
    iprintln(self getentitynumber() + "<dev string:x1d2>" + message);
  }
}

function private function_8a6daf5fd07c3b65() {
  if(getdvarint(@ "hash_eb616e38b746993") && isDefined(self.destination)) {
    sphere(self.destination, 10, (1, 0, 0), 0, 30);
  }
}

function private function_6bedaf5c1ad1100f(var_37cdccfbecf4cfb4) {
  if(!getdvarint(@ "hash_eb616e38b746993")) {
    return;
  }

  line(self.origin, var_37cdccfbecf4cfb4, (1, 1, 0), 1, 30);

  switch (self.offsetdirection) {
    case 0:
      color = (1, 0, 0);
      break;
    case 1:
      color = (0, 1, 0);
      break;
    default:
      color = (0, 0, 1);
      break;
  }

  sphere(var_37cdccfbecf4cfb4, 30, color, 1);

  if(isDefined(self.destination)) {
    sphere(self.destination, 20, (1, 1, 1), 1);
  }
}

# /