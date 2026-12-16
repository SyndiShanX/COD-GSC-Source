/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4eee71e010baa1aa.gsc
**********************************************/

#using script_cb233a7d6343014;
#using scripts\common\math;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_61f5c23967b35cb3;

function private autoexec __init__system__() {
  system::register(#"hash_ad922ea0e7a6c6ca", undefined, undefined, &post_main);
}

function private post_main() {
  if(!(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.stealthbundle))) {
    return;
  }

  stealthbundle = getscriptbundle(level.gamemodebundle.stealthbundle);

  if(!(isDefined(stealthbundle) && isDefined(stealthbundle.threatsightwidget) && isDefined(stealthbundle.threatsightanchor))) {
    return;
  }

  level.var_872fce696809590e = stealthbundle.var_872fce696809590e ?? 10;
  setsaveddvar(@ "compassstealthpipsenabled", 0);
  setsaveddvar(@ "ai_threatsightnotify", 1);

  setdvarifuninitialized(@ "hash_82f9621733535c5c", 0);
  setdvarifuninitialized(@ "hash_8ff4f865ba57762a", 0);
  setdvarifuninitialized(@ "hash_4f768e3873fe79da", "<dev string:x24>");
  setdvarifuninitialized(@ "hash_6651037eca599785", 0);

  level.var_5e0c0ecb2271d653 = &function_4ebd5f42728e4462;
  ui::lui_registercallback("entity_stealth_display_hidden", &function_1725ddfb0d4b97d3);
  thread function_b83935b88c43fecd();

  thread function_70b669340b4ce564();
}

function private function_1725ddfb0d4b97d3(var_5ce68f4dfdbe312b) {
  foreach(player in level.players) {
    if(isDefined(player.var_ba2f408260f240f1.active[var_5ce68f4dfdbe312b])) {
      player function_9ce5a19f26ffb04a(player.var_ba2f408260f240f1.active[var_5ce68f4dfdbe312b]);
    }
  }
}

function private function_b83935b88c43fecd() {
  utility::flag_wait("stealth_enabled");

  if(isDefined(level.stealth)) {
    var_7401c3bb6c31a2d1 = level.stealth.fninitenemygame;
    level.stealth.fninitenemygame = &function_e0f9c6dea8b85fe9;

    if(var_7401c3bb6c31a2d1 != level.stealth.fninitenemygame) {
      all_ai = getaiarray();

      foreach(enemy in all_ai) {
        if(!isDefined(enemy.team)) {
          continue;
        }

        switch (enemy.team) {
          case #"hash_1cd4e5e62debde85":
          case #"hash_5f54b9bf7583687f":
          case #"hash_e87767df2e5c3a68":
            continue;
        }

        enemy thread[[level.stealth.fninitenemygame]]();
      }
    }
  }
}

function function_4ebd5f42728e4462(var_31eaa9463f0da5cc, var_613baba72a1db93d, var_a728b522444f470f, var_9c8e7eb19941a901) {
  thread function_ef560dd189085887(var_31eaa9463f0da5cc, var_613baba72a1db93d, var_a728b522444f470f, var_9c8e7eb19941a901);
}

function private function_ef560dd189085887(var_31eaa9463f0da5cc, var_613baba72a1db93d, var_a728b522444f470f, var_9c8e7eb19941a901) {
  self notify(#"hash_a9e0877a7c31989f");
  self endon(#"hash_a9e0877a7c31989f");
  entity = self;
  level thread function_bb1c76f87a5bb1dd();

  if(!isDefined(entity.var_ba2f408260f240f1)) {
    if(!isDefined(var_9c8e7eb19941a901)) {
      var_9c8e7eb19941a901 = 0.1;
    }

    entity.var_ba2f408260f240f1 = spawnStruct();
    entity.var_ba2f408260f240f1.sight = 0;
    entity.var_ba2f408260f240f1.visible = 0;
    entity.var_ba2f408260f240f1.fovcosine = cos(var_613baba72a1db93d);
    entity.var_ba2f408260f240f1.rangesq = var_a728b522444f470f * var_a728b522444f470f;
    entity.var_ba2f408260f240f1.rate = var_9c8e7eb19941a901;
  }

  var_124b6d2fb975ddc9 = 0;

  while(isent(entity)) {
    entity function_83d27934d6f90821();

    if(entity.var_ba2f408260f240f1.visible) {
      entity.var_ba2f408260f240f1.sight += entity.var_ba2f408260f240f1.rate * level.framedurationseconds;

      if(!var_124b6d2fb975ddc9 && entity.var_ba2f408260f240f1.sight >= 1) {
        if(isDefined(var_31eaa9463f0da5cc)) {
          entity thread[[var_31eaa9463f0da5cc]](entity.var_ba2f408260f240f1.var_584547698236b56d);
        }

        var_124b6d2fb975ddc9 = 1;
      }
    } else {
      entity.var_ba2f408260f240f1.sight -= entity.var_ba2f408260f240f1.rate * level.framedurationseconds * 2;
      var_124b6d2fb975ddc9 = 0;
    }

    entity.var_ba2f408260f240f1.sight = clamp(entity.var_ba2f408260f240f1.sight, 0, 1);
    entity function_ce93864cf2b9db09(entity.var_ba2f408260f240f1);
    waitframe();
  }
}

function private function_bb1c76f87a5bb1dd() {
  level notify(#"hash_a73abc5a487ae026");
  level endon(#"hash_a73abc5a487ae026");

  if(!isDefined(level.var_be84876de2e9412c)) {
    level.var_be84876de2e9412c = spawnStruct();
  }

  while(true) {
    var_839eff241de91a55 = 0;

    while(isDefined(level.var_be84876de2e9412c.head)) {
      entity = level.var_be84876de2e9412c utility::function_15c8b2fac9e406c1();

      if(!isDefined(entity)) {
        continue;
      }

      entity.var_ba2f408260f240f1.visible = 0;
      entity.var_ba2f408260f240f1.var_584547698236b56d = undefined;
      entity.var_ba2f408260f240f1.state = "unaware";

      foreach(player in level.players) {
        playereye = player getEye();
        delta = playereye - entity.origin;

        if(lengthsquared(delta) < entity.var_ba2f408260f240f1.rangesq) {
          dot = vectordot(vectorNormalize(delta), anglesToForward(entity.angles));

          if(dot > entity.var_ba2f408260f240f1.fovcosine) {
            var_839eff241de91a55 = 1;

            if(sighttracepassed(entity.origin, playereye, 0, entity, player)) {
              entity.var_ba2f408260f240f1.visible = 1;

              if(!isDefined(entity.var_ba2f408260f240f1.var_584547698236b56d) || distancesquared(entity.var_ba2f408260f240f1.var_584547698236b56d.origin, entity.origin) > distancesquared(player.origin, entity.origin)) {
                entity.var_ba2f408260f240f1.var_584547698236b56d = player;
              }
            }
          }
        }
      }

      entity.var_ba2f408260f240f1.var_321c7f76571b5eb1 = undefined;

      if(var_839eff241de91a55) {
        break;
      }
    }

    waitframe();

    if(!isDefined(level.var_be84876de2e9412c.head)) {
      level waittill(#"generic_entity_sight_service_queue");
    }
  }
}

function private function_83d27934d6f90821() {
  entity = self;

  if(entity.var_ba2f408260f240f1.var_321c7f76571b5eb1) {
    return;
  }

  level.var_be84876de2e9412c utility::function_123ab1b2aa3f4ff9(entity);
  entity.var_ba2f408260f240f1.var_321c7f76571b5eb1 = 1;
  level notify(#"generic_entity_sight_service_queue");
}

function private function_e0f9c6dea8b85fe9() {
  if(!isai(self)) {
    return;
  }

  ai = self;
  ai.var_b3ba55ffd4536a8b = 0;
  ai thread function_b9755ffe168045bf();
  ai thread function_d920261e0e5c07a5();
}

function private function_d920261e0e5c07a5() {
  while(!isDefined(self.stealth.funcs)) {
    waitframe();
  }

  self.stealth.funcs["spotted"] = &function_ab67b9540accdd6d;
}

function function_24984f755625d84b(player) {
  assert(isent(self));
  assert(isPlayer(player));
  ai = self;
  playernum = player getentitynumber();

  if(!isDefined(ai.var_ba2f408260f240f1[playernum])) {
    ai.var_ba2f408260f240f1[playernum] = {};
  }

  var_3b177af869036a27 = ai.var_ba2f408260f240f1[playernum];
  return var_3b177af869036a27;
}

function private function_b9755ffe168045bf() {
  self notify(#"hash_976b23fffd02ba03");
  self endon(#"hash_976b23fffd02ba03");
  assert(isai(self));
  ai = self;
  ai endon(#"death", #"hash_4daa813e845207a4");
  ai childthread function_a8dcf9227537af49();
  ai childthread function_6812369be715062f();

  ai childthread function_dcedba6d0a6557c5();

  while(isalive(ai)) {
    ai waittill(#"hash_e65d744126e08be7", sight, visible, combat, var_584547698236b56d);

    if(!isPlayer(var_584547698236b56d)) {
      continue;
    }

    playernum = var_584547698236b56d getentitynumber();
    var_fb92efd32b0efa48 = !isDefined(ai.var_ba2f408260f240f1[playernum]);
    var_3b177af869036a27 = ai function_24984f755625d84b(var_584547698236b56d);

    if(!isDefined(var_3b177af869036a27.sight)) {
      var_3b177af869036a27.sight = 0;
    }

    var_3b177af869036a27.var_584547698236b56d = var_584547698236b56d;

    if(sight > 0 && var_3b177af869036a27.sight == 0) {
      var_584547698236b56d notify(#"sighted", ai);
    }

    if(visible && sight >= 0.5 && var_3b177af869036a27.sight < 0.5) {
      ai notify(#"hash_bc47c3f66eda054b");
    }

    var_b20ca5297d29602c = !(visible === var_3b177af869036a27.visible && sight === var_3b177af869036a27.sight) || var_fb92efd32b0efa48;

    if(var_b20ca5297d29602c) {
      var_3b177af869036a27.sight = sight;
      var_3b177af869036a27.visible = visible;
      var_3b177af869036a27.var_584547698236b56d = var_584547698236b56d;

      if(!isDefined(var_3b177af869036a27.state)) {
        var_3b177af869036a27.state = "unaware";
      }

      ai function_ce93864cf2b9db09(var_3b177af869036a27);
    }
  }
}

function private function_6812369be715062f() {
  if(!isDefined(level.var_6287fad3b7848872)) {
    return;
  }

  ai = self;
  ai waittill(#"takedown_begin");

  foreach(var_3b177af869036a27 in ai.var_ba2f408260f240f1) {
    ai function_ce93864cf2b9db09(var_3b177af869036a27);
  }
}

function private function_a8dcf9227537af49() {
  assert(isai(self));
  ai = self;

  while(isalive(ai)) {
    ai waittill(#"stealth_state_change", currentstate, previousstate);
    utility::flag_wait("scripted_widgets_initialized");

    foreach(player in level.players) {
      var_3b177af869036a27 = ai function_24984f755625d84b(player);
      var_3b177af869036a27.state = function_10b7bfcba707e5c5(currentstate);

      if(var_3b177af869036a27.state == "combat") {
        ai function_59a1fb3afc55567f(player);
        continue;
      }

      ai function_ce93864cf2b9db09(var_3b177af869036a27);
    }
  }
}

function private function_ab67b9540accdd6d() {
  foreach(player in level.players) {
    function_59a1fb3afc55567f(player);
  }
}

function private function_59a1fb3afc55567f(player) {
  if(isDefined(player.var_ba2f408260f240f1)) {
    player thread function_1c28a3264052a7a5(self);
  }
}

function private function_1c28a3264052a7a5(ai) {
  self notify(#"hash_beb6b390dbfcd4f7");
  self endon(#"hash_beb6b390dbfcd4f7");
  self endon(#"death_or_disconnect");
  assert(isent(ai));
  player = self;
  var_5ce68f4dfdbe312b = ai getentitynumber();
  var_fb92efd32b0efa48 = 0;

  if(player.var_ba2f408260f240f1.var_82dd0de366d7fe8a[var_5ce68f4dfdbe312b] != ai) {
    var_fb92efd32b0efa48 = 1;
  }

  player.var_ba2f408260f240f1.var_82dd0de366d7fe8a[var_5ce68f4dfdbe312b] = ai;
  var_3251e69b6c589a4 = player stealth_manager::anyone_in_combat();

  if(!isDefined(player.var_ba2f408260f240f1)) {
    player.var_ba2f408260f240f1 = {};
  }

  if(var_3251e69b6c589a4) {
    var_3251e69b6c589a4 = 0;
    ais = getaiunittypearray("bad_guys", "all");

    foreach(guy in ais) {
      if(guy.bisincombat && !isDefined(player.var_ba2f408260f240f1.var_82dd0de366d7fe8a[guy getentitynumber()])) {
        var_3251e69b6c589a4 = 1;
        break;
      }
    }
  }

  if(var_fb92efd32b0efa48) {
    waitframe();
  }

  playernum = self getentitynumber();

  if(!var_3251e69b6c589a4) {
    bestai = undefined;
    sorted = sortbydistance(player.var_ba2f408260f240f1.var_82dd0de366d7fe8a, player.origin);

    foreach(ai in sorted) {
      if(isalive(ai)) {
        if(!isDefined(bestai)) {
          bestai = ai;
        }

        if(player math::point_in_fov(ai.origin)) {
          bestai = ai;
          break;
        }
      }
    }

    if(isDefined(bestai)) {
      var_3b177af869036a27 = bestai function_24984f755625d84b(self);
      utility::callsharedfunc(#"analytics", #"playerspotted", player, bestai);
      self notify(#"spotted", bestai);
      var_3b177af869036a27.var_1dd31c9a4a09eb58 = gettime() + 1000;
      var_3b177af869036a27.state = "combat";
      bestai function_ce93864cf2b9db09(var_3b177af869036a27);
      bestai utility::delaythread(float(1000 + level.frameduration) / 1000, &function_ce93864cf2b9db09, var_3b177af869036a27);
    }
  }

  player.var_ba2f408260f240f1.var_82dd0de366d7fe8a = [];
}

function function_ce93864cf2b9db09(var_ba2f408260f240f1) {
  if(!(isDefined(level.stealth.threatsightwidget) && isDefined(level.stealth.threatsightanchor))) {
    return;
  }

  assert(!isPlayer(self));
  entity = self;
  refname = "overhead_stealth_display";

  if(!isPlayer(var_ba2f408260f240f1.var_584547698236b56d)) {
    return;
  }

  player = var_ba2f408260f240f1.var_584547698236b56d;

  if(!isDefined(var_ba2f408260f240f1.sight)) {
    var_ba2f408260f240f1.sight = 0;
  }

  if(!isDefined(var_ba2f408260f240f1.visible)) {
    var_ba2f408260f240f1.visible = 0;
  }

  if(!isDefined(var_ba2f408260f240f1.state)) {
    var_ba2f408260f240f1.state = "unaware";
  }

  entity thread function_9da60eac3e228edf(var_ba2f408260f240f1);

  var_10fa689428070864 = player val::get("show_stealth_indicator");
  var_66a0d313edaed7b5 = isDefined(player.var_66a0d313edaed7b5) && player.var_66a0d313edaed7b5.var_9815aa0d78be4b58 === entity;
  enabled = 0;

  if(var_10fa689428070864 && (!isai(self) || isalive(self)) && !var_66a0d313edaed7b5) {
    if(var_ba2f408260f240f1.var_1dd31c9a4a09eb58 > gettime()) {
      enabled = 1;
    } else {
      incombat = player stealth_manager::anyone_in_combat();

      if(!incombat && var_ba2f408260f240f1.sight > 0) {
        enabled = 1;
      } else if(!incombat && var_ba2f408260f240f1.state == "investigate") {
        enabled = 1;
      } else {
        enabled = !incombat && var_ba2f408260f240f1.sight > 0 || isDefined(var_ba2f408260f240f1.var_d109742a653a60af);
      }
    }
  }

  isactive = player scripted_widgets::function_8e4f996b7b8fdf86(entity, refname);

  if(enabled) {
    player function_f83f4a1a3f0ac8df(entity);
    return;
  }

  player function_9ce5a19f26ffb04a(entity);
}

function private function_f83f4a1a3f0ac8df(ai) {
  assert(isPlayer(self));
  player = self;
  var_5ce68f4dfdbe312b = ai getentitynumber();
  refname = "overhead_stealth_display";

  if(!isDefined(player.var_ba2f408260f240f1)) {
    player.var_ba2f408260f240f1 = {};
  }

  isactive = player scripted_widgets::function_8e4f996b7b8fdf86(ai, refname);

  if(!isactive) {
    if(player.var_ba2f408260f240f1.active.size >= level.var_872fce696809590e) {
      player function_c161f5dc4790ff4c(ai);
    } else {
      player scripted_widgets::anchored_add(ai, refname, level.stealth.threatsightwidget, level.stealth.threatsightanchor);
    }
  }

  var_b3ba55ffd4536a8b = ai.var_3c69bed64e3940d > 0;

  if(ai.var_b3ba55ffd4536a8b != var_b3ba55ffd4536a8b) {
    ai.var_b3ba55ffd4536a8b = var_b3ba55ffd4536a8b;

    if(var_b3ba55ffd4536a8b) {
      player scripted_widgets::anchored_set_state(ai, refname, "entity_has_armor");
      waitframe();
    }
  }

  var_3b177af869036a27 = ai function_24984f755625d84b(player);

  if(var_3b177af869036a27.state == "combat") {
    player scripted_widgets::function_74a4e8eebcc55bd6(ai, refname, var_3b177af869036a27.sight, 1);
    player scripted_widgets::anchored_set_state(ai, refname, var_3b177af869036a27.state);
  } else {
    player scripted_widgets::function_74a4e8eebcc55bd6(ai, refname, var_3b177af869036a27.sight, var_3b177af869036a27.visible);

    if(var_3b177af869036a27.sight > 0) {
      if(var_3b177af869036a27.sight == 1) {
        player scripted_widgets::anchored_set_state(ai, refname, "warning");
      } else if(var_3b177af869036a27.state == "investigate") {
        var_75e8a2de6d255dc1 = "hunting";
        player scripted_widgets::anchored_set_state(ai, refname, var_75e8a2de6d255dc1);
      } else {
        player scripted_widgets::anchored_set_state(ai, refname, "unaware");
      }
    } else if(var_3b177af869036a27.state == "investigate") {
      var_75e8a2de6d255dc1 = "hunting";
      player scripted_widgets::anchored_set_state(ai, refname, var_75e8a2de6d255dc1);
    }
  }

  var_3b177af869036a27.laststate = var_3b177af869036a27.state;
  player.var_ba2f408260f240f1.active[var_5ce68f4dfdbe312b] = ai;
}

function private function_9ce5a19f26ffb04a(ai) {
  assert(isPlayer(self));
  player = self;

  if(!isDefined(player.var_ba2f408260f240f1)) {
    player.var_ba2f408260f240f1 = {};
  }

  var_5ce68f4dfdbe312b = ai getentitynumber();
  refname = "overhead_stealth_display";
  isactive = player scripted_widgets::function_8e4f996b7b8fdf86(ai, refname);

  if(isactive) {
    player scripted_widgets::anchored_remove(ai, refname);
  }

  if(isDefined(player.var_ba2f408260f240f1)) {
    player.var_ba2f408260f240f1.active[var_5ce68f4dfdbe312b] = undefined;
  }

  ai notify(#"hash_6591aaa3669da424");
}

function private function_c161f5dc4790ff4c(ai) {
  assert(isPlayer(self));
  player = self;

  if(!isDefined(player.var_ba2f408260f240f1)) {
    player.var_ba2f408260f240f1 = {};
  }

  if(!isDefined(player.var_ba2f408260f240f1.var_385fd038d2016eb9) || player.var_ba2f408260f240f1.var_4a7d87299f4df0b7 < gettime()) {
    player function_b4c238f56a53231e();
  }

  var_77a80f10019bb8a0 = distancesquared(player.origin, ai.origin);

  if(!isDefined(player.var_ba2f408260f240f1.var_bbab49237ffbc44d) || var_77a80f10019bb8a0 < player.var_ba2f408260f240f1.var_bbab49237ffbc44d) {
    for(var_b2653741cdba6d4e = player.var_ba2f408260f240f1.var_385fd038d2016eb9.size - 1; var_b2653741cdba6d4e >= 0 && !isDefined(player.var_ba2f408260f240f1.var_385fd038d2016eb9[var_b2653741cdba6d4e]); var_b2653741cdba6d4e--) {}

    if(var_b2653741cdba6d4e >= 0) {
      var_bb5b45237fa2da63 = player.var_ba2f408260f240f1.var_385fd038d2016eb9[var_b2653741cdba6d4e];
      player function_9ce5a19f26ffb04a(var_bb5b45237fa2da63);
    }

    player function_b4c238f56a53231e();
  }
}

function private function_b4c238f56a53231e() {
  assert(isPlayer(self));
  player = self;

  if(!isDefined(player.var_ba2f408260f240f1)) {
    player.var_ba2f408260f240f1 = {};
  }

  player.var_ba2f408260f240f1.var_4a7d87299f4df0b7 = gettime();
  player.var_ba2f408260f240f1.active = function_dd31ebe361ca1538(player.var_ba2f408260f240f1.active);
  player.var_ba2f408260f240f1.var_385fd038d2016eb9 = sortbydistance(player.var_ba2f408260f240f1.active, player.origin);

  if(player.var_ba2f408260f240f1.var_385fd038d2016eb9.size > 0) {
    var_bb5b45237fa2da63 = player.var_ba2f408260f240f1.var_385fd038d2016eb9[player.var_ba2f408260f240f1.var_385fd038d2016eb9.size - 1];
    player.var_ba2f408260f240f1.var_bbab49237ffbc44d = distancesquared(player.origin, var_bb5b45237fa2da63.origin);
    return;
  }

  player.var_ba2f408260f240f1.var_bbab49237ffbc44d = undefined;
}

function private function_10b7bfcba707e5c5(state) {
  if(state == 3) {
    return "combat";
  } else if(state == 2) {
    return "hunting";
  } else if(state == 1) {
    return "investigate";
  }

  return "unaware";
}

function function_982fb0a2ccdc88e4() {
  ai = self;

  foreach(player in level.players) {
    var_3b177af869036a27 = ai function_24984f755625d84b(player);
    var_3b177af869036a27.sight = 0;
    var_3b177af869036a27.visible = 1;
    var_3b177af869036a27.state = "combat";
    player function_f83f4a1a3f0ac8df(ai);
  }
}

function private function_9da60eac3e228edf(var_ba2f408260f240f1) {
  assert(!isPlayer(self));
  entity = self;
  entity notify(#"hash_6591aaa3669da424");
  entity endon(#"hash_6591aaa3669da424");
  entity endon(#"death");

  while(getdvarint(@ "hash_82f9621733535c5c", 0)) {
    if(getdvarint(@ "hash_82f9621733535c5c", 0) > 1) {
      var_ba2f408260f240f1.sight = getdvarfloat(@ "hash_8ff4f865ba57762a", 0) / 100;
      var_ba2f408260f240f1.state = getDvar(@ "hash_4f768e3873fe79da", "<dev string:x24>");
      var_ba2f408260f240f1.visible = getdvarint(@ "hash_6651037eca599785", 0);

      if(var_ba2f408260f240f1.state == "<dev string:x24>") {
        var_ba2f408260f240f1.state = "<dev string:x25>";
      }
    }

    print3d(entity.origin + (0, 0, 70), "<dev string:x2d>" + var_ba2f408260f240f1.sight, (1, 1, 1), 1, 0.25, 1, 1);
    print3d(entity.origin + (0, 0, 65), "<dev string:x36>" + var_ba2f408260f240f1.visible, (1, 1, 1), 1, 0.25, 1, 1);
    print3d(entity.origin + (0, 0, 60), "<dev string:x3f>" + var_ba2f408260f240f1.state, (1, 1, 1), 1, 0.25, 1, 1);
    waitframe();
  }
}

function private function_70b669340b4ce564() {
  while(true) {
    if(getdvarint(@ "hash_82f9621733535c5c", 0) > 1) {
      foreach(ai in getaiarray()) {
        if(!isDefined(ai.var_ba2f408260f240f1)) {
          continue;
        }

        foreach(player in level.players) {
          var_3b177af869036a27 = ai function_24984f755625d84b(player);
          ai thread function_ce93864cf2b9db09(var_3b177af869036a27);
        }
      }
    }

    wait 1;
  }
}

function private function_dcedba6d0a6557c5() {
  if(getdvarint(@ "hash_9036f679297821bb", 0) > 0) {
    ai = self;

    while(true) {
      var_ebd8422ff217adc3 = 0;
      higheststate = undefined;
      dist = -1;

      foreach(player in level.players) {
        if(player.sessionstate != "<dev string:x47>") {
          continue;
        }

        playernum = player getentitynumber();
        var_3b177af869036a27 = ai.var_ba2f408260f240f1[playernum];

        if(isDefined(var_3b177af869036a27.state)) {
          higheststate = var_3b177af869036a27.state;
        }

        if(isDefined(var_3b177af869036a27.sight)) {
          var_ebd8422ff217adc3 = max(var_ebd8422ff217adc3, var_3b177af869036a27.sight);
        }

        dist2d = distance2d(level.player.origin, ai.origin);
        dist = dist >= 0 ? min(dist2d, dist) : dist2d;
      }

      if(isDefined(higheststate)) {
        print3d(ai.origin + (20, 0, 50), higheststate + "<dev string:x4f>" + var_ebd8422ff217adc3, (0, 0, 1));
      }

      print3d(ai.origin + (20, 0, 40), string(dist), (1, 0, 0));
      waitframe();
    }
  }
}

# /