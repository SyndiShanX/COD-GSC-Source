/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2734ab7e314a0bd3.gsc
**********************************************/

#using script_689b4e6de3cb80e2;
#using script_ac28d65e8605696;
#using script_e92a9717969a5cd;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_80b5d0906f9b8d55;

function private autoexec __init__system__() {
  system::register(#"europa_hover", undefined, undefined, &post_main);
}

function post_main() {
  callback::add(#"hash_beea74f72e2a35fe", &function_30a54a76e70d19c5);

  devgui_init();
}

function function_30a54a76e70d19c5(params) {
  if(!level callback::exists(#"player_vehicle_enter", &function_b606c696d78e71e6)) {
    level callback::add(#"player_vehicle_enter", &function_b606c696d78e71e6);
  }

  if(!level callback::exists(#"player_vehicle_exit", &function_b2c1475d0f252fb1)) {
    level callback::add(#"player_vehicle_exit", &function_b2c1475d0f252fb1);
  }

  if(!level callback::exists("on_player_ft_jp_entered", &function_b91127e578e6783f)) {
    level callback::add("on_player_ft_jp_entered", &function_b91127e578e6783f);
  }

  if(!level callback::exists("on_player_ft_jp_landed", &function_805e531c9a905bec)) {
    level callback::add("on_player_ft_jp_landed", &function_805e531c9a905bec);
  }

  if(!level callback::exists("on_zipline_attach", &function_40aa744b786a72eb)) {
    level callback::add("on_zipline_attach", &function_40aa744b786a72eb);
  }

  callback::add(#"hash_8e420a8ff3313166", &function_bf6341a86c399f62);
  callback::add(#"hash_ee2f644b37cbbb22", &function_1b0a05a5cdf40ade);
}

function private function_bf6341a86c399f62(params) {
  function_71a68ebe6054d93f();
  thread function_55fceac5ca8afa9c();
  owner = europa::function_9184cca58937bd7a();

  if(owner.vehicle && !function_bbedf00fba4c8da9()) {
    thread function_b7daa5f3eafffead(owner.vehicle, ["europa_owner_exit_vehicle"]);
  }
}

function private function_1b0a05a5cdf40ade(params) {
  self.europa.var_1b297aef4de9f134 = 0;
  self.europa.var_4c6bf4335b18b51e = undefined;
  self.europa.var_5d23254dc1b21381 = undefined;
}

function private function_55fceac5ca8afa9c() {
  self notify(#"hash_992aa6fbb0113cfb");
  self endon(#"hash_992aa6fbb0113cfb");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_ee2f644b37cbbb22");
  var_8421cea3597c395f = self.origin;
  var_a6fcb4dba8aaec0e = 0;
  owner = europa::function_9184cca58937bd7a();
  var_c87876ceb8fd59b2 = 5000;

  while(true) {
    if(self.europa.var_ee454ee4706f333d || self islinked()) {
      var_e60f7ee1f33b8747 = 0;

      if(owner.vehicle && self.europa.var_865efc00faa1dd36.type == 1) {
        var_e60f7ee1f33b8747 = 1;
      }

      if(var_e60f7ee1f33b8747 || distancesquared(self.origin, var_8421cea3597c395f) > 2500) {
        var_a6fcb4dba8aaec0e = gettime();
        var_8421cea3597c395f = self.origin;
      } else if(gettime() - var_a6fcb4dba8aaec0e > var_c87876ceb8fd59b2) {
        message = europa::function_6ab0868abe41859b("hover");
        logstring(message);
        function_71a68ebe6054d93f();

        if(self.europa.var_865efc00faa1dd36.target.origin) {
          thread europa::function_84919f8f8db67077(self.europa.var_865efc00faa1dd36.target.origin);
        }

        var_8421cea3597c395f = self.origin;
        var_a6fcb4dba8aaec0e = gettime();
      }
    } else {
      var_8421cea3597c395f = self.origin;
      var_a6fcb4dba8aaec0e = gettime();
    }

    waitframe();
  }
}

function function_71a68ebe6054d93f() {
  self.europa.var_1b297aef4de9f134 = 0;
  self motionwarpcancel();

  if(self islinked()) {
    self unlink();
  }

  if(self.europa.var_ee454ee4706f333d) {
    self.europa.var_ee454ee4706f333d delete();
    self.europa.var_ee454ee4706f333d = undefined;
  }

  if(self function_51631ea7d587647d()) {
    namespace_a68527531b15d998::function_8139c689ec307f5d();
  }

  self.europa.var_4c6bf4335b18b51e = undefined;
  self.europa.var_5d23254dc1b21381 = undefined;
  utility::function_32b24db3127bff40("jetboots", "off");
}

function function_a29bc8195eac2631(goalpos, command) {
  if(function_de2167ad4ee742f5()) {
    return;
  }

  var_865efc00faa1dd36 = {
    #command: command, #findpath: 1, #acceleration: 3, #var_e6144a9098b3e230: 30, #targetdistance: 100, #var_e62dce47b7bc84f2: 1000, #speedmax: 1000, #target: {
      #origin: goalpos
    }, #type: 0
  };
  thread function_5b12aedd4acc980d(var_865efc00faa1dd36);
}

function private function_40aa744b786a72eb(params) {
  level endon(#"game_ended");
  player = self;

  if(isDefined(player.var_7c12ff1f16e900ce) && player.var_7c12ff1f16e900ce europa::function_23cd7b201182ed4f()) {
    europa = player.var_7c12ff1f16e900ce;
    europa.europa.var_434b05f9582b4d8c = undefined;
    europa endon(#"hash_ee2f644b37cbbb22");
    player thread function_6b7b7efd2338bcaf();
    europa europa::function_47761cd429bc0244();

    if(!europa europa::function_23cd7b201182ed4f()) {
      return;
    }

    offset = (0, 0, 0);

    if(!params.isvertical) {
      europa europa::function_cdec0e301075f132();
      europa europa::function_642f248ad11398eb(#"hash_c43ad878d18906c2", {});
      var_eff7a486d6004807 = 1440000;

      if(distancesquared(europa.origin, player.origin) > var_eff7a486d6004807) {
        startpos = player.origin;
        wait 1;
        europa europa::function_84919f8f8db67077(startpos);
      } else {
        europa europa::move_to(player.origin, 0, {
          #var_9ca9ef6a308355d1: 1
        });
        europa waittill(#"europa_move_to_end", result);
      }

      var_865efc00faa1dd36 = {
        #offset: offset, #acceleration: 10, #var_e6144a9098b3e230: 120, #targetdistance: 200, #var_e62dce47b7bc84f2: 600, #speedmax: 1000, #target: player, #ignorecollision: 1, #type: 3
      };
      europa thread function_5b12aedd4acc980d(var_865efc00faa1dd36);
      return;
    }

    timeout = gettime() + 5000;

    while(!europa.europa.var_434b05f9582b4d8c) {
      if(gettime() > timeout) {
        logstring("[EUROPA] Wait player end zipline land timeout.");
        return;
      }

      waitframe();
    }

    var_86820c2b3829906c = distance2dsquared(europa.origin, europa.europa.var_434b05f9582b4d8c);

    if(var_86820c2b3829906c < 250000) {
      europa europa::move_to(player.origin, 0, {
        #var_28885ce1396c1cd4: 1
      });
    }
  }
}

function private function_6b7b7efd2338bcaf() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  msg = utility::waittill_any_timeout(15, "ascender_detached", "ascender_detach_complete");

  if(msg != "timeout" && self.var_7c12ff1f16e900ce) {
    self.var_7c12ff1f16e900ce.europa.var_434b05f9582b4d8c = self.origin;
    self.var_7c12ff1f16e900ce.europa.var_e1d7738d07e690a = self.angles;
  }
}

function private function_b91127e578e6783f(params) {
  level endon(#"game_ended");
  player = params.player;
  europa = player.var_7c12ff1f16e900ce;

  if(isDefined(europa) && europa europa::function_23cd7b201182ed4f()) {
    europa endon(#"hash_ee2f644b37cbbb22");
    europa europa::function_47761cd429bc0244();

    if(!europa europa::function_23cd7b201182ed4f()) {
      return;
    }

    europa europa::function_cdec0e301075f132();
    europa europa::function_642f248ad11398eb(#"hash_c43ad878d18906c2", {});
    player.fasttravel_jumppad = 1;
    var_865efc00faa1dd36 = {
      #acceleration: 10, #var_e6144a9098b3e230: 100, #targetdistance: 200, #var_e62dce47b7bc84f2: 600, #speedmax: 2500, #target: player, #type: 2
    };
    europa thread function_5b12aedd4acc980d(var_865efc00faa1dd36);
  }
}

function private function_805e531c9a905bec(params) {
  player = params.player;

  if(isDefined(player.var_7c12ff1f16e900ce)) {
    player.fasttravel_jumppad = 0;
    player.var_fdacfc6ddc27b7c0 = {
      #origin: player.origin
    };
  }
}

function private function_5b12aedd4acc980d(params) {
  self notify(#"hash_202bdbee721cfe0e");
  self endon(#"hash_202bdbee721cfe0e");
  level endon(#"game_ended");
  self endon(#"hash_ee2f644b37cbbb22");

  var_353d8e3a87cd6454 = function_bf9fca2a50a83961();

  if(var_353d8e3a87cd6454) {
    logstring("<dev string:x24>");
  }

  function_71a68ebe6054d93f();
  owner = europa::function_9184cca58937bd7a();

  if(params.type == 2) {
    begintime = gettime();

    while(!owner.var_d1c4c78b9fb7d153) {
      if(gettime() - begintime > 5000) {
        return;
      }

      waitframe();
    }
  }

  params.sourceorigin = self.origin;
  params.starttime = gettime();
  self.europa.var_865efc00faa1dd36 = params;
  self.europa.var_fa2f23c9ef92d618 = 1;

  while(true) {
    europa::function_47761cd429bc0244();
    result = function_207cff3ce5d7d3c(params);
    europa::function_47761cd429bc0244();

    if(!result.finished) {
      if(params.type == 1) {
        var_3bf1a43158cdf562 = anglesToForward(params.target.angles);
        overridecontents = trace::create_contents(0, 1, 1, 1, 0, 1);
        vehPos = params.target.origin + (0, 0, 50);
        checkradius = 250;
        var_f984e2d10670e942 = 22500;

        for(i = 0; i < 8; i++) {
          deltaangle = 45 * round(i * 0.5) * pow(-1, i);
          dir = rotatepointaroundvector((0, 0, 1), var_3bf1a43158cdf562 * -1, deltaangle);
          checkpos = vehPos + dir * checkradius;
          var_351726d23e81ae3 = trace::ray_trace(vehPos, checkpos, params.target, overridecontents);

          if(var_351726d23e81ae3["fraction"] < 0.95) {
            hit = var_351726d23e81ae3["position"];

            if(var_353d8e3a87cd6454) {
              duration = utility::function_329f35afae907694(1);
              line(vehPos, hit, (1, 0, 0), 1, 0, duration);
              sphere(hit, 5, (1, 0, 0), 0, duration);
            }

            if(distancesquared(hit, params.target.origin) < var_f984e2d10670e942) {
              continue;
            }

            dir = vectorNormalize(params.target.origin - checkpos);
            targetpos = hit + dir * self.radius;
            break;
          }

          targetpos = checkpos;
          break;
        }

        if(targetpos) {
          var_b82cd0740d9e0e2c = getclosestpointonnavmesh(targetpos, self);
          europa::function_84919f8f8db67077(var_b82cd0740d9e0e2c);
        }
      } else if(result.var_7d44ab385473f428) {
        self.europa.var_3ed67f8abfead13b.var_7d44ab385473f428 = result.var_7d44ab385473f428;
        function_43be42579b67e4e9(result.var_7d44ab385473f428);
        europa::function_47761cd429bc0244();

        if(params.command && !europa::function_d7c804c78806fbc0(params.command.id)) {
          break;
        }

        var_4574a47fc908c0d9 = 40000;

        if(result.var_2941619c6e6a305d) {
          break;
        } else if(distancesquared(self.origin, params.target.origin) < var_4574a47fc908c0d9) {
          function_43be42579b67e4e9(params.target.origin);
          break;
        }
      }
    } else {
      break;
    }

    waitframe();
  }

  self notify(#"hash_163ed70cfa27146b");

  if(params.type == 2 || params.type == 3) {
    europa::function_cdec0e301075f132();
  }

  if(var_353d8e3a87cd6454) {
    logstring("<dev string:x43>");
  }

  namespace_a68527531b15d998::function_8f949c842782e6ff(3);
  self.europa.var_fa2f23c9ef92d618 = 0;
}

function private function_43be42579b67e4e9(location) {
  level endon(#"game_ended");
  self endon(#"hash_ee2f644b37cbbb22");
  self setbtgoalpos(3, location);
  europa::function_965adb362e3ddb52(1);

  while(self pathdisttogoal() > 1) {
    wait 0.1;
  }
}

function function_2ba29d9c34f772b2(var_c916aee595381a93) {
  var_91f84e9492209812 = self.origin + (0, 0, 10);
  pos = self.europa.var_ee454ee4706f333d ? self.europa.var_ee454ee4706f333d.origin : var_91f84e9492209812;

  if(var_c916aee595381a93) {
    pos += (0, 0, self.europa.var_2a0f029194eb5d61 * 0.3);
  }

  return pos;
}

function private function_207cff3ce5d7d3c(params) {
  self notify(#"hash_b660f7ee19394a4e");
  self endon(#"hash_b660f7ee19394a4e");
  owner = europa::function_9184cca58937bd7a();
  target = params.target;
  speedmax = params.speedmax ?? 1000;
  var_e62dce47b7bc84f2 = params.var_e62dce47b7bc84f2 ?? 600;
  targetdistance = params.targetdistance ?? 100;
  var_e6144a9098b3e230 = params.var_e6144a9098b3e230 ?? 30;
  var_4eb68ebd215ed4a4 = params.var_4eb68ebd215ed4a4 ?? 3;
  acceleration = params.acceleration ?? 5;
  var_220d0e10c4570471 = params.var_220d0e10c4570471 ?? 10;
  var_40c6e647cf7832d4 = params.offset ?? (0, 0, 0);
  var_6872982114cffe7c = 22500;
  goalpos = target.origin;
  self.europa.var_1b297aef4de9f134 = 1;
  self.europa.var_4d222fc28a6dc4a0 = {
    #angles: target.angles, #origin: target.origin
  };
  self.europa.var_295bd1f82638b81f = undefined;
  self.europa.var_2a0f029194eb5d61 = var_e6144a9098b3e230;

  var_353d8e3a87cd6454 = function_bf9fca2a50a83961();

  if(var_353d8e3a87cd6454) {
    logstring("<dev string:x60>");
  }

  var_4eb68ebd215ed4a4 = getdvarfloat(@ "hash_f3b23c4f8e6b579e", var_4eb68ebd215ed4a4);
  acceleration = getdvarfloat(@ "hash_76b8d6449acee3a1", acceleration);
  var_220d0e10c4570471 = getdvarfloat(@ "hash_4d3363a9305a3eb4", var_220d0e10c4570471);

  if(params.findpath) {
    self clearpath();
    goalpos = europa::set_goal_pos(target.origin);

    if(!europa::function_965adb362e3ddb52(1)) {
      goalpos = getclosestpointonnavmesh(goalpos, self);
      goalpos = europa::set_goal_pos(goalpos);
      europa::function_965adb362e3ddb52(1);
    }

    self.europa.var_4c6bf4335b18b51e = self getpath();

    if(!isDefined(self.europa.var_4c6bf4335b18b51e) || self.europa.var_4c6bf4335b18b51e.size == 0) {
      params.ignorecollision = 1;
      self.europa.var_4c6bf4335b18b51e = undefined;
    } else {
      self.europa.var_4c6bf4335b18b51e = arraycombine([self.origin], self.europa.var_4c6bf4335b18b51e);
      goalpos = self.europa.var_4c6bf4335b18b51e[self.europa.var_4c6bf4335b18b51e.size - 1] + (0, 0, var_e6144a9098b3e230) + var_40c6e647cf7832d4;
    }

    function_468b0e2049f4849d();

    if(var_353d8e3a87cd6454) {
      childthread function_f5ff8c0e33b64529();
    }
  }

  var_b3d7bff9ea250962 = 22500;
  mover = undefined;
  var_295bd1f82638b81f = undefined;
  dt = 0;
  lasttime = gettime();
  velocity = (0, 0, 0);
  self.europa.var_740d6980e3b6b375 = gettime();
  self.europa.var_3c1d2ba1ce29131e = self.origin;
  ret = {
    #finished: 1
  };
  self.europa.var_d13972954215a063 = 0;

  while(self.europa.var_1b297aef4de9f134) {
    if(!isDefined(target)) {
      self.europa.var_1b297aef4de9f134 = 0;
      break;
    }

    dt = utility::function_6f5d2e1f1ff70482(gettime() - lasttime);
    lasttime = gettime();

    if(dt <= 0) {
      dt = utility::function_6f5d2e1f1ff70482(getframeduration());
    }

    if(!mover && europa::function_530565df45250d79()) {
      waitframe();
      continue;
    }

    var_8673ad6cdbb667e7 = function_2ba29d9c34f772b2();
    var_be475209f76b9db1 = var_8673ad6cdbb667e7;

    if(params.type == 2) {
      if(isDefined(owner) && isDefined(owner.var_fdacfc6ddc27b7c0) && owner.fasttravel_jumppad == 0) {
        target = owner.var_fdacfc6ddc27b7c0;
      }
    } else if(params.type == 3) {
      if(self.europa.var_434b05f9582b4d8c) {
        target = {
          #origin: self.europa.var_434b05f9582b4d8c
        };
      }
    }

    if(self.europa.var_4c6bf4335b18b51e) {
      result = function_3d2b0705df460af6(params);
      speed = result.speed;
      targetheight = var_e6144a9098b3e230;

      if(result.var_3e4759e2dedf0981 == 1) {
        targetheight = min(var_e6144a9098b3e230 * 2, 100);
      } else if(result.var_3e4759e2dedf0981 == 2) {
        targetheight = var_e6144a9098b3e230 * 0.1;
      } else if(result.var_3e4759e2dedf0981 == 3) {
        targetheight = var_e6144a9098b3e230 * 0.2;
      }

      self.europa.var_2a0f029194eb5d61 = targetheight;
      targetpos = result.pos + (0, 0, targetheight);
      var_19a3d8dc0345f0c3 = 10000;

      if(distancesquared(var_8673ad6cdbb667e7, self.europa.var_3c1d2ba1ce29131e) > var_19a3d8dc0345f0c3) {
        self.europa.var_740d6980e3b6b375 = gettime();
        self.europa.var_3c1d2ba1ce29131e = var_8673ad6cdbb667e7;
      } else if(gettime() - self.europa.var_740d6980e3b6b375 > 1000) {
        result.var_aef2cd36e0ad1cad = 1;
      }

      var_3f719bffb3ae62ac = function_8841e4ca1c65f80d(var_8673ad6cdbb667e7, 0);
      self.europa.var_d13972954215a063 = max(var_3f719bffb3ae62ac.var_8f840d3112ae8c82, self.europa.var_d13972954215a063);
      function_5b2a780596c1593(var_3f719bffb3ae62ac);

      if(result.var_8f840d3112ae8c82 + 1 >= self.europa.var_3ed67f8abfead13b.path[self.europa.var_3ed67f8abfead13b.path.size - 1].index) {
        if(params.type == 1) {
          self.europa.var_4c6bf4335b18b51e = undefined;
          continue;
        }
      }

      if(var_353d8e3a87cd6454) {
        sphere(var_8673ad6cdbb667e7, 5, (0, 1, 1), 0, 1);
        sphere(var_3f719bffb3ae62ac.pos, 5, (1, 1, 0), 0, 1);
      }
    } else {
      var_b73d3f7c74c3e944 = target.origin + (0, 0, var_e6144a9098b3e230);
      dir = vectorNormalize(var_8673ad6cdbb667e7 - var_b73d3f7c74c3e944);
      targetpos = var_b73d3f7c74c3e944 + dir * targetdistance;
      speed = function_8054de5bd4532468(var_8673ad6cdbb667e7, targetpos, 0, speedmax, var_e62dce47b7bc84f2);
      self.europa.var_4d222fc28a6dc4a0.origin = targetpos;
    }

    direction = vectorNormalize(targetpos - var_8673ad6cdbb667e7);

    if(var_353d8e3a87cd6454) {
      line(var_8673ad6cdbb667e7, var_8673ad6cdbb667e7 + direction * speed * dt * 10, (0, 0, 1));
    }

    var_df9adb69b75ff5f3 = direction * speed;
    velocity = function_6d5b3c120e3f7737(velocity, var_df9adb69b75ff5f3, acceleration, dt);
    step = velocity * dt;

    if(params.ignorecollision) {
      var_be475209f76b9db1 = var_8673ad6cdbb667e7 + step;
    } else {
      var_8008c0c095690471 = var_8673ad6cdbb667e7 + step;

      if(params.type != 2 && params.type != 3 && !europa::function_14052c16a2a5aeb(var_8008c0c095690471)) {
        self.europa.var_1b297aef4de9f134 = 0;
        break;
      }

      var_be475209f76b9db1 = function_d9cab2e7a7c1cf3a(var_8673ad6cdbb667e7, var_8008c0c095690471);
    }

    var_c7aa7bbfd7c7f0f7 = 1;

    if(params.type == 2 || params.type == 3 || params.type == 1) {
      var_c7aa7bbfd7c7f0f7 = 0;
    }

    if(getdvarint(@ "hash_1565db575f183d6c")) {
      var_c7aa7bbfd7c7f0f7 = 0;
    }

    if(var_c7aa7bbfd7c7f0f7) {
      var_8d9af992bdb9e45c = 0;

      if(!mover && result) {
        if(result.var_1da7265d62c256bb && result.pos && distancesquared(var_8673ad6cdbb667e7, result.pos) < var_6872982114cffe7c) {
          var_8d9af992bdb9e45c = 1;
          nextnode = function_b25de58fe4641f6f(result.var_8f840d3112ae8c82 + 1);
        }
      }

      if(var_3f719bffb3ae62ac) {
        if(mover && result.var_aef2cd36e0ad1cad) {
          var_8d9af992bdb9e45c = 1;
          nextnode = function_b25de58fe4641f6f(var_3f719bffb3ae62ac.var_8f840d3112ae8c82 + 1);
        } else if(!var_8d9af992bdb9e45c) {
          checkdistance = 150;
          var_fc7422d46df744df = function_32f0ea4e1006513d(var_3f719bffb3ae62ac.var_8f840d3112ae8c82, checkdistance);

          if(var_fc7422d46df744df && var_fc7422d46df744df.var_d3c37b3e2a6c963f) {
            nextnode = function_561dd143193a4c75(var_fc7422d46df744df.index + 1);

            if(nextnode && nextnode.inside != var_fc7422d46df744df.inside) {
              var_8d9af992bdb9e45c = 1;
            }
          }
        }
      }

      if(var_8d9af992bdb9e45c) {
        self.europa.var_1b297aef4de9f134 = 0;
        ret.finished = 0;

        if(mover) {
          fwd = anglesToForward(self.angles);
          var_295bd1f82638b81f = utility::drop_to_ground(var_8673ad6cdbb667e7 - fwd * 64, 15, -200);
          var_295bd1f82638b81f = europa::function_13f80ec83079cfa7(var_295bd1f82638b81f, 0, 200);
          ret.var_60b3a39854d13e68 = 1;
        }

        ret.var_7d44ab385473f428 = target.origin;
        ret.var_2941619c6e6a305d = 1;

        if(nextnode) {
          ret.var_7d44ab385473f428 = nextnode.origin;

          if(!nextnode.last) {
            ret.var_2941619c6e6a305d = 0;
          }
        }

        break;
      }
    }

    if(!mover) {
      europa::function_47761cd429bc0244();
      mover = function_dc5062c911de5583();
    }

    mover.origin = var_be475209f76b9db1;
    self.europa.var_1b277634bf377425 = speed;
    var_483bc05278224ffa = targetpos - mover.origin;
    targetangles = vectortoangles(var_483bc05278224ffa);
    anglediff = angleclamp180(targetangles[1] - mover.angles[1]);
    yaw = mover.angles[1] + anglediff * var_4eb68ebd215ed4a4 * dt;
    mover.angles = (mover.angles[0], yaw, mover.angles[2]);

    if(gettime() - mover.starttime > 500) {
      if(isDefined(self.europa.var_4c6bf4335b18b51e) && !params.var_afdb6d9c6a1449b6) {
        if(distancesquared(mover.origin, goalpos) < var_b3d7bff9ea250962 && !function_bb134101e1b35271(mover.origin, goalpos)) {
          self.europa.var_1b297aef4de9f134 = 0;
        }
      } else if(speed < 128 && distancesquared(mover.origin, targetpos) < var_b3d7bff9ea250962) {
        self.europa.var_1b297aef4de9f134 = 0;
      }
    }

    waitframe();
  }

  self.europa.var_1b277634bf377425 = undefined;

  if(mover) {
    if(var_295bd1f82638b81f) {
      pos = var_295bd1f82638b81f;
    } else if(isDefined(self.europa.var_4c6bf4335b18b51e)) {
      pos = self.europa.var_4c6bf4335b18b51e[self.europa.var_4c6bf4335b18b51e.size - 1];
    }

    if(!isDefined(pos)) {
      pos = europa::function_13f80ec83079cfa7(mover.origin, 0, 200);

      if(!pos) {
        pos = getclosestpointonnavmesh(mover.origin);
      }
    }

    self.europa.var_295bd1f82638b81f = utility::drop_to_ground(pos, 30, -200);
    namespace_4306fdf641484f1f::exit_loop();
    var_295bd1f82638b81f = self.europa.var_295bd1f82638b81f;
    childthread function_d56570d2581ec13f();
    self waittill(#"hash_1f1b9297e86bbfb6");

    if(self islinked()) {
      self motionwarpcancel();
      self unlink();
    }

    if(distancesquared(self.origin, var_295bd1f82638b81f) > 2500) {
      var_295bd1f82638b81f = europa::function_13f80ec83079cfa7(var_295bd1f82638b81f, 0, 200);

      if(!var_295bd1f82638b81f) {
        var_295bd1f82638b81f = getclosestpointonnavmesh(var_295bd1f82638b81f) ?? var_295bd1f82638b81f;
      }

      europa::set_goal_pos(var_295bd1f82638b81f);

      if(function_bf9fca2a50a83961()) {
        sphere(var_295bd1f82638b81f, 5, (1, 0, 1), 0, 500);
      }
    } else {
      europa::set_goal_pos(self.origin);
    }

    self.europa.var_4d222fc28a6dc4a0 = undefined;
    self.europa.var_ee454ee4706f333d = undefined;

    if(mover) {
      mover delete();
    }
  }

  function_71a68ebe6054d93f();
  return ret;
}

function private function_b25de58fe4641f6f(var_ec607b8312a27f14) {
  var_a83856d3de75308d = 2500;
  curnode = function_561dd143193a4c75(var_ec607b8312a27f14);

  for(i = var_ec607b8312a27f14 + 1; i < self.europa.var_3ed67f8abfead13b.path.size; i++) {
    nextnode = function_561dd143193a4c75(i);

    if(nextnode.var_d3c37b3e2a6c963f) {
      continue;
    }

    if(distancesquared(curnode.origin, nextnode.origin) < var_a83856d3de75308d) {
      continue;
    }

    break;
  }

  return nextnode;
}

function private function_d56570d2581ec13f() {
  mover = self.europa.var_ee454ee4706f333d;
  curpos = function_2ba29d9c34f772b2();
  targetpos = self.europa.var_295bd1f82638b81f;
  speed = length(targetpos - curpos) / 0.8;
  dt = level.framedurationseconds;
  var_742fec139d1e7360 = 1;
  var_27e50364cb880f6c = getdvarfloat(@ "hash_d7ce90eb70684a91", 1000);
  starttime = gettime();
  overridecontents = trace::create_contents(0, 1, 1, 1, 0, 1);
  var_448c48648e32f0ce = starttime + utility::function_4b74c15943231980(0.8);
  var_6c976871575c2429 = (0, 0, 15);
  var_c117daead4479b54 = 50;
  var_58b48f3acfa3d6da = 300;

  while(mover) {
    curpos = function_2ba29d9c34f772b2();
    dir = vectorNormalize(targetpos - curpos);
    var_28aa85348514579a = dir * speed * dt;
    var_8008c0c095690471 = curpos + var_28aa85348514579a;
    newpos = curpos;
    hitpos = undefined;
    hitent = undefined;
    traceresult = trace::capsule_trace(curpos + var_6c976871575c2429, targetpos + var_6c976871575c2429, 15, self.height, undefined, self, overridecontents);

    if(traceresult["fraction"] < 0.95) {
      hitent = traceresult["entity"];
      var_295bd1f82638b81f = undefined;

      if(hitent.vehicletype) {
        force = max(100, hitent.veh_speed);
        hitpos = traceresult["position"];
        var_cecd7b799e179dd = vectornormalize2(curpos - hitent.origin);
        var_295bd1f82638b81f = hitpos + var_cecd7b799e179dd * force;
      } else {
        hitent = undefined;
        hitpos = traceresult["position"];
        var_cecd7b799e179dd = vectornormalize2(curpos - hitpos);
        var_295bd1f82638b81f = hitpos + var_cecd7b799e179dd * var_c117daead4479b54;
      }

      if(!var_295bd1f82638b81f || !europa::function_14052c16a2a5aeb(var_295bd1f82638b81f)) {
        var_87c484bdc4958fc1 = var_295bd1f82638b81f;

        var_295bd1f82638b81f = europa::function_13f80ec83079cfa7(curpos, self.radius, var_58b48f3acfa3d6da);

        if(!var_295bd1f82638b81f) {
          var_295bd1f82638b81f = curpos;
        }

        var_295bd1f82638b81f = utility::drop_to_ground(var_295bd1f82638b81f, 30, -200);
        timeleft = 0.8 - (gettime() - starttime) / 1000;
        targetpos = var_295bd1f82638b81f;
        self.europa.var_295bd1f82638b81f = var_295bd1f82638b81f;

        if(timeleft > 0) {
          speed = length(targetpos - curpos) / timeleft;
        }

        dir = vectorNormalize(targetpos - curpos);
        var_28aa85348514579a = dir * speed * dt;

        if(function_bf9fca2a50a83961()) {
          sphere(var_87c484bdc4958fc1, 5, (1, 1, 0), 0, 500);
          sphere(var_295bd1f82638b81f, 5, (0, 1, 1), 0, 500);
          sphere(hitpos, 5, (0, 0, 1), 0, 500);
          line(var_87c484bdc4958fc1, var_295bd1f82638b81f, (1, 1, 1), 1, 0, 500);
        }
      }
    }

    newpos += var_28aa85348514579a;

    if(hitpos && hitent) {
      if(distancesquared(newpos, hitent.origin) < distancesquared(hitpos, hitent.origin)) {
        newpos = (hitpos[0], hitpos[1], newpos[2]) + var_cecd7b799e179dd * self.radius;
      }
    }

    mover.origin = newpos;
    waitframe();

    if(mover && distancesquared(mover.origin, targetpos) < 100 || gettime() - var_448c48648e32f0ce > 1000) {
      break;
    }
  }

  if(mover) {
    mover moveTo(self.origin, 0.2);
    wait 0.2;

    if(self islinked()) {
      self motionwarpcancel();
      self unlink();
    }
  }

  timeout = gettime() + 1000;

  while(namespace_a68527531b15d998::is_playing()) {
    state = namespace_a68527531b15d998::function_61ef70c09bb251e6();

    if(state == "loop") {
      namespace_4306fdf641484f1f::exit_loop();
    }

    if(gettime() > timeout) {
      namespace_a68527531b15d998::function_8139c689ec307f5d();
      break;
    }

    waitframe();
  }

  self notify(#"hash_1f1b9297e86bbfb6");
}

function private function_32f0ea4e1006513d(currentindex, distance) {
  var_4bad4d768a4c63cd = function_561dd143193a4c75(currentindex);
  checkorigin = var_4bad4d768a4c63cd.origin;
  distancesq = distance * distance;

  while(var_4bad4d768a4c63cd && distancesquared(checkorigin, var_4bad4d768a4c63cd.origin) < distancesq) {
    if(var_4bad4d768a4c63cd.var_d3c37b3e2a6c963f) {
      return var_4bad4d768a4c63cd;
    }

    currentindex++;
    var_4bad4d768a4c63cd = function_561dd143193a4c75(currentindex);
  }
}

function private function_468b0e2049f4849d() {
  self.europa.var_3ed67f8abfead13b = spawnStruct();

  if(!self.europa.var_4c6bf4335b18b51e) {
    return;
  }

  var_665914a56bfc8034 = trace::create_contents(0, 1, 1, 1, 0, 1);
  zoffset = (0, 0, 15);
  var_8c63d461d3267e1c = (0, 0, self.height * 1.5);
  var_4790367162d5f799 = (0, 0, 500);
  self.europa.var_3ed67f8abfead13b.path = [];
  index = 0;

  for(i = 0; i < self.europa.var_4c6bf4335b18b51e.size; i++) {
    data = spawnStruct();
    startpos = self.europa.var_4c6bf4335b18b51e[i];
    data.origin = startpos;
    data.var_d3c37b3e2a6c963f = 0;
    data.index = index;

    if(i == self.europa.var_4c6bf4335b18b51e.size - 1) {
      data.last = 1;
    }

    if(function_bb134101e1b35271(startpos + zoffset, startpos + var_4790367162d5f799)) {
      data.inside = 1;
    } else {
      data.inside = 0;
    }

    endpos = self.europa.var_4c6bf4335b18b51e[i + 1];

    if(endpos) {
      startpos += zoffset;
      endpos += zoffset;
      result = function_f09c670743b5d0d8(startpos, endpos);

      if(result.hit) {
        var_335d9b8a5ad4441e = 0.5;
        dir = vectorNormalize(endpos - startpos);
        z = dir[2] > 0 ? 1 : -1;
        dot = vectordot(dir, (0, 0, z));

        if(dot > var_335d9b8a5ad4441e) {
          added = function_10ff4202527225f(data, result.var_bd011d512de90c0e, startpos, endpos, index, 1);

          if(added >= 0) {
            index = added;
            continue;
          } else {
            data.var_d3c37b3e2a6c963f = 1;
            data.vertical = 1;
          }
        } else {
          res = function_f09c670743b5d0d8(startpos, endpos);

          if(res.hit) {
            added = function_10ff4202527225f(data, res.var_bd011d512de90c0e, startpos, endpos, index, 0);

            if(added >= 0) {
              index = added;
              continue;
            } else {
              data.var_d3c37b3e2a6c963f = 1;
            }
          }
        }
      }
    }

    self.europa.var_3ed67f8abfead13b.path[self.europa.var_3ed67f8abfead13b.path.size] = data;
    index++;
  }
}

function private function_10ff4202527225f(data, traceresult, startpos, endpos, index, vertical) {
  var_db24f7869e92f19 = [];

  if(vertical) {
    if(endpos[2] > startpos[2]) {
      var_cd25ba1139c1b92f = (startpos[0], startpos[1], endpos[2] + self.height * 0.5);
      var_cd25bb1139c1bb62 = (endpos[0], endpos[1], endpos[2] + self.height * 0.5);
    } else {
      var_cd25ba1139c1b92f = (startpos[0], startpos[1], startpos[2] + self.height * 0.5);
      var_cd25bb1139c1bb62 = (endpos[0], endpos[1], startpos[2] + self.height * 0.5);
    }

    var_db24f7869e92f19[var_db24f7869e92f19.size] = var_cd25ba1139c1b92f;
    var_db24f7869e92f19[var_db24f7869e92f19.size] = var_cd25bb1139c1bb62;
  } else if(traceresult["position"]) {
    checkpos = traceresult["position"] + (0, 0, self.height * 0.5);
    var_db24f7869e92f19[var_db24f7869e92f19.size] = checkpos;

    if(distancesquared(startpos, endpos) > 10000) {
      res = function_f09c670743b5d0d8(endpos, startpos);

      if(res.hit) {
        var_cd25ba1139c1b92f = res.var_bd011d512de90c0e["position"] + (0, 0, self.height * 0.5);

        if(distancesquared(checkpos, var_cd25ba1139c1b92f) > 2500) {
          var_db24f7869e92f19[var_db24f7869e92f19.size] = var_cd25ba1139c1b92f;
        }
      }
    }
  } else {
    checkpos = ((startpos[0] + endpos[0]) * 0.5, (startpos[1] + endpos[1]) * 0.5, (startpos[2] + endpos[2]) * 0.5 + self.height * 0.5);
    var_db24f7869e92f19[var_db24f7869e92f19.size] = var_cd25ba1139c1b92f;
  }

  path = [startpos];

  foreach(pos in var_db24f7869e92f19) {
    path[path.size] = pos;
  }

  path[path.size] = endpos;

  if(function_895cfd2d2add2f66(path)) {
    zoffset = (0, 0, 15);
    var_4790367162d5f799 = (0, 0, 500);
    self.europa.var_3ed67f8abfead13b.path[self.europa.var_3ed67f8abfead13b.path.size] = data;
    index++;

    foreach(pos in var_db24f7869e92f19) {
      inside = function_bb134101e1b35271(pos + zoffset, pos + var_4790367162d5f799);
      function_17c3472321ac7f4a(pos, index, inside, 0, vertical);
      index++;
    }

    return index;
  }

  return -1;
}

function private function_17c3472321ac7f4a(origin, index, inside, block, vertical) {
  newnode = {
    #vertical: vertical, #inside: inside, #var_d3c37b3e2a6c963f: block, #index: index, #origin: origin
  };
  self.europa.var_3ed67f8abfead13b.path[self.europa.var_3ed67f8abfead13b.path.size] = newnode;
}

function private function_895cfd2d2add2f66(path) {
  for(i = 0; i < path.size; i++) {
    start = path[i];
    end = path[i + 1];

    if(!end) {
      break;
    }

    res = function_f09c670743b5d0d8(start, end);

    if(res.hit) {
      if(function_bf9fca2a50a83961()) {
        drawtime = 300;
        last = undefined;

        foreach(pos in path) {
          if(last) {
            line(last, pos, (0.5, 0.5, 0.5), 1, 0, drawtime);
          }

          last = pos;
          sphere(pos, 5, (0.5, 0.5, 0.5), 0, drawtime);
        }

        hitpos = res.var_bd011d512de90c0e["<dev string:x88>"];
        line(start, hitpos, (0.5, 0, 0), 1, 0, drawtime);
        sphere(hitpos, 5, (0.5, 0, 0), 0, drawtime);
      }

      return false;
    }
  }

  return true;
}

function private function_561dd143193a4c75(index) {
  if(!self.europa.var_4c6bf4335b18b51e) {
    return;
  }

  foreach(node in self.europa.var_3ed67f8abfead13b.path) {
    if(node.index == index) {
      return node;
    }
  }
}

function private function_d9cab2e7a7c1cf3a(curpos, var_8008c0c095690471) {
  result = function_f09c670743b5d0d8(curpos, var_8008c0c095690471);
  var_3421aab658639243 = var_8008c0c095690471[0];
  var_3421a9b658639010 = var_8008c0c095690471[1];
  var_3421acb6586396a9 = var_8008c0c095690471[2];
  offsetz = 0;

  if(result.hit) {
    if(function_bf9fca2a50a83961()) {
      function_a2f1e88e246d5099(result, 1, (0, 1, 1), 120);
    }

    var_9f19a8ed8d9b6ab = getdvarfloat(@ "hash_bac3ba8c809c8933", 0.3);
    var_f2a3b2cbe391ae56 = getdvarint(@ "hash_eb092a564f651171", 10);

    if(result.var_3e4759e2dedf0981 == 1) {
      var_3421aab658639243 = curpos[0] + (var_8008c0c095690471[0] - curpos[0]) * var_9f19a8ed8d9b6ab;
      var_3421a9b658639010 = curpos[1] + (var_8008c0c095690471[1] - curpos[1]) * var_9f19a8ed8d9b6ab;
      offsetz = var_f2a3b2cbe391ae56;
    } else if(result.var_3e4759e2dedf0981 == 2) {
      var_3421aab658639243 = curpos[0] + (var_8008c0c095690471[0] - curpos[0]) * var_9f19a8ed8d9b6ab;
      var_3421a9b658639010 = curpos[1] + (var_8008c0c095690471[1] - curpos[1]) * var_9f19a8ed8d9b6ab;
      offsetz = var_f2a3b2cbe391ae56 * -1;
    }

    vel = var_8008c0c095690471 - curpos;
    bounceforce = getdvarfloat(@ "hash_65530170759b9591", 1);

    for(i = 0; i < 2; i++) {
      r = result.results[i];

      if(r["fraction"] < 0.95) {
        normal = r["normal"];
        pos = var_8008c0c095690471 + normal * length(vel) * bounceforce + (0, 0, offsetz);
        var_3421aab658639243 = pos[0];
        var_3421a9b658639010 = pos[1];
        var_3421acb6586396a9 = pos[2];
        return (var_3421aab658639243, var_3421a9b658639010, var_3421acb6586396a9);
      }
    }
  }

  return (var_3421aab658639243, var_3421a9b658639010, var_3421acb6586396a9);
}

function private function_f09c670743b5d0d8(from, to, height) {
  radius = 15;
  fwd = vectornormalize2(to - from);
  to += fwd * radius;
  ret = {
    #var_3e4759e2dedf0981: 0, #results: [], #hit: 0
  };

  if(!isDefined(height)) {
    height = self.height;
  }

  overridecontents = trace::create_contents(0, 1, 1, 1, 0, 1);
  result = trace::capsule_trace(from, to, radius, height, undefined, self, overridecontents);
  ret.var_bd011d512de90c0e = result;

  if(result["fraction"] < 0.95) {
    ret.hit = 1;

    if(result["entity"].vehicletype) {
      ret.hitvehicle = 1;
    }

    start = from;
    end = to;

    for(i = 0; i < 2; i++) {
      result = trace::ray_trace(start, end, self, overridecontents, undefined, undefined, 1);
      result["origin"] = start;
      ret.results[ret.results.size] = result;

      if(result["fraction"] < 0.95) {
        ret.hit = 1;
        ret.var_3e4759e2dedf0981 |= 1 << i;
      }

      start = from + (0, 0, height);
      end = to + (0, 0, height);
    }
  }

  return ret;
}

function private function_bb134101e1b35271(from, to) {
  contents = trace::create_contents(0, 1, 1, 1, 0, 1);
  result = trace::ray_trace(from, to, self, contents, undefined, undefined, 1);

  if(result["fraction"] < 0.95) {
    return result;
  }
}

function function_de2167ad4ee742f5() {
  return self.europa.var_ee454ee4706f333d;
}

function function_bbedf00fba4c8da9() {
  return self.europa.var_657216c178fa8715;
}

function private function_dc5062c911de5583() {
  goalpos = self.europa.goalpos;
  self clearpath();
  namespace_4306fdf641484f1f::play("cap_europa_hover");
  self.europa.goalpos = goalpos;
  mover = spawn("script_model", self.origin);
  mover.angles = self.angles;
  mover.starttime = gettime();
  self motionwarpcancel();
  self linktoblendtotag(mover);
  self.europa.var_ee454ee4706f333d = mover;
  return mover;
}

function private function_6d5b3c120e3f7737(current, target, speed, dt) {
  frac = clamp(speed * dt, 0, 1);

  if(frac == 1) {
    return target;
  }

  difference = target - current;
  step = difference * frac;
  return current + step;
}

function private function_8054de5bd4532468(selfpos, targetpos, speed_min, speed_max, var_279db5780dd248ff) {
  distance = distance(selfpos, targetpos);
  distance = clamp(distance, 0, var_279db5780dd248ff);
  ratio = distance / var_279db5780dd248ff;
  return speed_min + (speed_max - speed_min) * ratio;
}

function private function_3d2b0705df460af6(params) {
  var_353d8e3a87cd6454 = function_bf9fca2a50a83961();

  speedmax = params.speedmax ?? 1000;
  var_e62dce47b7bc84f2 = params.var_e62dce47b7bc84f2 ?? 600;
  targetdistance = params.targetdistance ?? 100;
  var_e6144a9098b3e230 = params.var_e6144a9098b3e230 ?? 30;
  posalongpath = self.europa.var_3ed67f8abfead13b.path[self.europa.var_3ed67f8abfead13b.path.size - 1].origin;
  goalpos = posalongpath + (0, 0, var_e6144a9098b3e230);
  var_de605cb9d2ff7829 = self.europa.var_3ed67f8abfead13b.path[0].index;
  fraction = 0;
  var_8673ad6cdbb667e7 = function_2ba29d9c34f772b2();
  speed = function_8054de5bd4532468(var_8673ad6cdbb667e7, goalpos, 0, speedmax, var_e62dce47b7bc84f2);
  contentoverride = trace::create_contents(0, 1, 1, 1, 0, 1);
  var_1da7265d62c256bb = 0;
  var_3e4759e2dedf0981 = 0;
  var_4c21f7a74a267a85 = self.height;
  result = undefined;

  if(self.europa.var_3ed67f8abfead13b.path.size <= 2) {
    targetpos = goalpos;
    traceresult = function_f09c670743b5d0d8(var_8673ad6cdbb667e7, targetpos, var_4c21f7a74a267a85);
    var_1da7265d62c256bb = traceresult.hit;
    var_3e4759e2dedf0981 = traceresult.var_3e4759e2dedf0981;
  } else {
    var_46629ed866e839ca = 900;
    curnode = function_561dd143193a4c75(self.europa.var_d13972954215a063);

    for(i = 1; i < self.europa.var_3ed67f8abfead13b.path.size; i++) {
      node = self.europa.var_3ed67f8abfead13b.path[self.europa.var_3ed67f8abfead13b.path.size - i];

      if(result && (node.index <= self.europa.var_d13972954215a063 || distancesquared(node.origin, curnode.origin) < var_46629ed866e839ca)) {
        break;
      }

      result = {
        #fraction: 1, #var_8f840d3112ae8c82: node.index, #pos: node.origin
      };
      posalongpath = result.pos;
      var_de605cb9d2ff7829 = result.var_8f840d3112ae8c82;
      fraction = result.fraction;
      var_1da7265d62c256bb = 0;
      targetpos = posalongpath + (0, 0, var_e6144a9098b3e230);
      mid = (var_8673ad6cdbb667e7 + targetpos) * 0.5;

      if(!europa::function_14052c16a2a5aeb(mid)) {
        var_1da7265d62c256bb = 1;
        var_3e4759e2dedf0981 = 3;
        continue;
      }

      traceresult = function_f09c670743b5d0d8(var_8673ad6cdbb667e7, targetpos, var_4c21f7a74a267a85);
      var_3e4759e2dedf0981 = traceresult.var_3e4759e2dedf0981;

      if(traceresult.hit) {
        var_1da7265d62c256bb = 1;
        continue;
      }

      var_1da7265d62c256bb = 0;
      break;
    }
  }

  if(var_353d8e3a87cd6454) {
    sphere(posalongpath, 10, (1, 0, 0), 0, 1);
    sphere(targetpos, 10, (0, 1, 0), 0, 1);
  }

  speed = function_8054de5bd4532468(var_8673ad6cdbb667e7, targetpos, 100, speedmax, var_e62dce47b7bc84f2);
  return {
    #var_3e4759e2dedf0981: var_3e4759e2dedf0981, #var_1da7265d62c256bb: var_1da7265d62c256bb, #pos: posalongpath, #speed: speed, #fraction: fraction, #var_8f840d3112ae8c82: var_de605cb9d2ff7829
  };
}

function private function_5b2a780596c1593(result) {
  path = self.europa.var_4c6bf4335b18b51e;
  pathdata = self.europa.var_3ed67f8abfead13b.path;

  if(path.size <= 2) {
    return;
  }

  if(result.var_8f840d3112ae8c82 <= pathdata[0].index) {
    return;
  }

  if(result.var_8f840d3112ae8c82 <= pathdata[1].index) {
    if(result.fraction > 0) {
      seg = pathdata[1].origin - pathdata[0].origin;
      path[0] = pathdata[0].origin + seg * result.fraction;
      pathdata[0].origin = path[0];
    }

    if(distancesquared(pathdata[0].origin, pathdata[1].origin) < 100) {
      path[0] = undefined;
      function_cdc669dbc8ea2101(path);
      path = function_5713d46873b29625(path);

      if(self.europa.var_3ed67f8abfead13b.path) {
        self.europa.var_3ed67f8abfead13b.path[0] = undefined;
        function_cdc669dbc8ea2101(self.europa.var_3ed67f8abfead13b.path);
        self.europa.var_3ed67f8abfead13b.path = function_5713d46873b29625(self.europa.var_3ed67f8abfead13b.path);
      }
    }

    return;
  }

  foreach(data in pathdata) {
    if(data.index >= result.var_8f840d3112ae8c82) {
      break;
    }

    path[0] = undefined;
    function_cdc669dbc8ea2101(path);
    self.europa.var_3ed67f8abfead13b.path[0] = undefined;
    function_cdc669dbc8ea2101(self.europa.var_3ed67f8abfead13b.path);
  }

  path = function_5713d46873b29625(path);

  if(self.europa.var_3ed67f8abfead13b.path) {
    self.europa.var_3ed67f8abfead13b.path = function_5713d46873b29625(self.europa.var_3ed67f8abfead13b.path);
  }
}

function private function_8841e4ca1c65f80d(point, traveldist) {
  result = spawnStruct();
  pathdata = self.europa.var_3ed67f8abfead13b.path;

  if(!isDefined(pathdata) || pathdata.size == 0) {
    result.pos = point;
    result.var_8f840d3112ae8c82 = -1;
    return result;
  }

  var_8f840d3112ae8c82 = pathdata[0].index;

  if(pathdata.size == 1) {
    result.pos = pathdata[0].origin;
    result.var_8f840d3112ae8c82 = var_8f840d3112ae8c82;
    return result;
  }

  closestdist = -1;
  fraction = 0;
  index = 1;

  for(i = 1; i < pathdata.size; i++) {
    var_dbc7fb17ba90b3e1 = pathdata[i - 1];
    var_483e5e18901b4340 = pathdata[i];
    seg = var_483e5e18901b4340.origin - var_dbc7fb17ba90b3e1.origin;
    var_26975c975546588c = point - var_dbc7fb17ba90b3e1.origin;

    if(length(seg) <= 0.1) {
      continue;
    }

    t = clamp(vectordot(var_26975c975546588c, seg) / vectordot(seg, seg), 0, 1);
    proj = var_dbc7fb17ba90b3e1.origin + seg * t;
    distsq = distancesquared(point, proj);

    if(closestdist < 0 || distsq <= closestdist) {
      closestdist = distsq;
      var_8f840d3112ae8c82 = var_dbc7fb17ba90b3e1.index;
      fraction = t;
      index = i;
    }
  }

  startpos = pathdata[index - 1];
  endpos = pathdata[index];
  seg = endpos.origin - startpos.origin;
  var_f250867d4f5cb75b = length(seg);
  pos = startpos.origin + seg * fraction;
  result.var_8f840d3112ae8c82 = var_8f840d3112ae8c82;
  result.fraction = fraction;
  result.pos = pos;

  if(traveldist <= 0) {
    return result;
  }

  var_e4eab89744e5cb96 = length(startpos.origin - var_dbc7fb17ba90b3e1.origin);
  var_e4eab89744e5cb96 += traveldist;

  for(i = index; i < pathdata.size; i++) {
    var_dbc7fb17ba90b3e1 = i == 0 ? pathdata[0] : pathdata[i - 1];
    var_483e5e18901b4340 = pathdata[i];
    seg = var_483e5e18901b4340.origin - var_dbc7fb17ba90b3e1.origin;
    var_f250867d4f5cb75b = length(seg);
    result.var_8f840d3112ae8c82 = var_dbc7fb17ba90b3e1.index;

    if(var_e4eab89744e5cb96 <= var_f250867d4f5cb75b) {
      frac = var_e4eab89744e5cb96 / var_f250867d4f5cb75b;
      result.fraction = frac;
      result.pos = var_dbc7fb17ba90b3e1.origin + seg * frac;
      return result;
    }

    var_e4eab89744e5cb96 -= var_f250867d4f5cb75b;
  }

  result.pos = pathdata[pathdata.size - 1].origin;
  result.fraction = 1;
  return result;
}

function private function_b606c696d78e71e6(params) {
  player = params.player;
  europa = player.var_7c12ff1f16e900ce;

  if(isDefined(europa) && europa europa::is_activated()) {
    europa thread function_b7daa5f3eafffead(params.vehicle, ["europa_owner_exit_vehicle"]);

    europa function_1093afce2119d21();
  }
}

function private function_b7daa5f3eafffead(target, var_34bb9f75aedb6741) {
  self notify(#"hash_3d8d9ed6c81aad76");
  self endon(#"hash_3d8d9ed6c81aad76");
  level endon(#"game_ended");
  self endon(#"hash_ee2f644b37cbbb22");

  if(isDefined(var_34bb9f75aedb6741)) {
    foreach(var_2a5fa9b2868542da in var_34bb9f75aedb6741) {
      self endon(var_2a5fa9b2868542da);
    }
  }

  self.europa.var_657216c178fa8715 = 1;
  owner = europa::function_9184cca58937bd7a();
  var_155bc45ee081da81 = self.aisettings.var_b76e214e68c0b349.var_e1273e4e2b6ce9b2;

  while(true) {
    if(!self.europa.var_1b297aef4de9f134) {
      if(isDefined(owner.vehicle) && !europa::function_530565df45250d79() && europa::function_23cd7b201182ed4f() && !europa::function_d7892682b3834ba1(self.origin, target.origin, 600)) {
        europa::function_cdec0e301075f132();
        thread europa::play_vo("follow_vehicle");
        thread function_5b12aedd4acc980d({
          #targetdistance: var_155bc45ee081da81, #var_e6144a9098b3e230: 80, #findpath: 1, #var_afdb6d9c6a1449b6: 1, #target: target, #type: 1
        });
      }
    }

    wait 1;
  }
}

function private function_b2c1475d0f252fb1(params) {
  player = params.player;
  aientity = player.var_7c12ff1f16e900ce;

  if(isDefined(aientity.europa)) {
    aientity.europa.var_1b297aef4de9f134 = 0;
    aientity.europa.var_657216c178fa8715 = 0;
    aientity notify(#"europa_owner_exit_vehicle");
  }
}

function function_bf9fca2a50a83961() {
  return getdvarint(@ "hash_25c1ebe4511d0ac8") > 0;
}

function function_1093afce2119d21() {
  level endon(#"game_ended");
  self endon(#"europa_owner_exit_vehicle");
  self endon(#"hash_ee2f644b37cbbb22");

  while(true) {
    if(self.europa.var_1b297aef4de9f134 && isDefined(self.europa.var_1b277634bf377425)) {
      print3d(function_2ba29d9c34f772b2(0) + (0, 0, 100), "<dev string:x91>" + self.europa.var_1b277634bf377425, (1, 1, 1));
    }

    waitframe();
  }
}

function function_f5ff8c0e33b64529() {
  level endon(#"game_ended");

  while(self.europa.var_3ed67f8abfead13b.path) {
    path = self.europa.var_3ed67f8abfead13b.path;

    for(i = 1; i < path.size; i++) {
      p0 = path[i - 1].origin;
      p1 = path[i].origin;
      linecolor = (0, 1, 0);
      var_1280c607cee9ac01 = (0, 0, 1);

      if(path[i - 1].var_d3c37b3e2a6c963f) {
        if(path[i - 1].vertical) {
          linecolor = (1, 0, 1);
        } else {
          linecolor = (0, 0, 1);
        }
      }

      line(p0, p1, linecolor);

      if(i == 1) {
        function_16916c101f8907c7(i - 1);
      }

      function_16916c101f8907c7(i);
    }

    if(self.europa.var_3ed67f8abfead13b.var_7d44ab385473f428) {
      sphere(self.europa.var_3ed67f8abfead13b.var_7d44ab385473f428, 8, (1, 1, 1), 0, 1);
    }

    waitframe();
  }
}

function private function_16916c101f8907c7(i) {
  node = self.europa.var_3ed67f8abfead13b.path[i];
  color = node.inside ? (0, 0, 1) : (0, 1, 0);
  sphere(node.origin, 3, color, 0, 1);
}

function private function_a2f1e88e246d5099(result, var_1de0ebb42b3fc45b, color, duration) {
  if(!isDefined(duration)) {
    duration = 1;
  }

  foreach(result in result.results) {
    hitpos = result["<dev string:x88>"];

    if(hitpos) {
      if(var_1de0ebb42b3fc45b) {
        line(hitpos, hitpos + result["<dev string:x9a>"] * 10, color, 1, 0, duration);
      } else {
        color = (0, 1, 1);
        line(result["<dev string:xa1>"], hitpos, color, 1, 0, duration);
      }

      sphere(hitpos, 5, color, 0, duration);
    }
  }
}

function private devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:xa8>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb9>", "<dev string:xcc>", &function_2d46ba959a181788, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd9>", "<dev string:xf0>", &function_c3915fa79e66c183, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x101>", "<dev string:x118>", &function_98a9dc2407af225b, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_2d46ba959a181788() {
  devgui::function_3f8a26ec96988e80("<dev string:x129>", @ "hash_fdbafab53253ce46");
}

function private function_c3915fa79e66c183() {
  devgui::function_3f8a26ec96988e80("<dev string:x147>", @ "hash_1565db575f183d6c");
}

function private function_98a9dc2407af225b() {
  if(level.europa) {
    curstate = level.europa getscriptablepartstate("<dev string:x16a>");
    state = curstate == "<dev string:x173>" ? "<dev string:x177>" : "<dev string:x173>";
    level.europa setscriptablepartstate("<dev string:x16a>", state);
  }
}

# /