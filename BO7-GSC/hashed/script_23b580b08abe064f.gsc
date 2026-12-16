/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23b580b08abe064f.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\interaction.gsc;
#using script_33e3590e7eb028f3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_73f2f17a4719eb02;

function function_40f9f4a88d18fa15() {
  callback::add("on_turned", &function_f4995d07e42a7545);
  self function_786bb6aa1b76c7ee("howl_after_pet_end", 1);
}

function function_ca029f3959fb5e65(playerowner, var_c96fc65946d3967c, var_4984cef9c237bb15 = 1) {
  self function_786bb6aa1b76c7ee("howl_after_pet_end", 0);
  self function_786bb6aa1b76c7ee("petting", 0);

  if(isDefined(self.var_7d015e93a14d3b1a)) {
    self[[self.var_7d015e93a14d3b1a]](var_c96fc65946d3967c);
  }

  self.var_43d79e31059e0e5b = 1;
  self.var_697a0762533cf0dc = 10;
  self.reviving = 0;
  self.var_476adfa55ff0b2bb = playerowner;
  playerowner.var_b93d6394e79d80e9 = self;

  if(var_4984cef9c237bb15) {
    thread function_710615b2b5071a8a();
  }

  thread function_bedfbff7fdbd7f6f();
  thread function_f3533c61865ae21c();
  thread function_af18a7db49f2633f();
  thread function_c0508357cca000ad();
  thread function_2d904f1f02c922d();
}

function private function_c0508357cca000ad() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 0.5;
  wait_time = 0.5;

  while(isalive(self)) {
    if(self.reviving) {
      wait 2;
      continue;
    }

    if(self.var_476adfa55ff0b2bb.var_22bd8935826c4bc5) {
      function_30c40921ccda56ba();
      waitframe();
      continue;
    }

    if(distancesquared(self.var_476adfa55ff0b2bb.origin, self.origin) >= squared(3000) && self.var_697a0762533cf0dc >= 10 && !self.var_476adfa55ff0b2bb.inlaststand) {
      function_fa3d67a854c9a066(self.var_476adfa55ff0b2bb.origin);
      continue;
    }

    isincombat = !function_7f2afb3456692975();

    if(isincombat) {
      if(self.petting && !self.var_6dab35a4bddd36f) {
        function_9e0b16fc78c1ff29();
      }

      if(distancesquared(self.var_476adfa55ff0b2bb.origin, self.origin) > squared(950)) {
        function_ddece66a374aa66e(self.var_476adfa55ff0b2bb);
      }
    } else if(isDefined(self.var_476adfa55ff0b2bb)) {
      var_b522f22d85099dd2 = !self.petting;

      if(distancesquared(self.var_476adfa55ff0b2bb.origin, self.origin) > 90000) {
        if(self.petting) {
          function_9e0b16fc78c1ff29();
        }

        var_b522f22d85099dd2 = function_ddece66a374aa66e(self.var_476adfa55ff0b2bb);
      }

      if(var_b522f22d85099dd2 && function_7682bfe02c76607c(self.var_476adfa55ff0b2bb)) {
        thread function_9c0ee83c37112c7f();
      }
    }

    wait_time = self.petting ? 0.1 : 0.5;
    wait wait_time;
  }
}

function private function_30c40921ccda56ba() {
  self endon(#"death");
  player = self.var_476adfa55ff0b2bb;

  if(isalive(player)) {
    player endon(#"hash_50e6f4d741bee789");
    player endon(#"death_or_disconnect");
  }

  if(isDefined(player.var_a10f7b74f982f0f0) && isDefined(player.var_a10f7b74f982f0f0.s_exfil)) {
    player.var_a10f7b74f982f0f0.s_exfil waittill(#"exfil_complete_timeout");
    var_4cd5258d174c1e23 = player.var_a10f7b74f982f0f0;

    if(isDefined(var_4cd5258d174c1e23)) {
      forward_angles = anglesToForward(var_4cd5258d174c1e23.angles);
      var_1a7695c54572fa18 = invertangles(forward_angles);
      var_b718a4324486dcc = var_1a7695c54572fa18 * 1200 + var_4cd5258d174c1e23.origin;
      function_fa3d67a854c9a066(var_b718a4324486dcc);
      zombie_utils::function_578a4940ca2d03d0(self.origin, 2);
      thread function_9ee14c71f30efa28();
      thread function_85170e0e8f85cf3b();
      player utility::waittill_notify_or_timeout("exfil_fully_completed", 20);

      if(isalive(self)) {
        function_377582546b8be51b();
        self kill();
      }
    }
  }
}

function private function_85170e0e8f85cf3b() {
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("howl", "howl");
  self setscriptablepartstate("heal_audio", "on");
  wait 1.75;
  asm_bb::bb_clearanimScripted();
}

function private function_2a026fd9a5053c6c() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_c64c119677118a2c");
  wait 8;
  function_7d1be7a0bd47907e();
}

function private function_bedfbff7fdbd7f6f() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"damage");

    if(utility::ent_flag("healing")) {
      utility::ent_flag_clear("healing");
    }

    self notify(#"hash_c64c119677118a2c");
    thread function_2a026fd9a5053c6c();
  }
}

function private function_7d1be7a0bd47907e() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::ent_flag_set("healing");

  while(utility::ent_flag("healing")) {
    if(self.health >= self.maxhealth) {
      utility::ent_flag_clear("healing");
      return;
    }

    var_79bbea74d8069d69 = int(self.maxhealth * 0.005);
    self.health = int(min(self.maxhealth, self.health + var_79bbea74d8069d69));
    wait 1;
  }
}

function private function_f3533c61865ae21c() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"hash_c46ca606448164e1");

    if(isDefined(self.var_7bac183ee8f1c5fa)) {
      self[[self.var_7bac183ee8f1c5fa]]();
    }
  }
}

function private function_fa3d67a854c9a066(point) {
  level endon(#"game_ended");
  self endon(#"death");
  safeorigin = getclosestpointonnavmesh(point, self);

  if(isDefined(safeorigin)) {
    playsoundatpos(self.origin + (0, 0, 50), "evt_ai_hellhound_friendly_teleport_out");
    tag_origin = utility::spawn_tag_origin(self.origin);
    self linkTo(tag_origin);
    tag_origin.origin = safeorigin + (0, 0, -15000);
    wait 0.5;
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", safeorigin, self.angles, "spawn_animating");
    tag_origin.origin = safeorigin;
    tag_origin delete();
    wait 1.5;
    playsoundatpos(safeorigin + (0, 0, 50), "evt_ai_hellhound_friendly_teleport_in");
    self notify(#"hash_852aa450749187cc");
    self.var_697a0762533cf0dc = 0;
    thread function_c9b3cff3c01665b4();
    self notify(#"hash_383911d9e31b7523");
  }
}

function private function_af18a7db49f2633f() {
  level endon(#"game_ended");
  self endon(#"death");
  player = self.var_476adfa55ff0b2bb;

  if(isDefined(player)) {
    player endon(#"death_or_disconnect");

    while(true) {
      playerteam = player.team;
      playersquadindex = player.sessionsquadid;

      if(isDefined(playerteam) && isDefined(playersquadindex) && isDefined(level.squaddata[playerteam][playersquadindex]) && isDefined(level.squaddata[playerteam][playersquadindex].players)) {
        squadmembers = level.squaddata[playerteam][playersquadindex].players;

        foreach(member in squadmembers) {
          if(isalive(member)) {
            if(member.inlaststand && !self.reviving) {
              function_1f673ec054bb2880(member);
              function_377582546b8be51b();
              self.reviving = 0;
            }
          }
        }
      }

      wait 1;
    }
  }
}

function private function_710615b2b5071a8a() {
  self endon(#"death");

  if(isPlayer(self.var_476adfa55ff0b2bb)) {
    self.var_476adfa55ff0b2bb waittill(#"death_or_disconnect");
    self kill();
  }
}

function private function_1f673ec054bb2880(player) {
  level endon(#"game_ended");
  self endon(#"death");
  player endon(#"death_or_disconnect");
  self.reviving = 1;
  wait 7;

  if(distancesquared(self.origin, player.origin) >= 90000) {
    safeorigin = function_616bfaeae56f9163(player);

    if(isDefined(safeorigin)) {
      self forceteleport(safeorigin);
    }
  }

  target = player.origin - self.origin;
  target = vectorNormalize(target);
  angles = vectortoangles(target);
  self orientmode("face angle", angles[1]);
  zombie_utils::function_578a4940ca2d03d0(self.origin, 2);
  wait 0.5;
  thread function_85170e0e8f85cf3b();
  wait 1.25;
  playerteam = player.team;
  playersquadindex = player.sessionsquadid;
  squadmembers = level.squaddata[playerteam][playersquadindex].players;
  var_d47589113434a712 = 0;

  foreach(member in squadmembers) {
    if(member.inlaststand) {
      var_d47589113434a712 = 1;
    }
  }

  if(isDefined(self.var_311f52a17726b14e) && var_d47589113434a712) {
    var_c88f3518c64127e8 = int(self.health / 3);

    foreach(member in squadmembers) {
      member[[self.var_311f52a17726b14e]]();
    }

    self dodamage(var_c88f3518c64127e8, self.origin);
  }
}

function private function_ddece66a374aa66e(player) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isPlayer(player)) {
    return false;
  }

  if(player.var_22bd8935826c4bc5) {
    return false;
  }

  self clearbtgoal(2);
  self.var_761ca169a219f19a = self._blackboard.movetype;
  zombie_utils::function_a8ce00e0448cb6f0("run", "turned", 26);
  safeorigin = function_616bfaeae56f9163(player);

  if(isDefined(safeorigin)) {
    self clearpath();
    zombie_utils::function_578a4940ca2d03d0(safeorigin, 2);
    var_437a8e1e2b785e79 = player.origin;
    reached_goal = 0;
    waitframe();

    while(true) {
      if(player.var_22bd8935826c4bc5) {
        function_377582546b8be51b();
        self clearpath();
        return false;
      }

      if(self.reviving) {
        function_377582546b8be51b();
        return false;
      }

      if(!isDefined(self)) {
        return false;
      }

      if(isDefined(self.enemy) && distancesquared(self.origin, player.origin) <= squared(700)) {
        function_377582546b8be51b();
        return false;
      }

      if(!isalive(player) || player.inlaststand) {
        function_377582546b8be51b();
        return false;
      }

      if(!isDefined(self.goalpos) || self function_c607805e62ad17af() > 2000) {
        function_377582546b8be51b();
        return false;
      }

      if(!zombie_traverse::is_traversing() && isDefined(self.goalpos) && distancesquared(self.goalpos, safeorigin) > 1024) {
        self clearpath();
        zombie_utils::function_578a4940ca2d03d0(safeorigin, 2);
        waitframe();
        continue;
      }

      if(distancesquared(player.origin, var_437a8e1e2b785e79) > 2304 && distancesquared(player.origin, self.origin) < squared(3000)) {
        safeorigin = function_616bfaeae56f9163(player);
        var_437a8e1e2b785e79 = player.origin;

        if(isDefined(safeorigin)) {
          self clearpath();
          zombie_utils::function_578a4940ca2d03d0(safeorigin, 2);
          waitframe();
          continue;
        }
      } else if(distancesquared(player.origin, self.origin) >= squared(3000) && self.var_697a0762533cf0dc >= 10) {
        function_fa3d67a854c9a066(self.var_476adfa55ff0b2bb.origin);
        function_377582546b8be51b();
        break;
      }

      if(distancesquared(self.goalpos, self.origin) < 2304) {
        reached_goal = 1;
      }

      if(reached_goal && !zombie_traverse::is_traversing()) {
        function_377582546b8be51b();
        break;
      }

      waitframe();
    }
  }

  self notify(#"hash_383911d9e31b7523");
  return true;
}

function private function_7f2afb3456692975() {
  self._blackboard.var_8791b0d4cb49ab89 = !isalive(self.enemy) && !isDefined(self.target_attractor);
  return self._blackboard.var_8791b0d4cb49ab89;
}

function private function_f4995d07e42a7545(attacker) {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.pettingenabled) {
    self function_786bb6aa1b76c7ee("petting", 0);
    thread function_6b9394022e3b20b4();
  }
}

function private function_6b9394022e3b20b4() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 0.5;
  wait_time = 0.5;

  if(self.var_8a4ce02f2bfc45a9) {
    return;
  }

  while(isalive(self) && !self.var_4c6bafc08a0d4692) {
    isincombat = !function_7f2afb3456692975();

    if(isincombat) {
      if(self.petting && !self.var_6dab35a4bddd36f) {
        function_9e0b16fc78c1ff29();
      }
    } else if(!self.petting) {
      player = function_7790f80a155dc36b();

      if(self actorgetgroundslope() >= 0.98) {
        if(isDefined(player)) {
          if(function_7682bfe02c76607c(player)) {
            thread function_558e8201ab50c1c4();
          }
        }
      }
    }

    wait_time = self.petting ? 0.1 : 0.5;
    wait wait_time;
  }
}

function private function_7790f80a155dc36b() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_761ca169a219f19a = self._blackboard.movetype;
  zombie_utils::function_a8ce00e0448cb6f0("run", "turned", 26);
  closestplayer = function_6c0182e951281eab();

  if(!isPlayer(closestplayer)) {
    return;
  }

  self clearbtgoal(2);

  if(distancesquared(closestplayer.origin, self.origin) > 90000) {
    safeorigin = function_616bfaeae56f9163(closestplayer);

    if(isDefined(safeorigin)) {
      self clearpath();
      zombie_utils::function_578a4940ca2d03d0(safeorigin, 2);
      var_437a8e1e2b785e79 = closestplayer.origin;
      reached_goal = 0;
      waitframe();

      while(true) {
        if(!isDefined(self)) {
          return;
        }

        if(isDefined(self.enemy)) {
          function_377582546b8be51b();
          return;
        }

        if(!isalive(closestplayer) || closestplayer.inlaststand) {
          function_377582546b8be51b();
          self clearpath();
          return;
        }

        if(!isDefined(self.goalpos) || self function_c607805e62ad17af() > 2000) {
          function_377582546b8be51b();
          self clearpath();
          return;
        }

        if(!zombie_traverse::is_traversing() && isDefined(self.goalpos) && distancesquared(self.goalpos, safeorigin) > 1024) {
          self clearpath();
          zombie_utils::function_578a4940ca2d03d0(safeorigin, 2);
          waitframe();
          continue;
        }

        if(distancesquared(closestplayer.origin, var_437a8e1e2b785e79) > 2304) {
          safeorigin = function_616bfaeae56f9163(closestplayer);
          var_437a8e1e2b785e79 = closestplayer.origin;

          if(isDefined(safeorigin)) {
            self clearpath();
            zombie_utils::function_578a4940ca2d03d0(safeorigin, 2);
            waitframe();
            continue;
          }
        }

        if(distancesquared(self.goalpos, self.origin) < 2304) {
          reached_goal = 1;
        }

        if(reached_goal && !zombie_traverse::is_traversing()) {
          function_377582546b8be51b();
          break;
        }

        waitframe();
      }
    }
  }

  self notify(#"hash_383911d9e31b7523");
  self clearpath();
  return closestplayer;
}

function private function_c9b3cff3c01665b4() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_852aa450749187cc");

  while(true) {
    self.var_697a0762533cf0dc++;
    wait 1;
  }
}

function private function_616bfaeae56f9163(player) {
  forward = self.origin - player.origin;
  forward = vectorNormalize(forward);
  targetorigin = player.origin + (forward[0], forward[1], 0) * 150;
  safeorigin = self getclosestreachablepointonnavmesh(targetorigin);
  safeorigin = getgroundposition(safeorigin, 15);
  level thread debug_utility::drawsphere(safeorigin, 15, 3, (1, 0, 1));
  return safeorigin;
}

function private function_38273ee573983b01() {
  self endon(#"death");
  level endon(#"game_ended");

  if(isDefined(self.var_41056266e10d379e)) {
    return;
  }

  for(asmstate = self asmgetcurrentstate(self.asmname); asmstate == "pet_intro"; asmstate = self asmgetcurrentstate(self.asmname)) {
    wait 0.1;

    if(isalive(self.enemy) || self.target_attractor) {
      function_9e0b16fc78c1ff29();
      return 0;
    }
  }

  self.var_41056266e10d379e = function_8bf6c5fe849106c4(self.origin, (0, 0, 0), 8, 35, 35);

  if(isDefined(self.var_41056266e10d379e)) {
    thread function_61488ce105d0011f(self.var_41056266e10d379e);
  }
}

function private function_61488ce105d0011f(var_8de6f80b3674ce04) {
  level endon(#"game_ended");
  msg = utility::waittill_any_in_array_return(["death", "pet_finished"]);

  if(isDefined(var_8de6f80b3674ce04)) {
    destroynavobstacle(var_8de6f80b3674ce04);
  }

  if(msg != "death" && self.var_41056266e10d379e == var_8de6f80b3674ce04) {
    self.var_41056266e10d379e = undefined;
  }
}

function private function_377582546b8be51b() {
  self clearbtgoal(2);
}

function private function_7682bfe02c76607c(closestplayer) {
  if(!isalive(closestplayer) || closestplayer.inlaststand) {
    return false;
  }

  self clearbtgoal(2);
  startpos = self.origin + (0, 0, 20);
  delta = anglesToForward(self.angles) * 100;
  endpos = startpos + delta;
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 1);
  trace = trace::capsule_trace(startpos, endpos, 15, 30, undefined, [self], contents, 1);

  if(trace["fraction"] < 1) {
    return false;
  }

  self clearpath();
  self function_786bb6aa1b76c7ee("petting", 1);
  self.petting = 1;

  for(asmstate = self asmgetcurrentstate(self.asmname); asmstate != "pet_intro"; asmstate = self asmgetcurrentstate(self.asmname)) {
    wait 0.1;

    if(isalive(self.enemy) || self.target_attractor) {
      function_9e0b16fc78c1ff29();
      return false;
    }
  }

  function_38273ee573983b01();

  if(!isDefined(self.pet_interact)) {
    function_cddfc6f41bc5f9ec(3);
  }

  return true;
}

function private function_cddfc6f41bc5f9ec(time) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"pet_finished");
  wait time;

  if(isalive(self)) {
    self.pet_interact = interaction::register_interact(self.origin + (0, 0, 32), 80, &function_753dceddb8453544);
    self.pet_interact interaction::function_316e9b54139e4683(&function_9dc999749317f42e);
    self.pet_interact linkTo(self, "tag_origin", (0, 0, 32), (0, 0, 0));
    thread utility::delete_on_death(self.pet_interact);
    self.pet_interact.dog = self;
  }
}

function private function_9ee14c71f30efa28() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"pet_finished");

  while(true) {
    if(!self.var_6dab35a4bddd36f) {
      if(isDefined(self.var_476adfa55ff0b2bb)) {
        target = self.var_476adfa55ff0b2bb.origin - self.origin;
        target = vectorNormalize(target);
        angles = vectortoangles(target);
        self orientmode("face angle", angles[1]);
      }
    }

    wait 0.2;
  }
}

function private function_f6d833e0c75ad4c5() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"pet_finished");

  while(true) {
    if(!self.var_6dab35a4bddd36f) {
      closestplayer = function_6c0182e951281eab();

      if(isPlayer(closestplayer)) {
        target = closestplayer.origin - self.origin;
        target = vectorNormalize(target);
        angles = vectortoangles(target);
        self orientmode("face angle", angles[1]);
      }
    }

    wait 0.2;
  }
}

function function_6c0182e951281eab() {
  alive_players = [];

  foreach(player in level.players) {
    if(isalive(player) && !player.inlaststand) {
      alive_players[alive_players.size] = player;
    }
  }

  sortedplayers = sortbydistance(alive_players, self.origin);

  if(sortedplayers.size == 0) {
    return;
  }

  return sortedplayers[0];
}

function private function_9c0ee83c37112c7f() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"pet_finished");

  while(true) {
    wait 1;

    if(!isDefined(self)) {
      return;
    }

    closestplayer = function_6c0182e951281eab();

    if(!isPlayer(closestplayer)) {
      return;
    }
  }
}

function private function_558e8201ab50c1c4() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"pet_finished");

  while(true) {
    wait 1;

    if(!isDefined(self)) {
      return;
    }

    closestplayer = function_6c0182e951281eab();

    if(!isPlayer(closestplayer)) {
      return;
    }

    if(distancesquared(closestplayer.origin, self.origin) > 90000) {
      function_9e0b16fc78c1ff29();
    }
  }
}

function private function_9e0b16fc78c1ff29() {
  if(isDefined(self.pet_interact)) {
    self.pet_interact delete();
  }

  if(isDefined(self.var_761ca169a219f19a)) {
    zombie_utils::function_a8ce00e0448cb6f0(self.var_761ca169a219f19a, "turned", 26);
    self.var_761ca169a219f19a = undefined;
  }

  self function_786bb6aa1b76c7ee("petting", 0);
  self.petting = undefined;
  self notify(#"pet_finished");
}

function private function_9dc999749317f42e(usable, player) {
  if(isDefined(player) && isDefined(usable)) {
    if(!usable function_aea2c8207ce235cd(player)) {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"ai/hellhound_pet_hint", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_aea2c8207ce235cd(player) {
  if(!isPlayer(player)) {
    return false;
  }

  if(!player isonground()) {
    return false;
  }

  if(!isalive(self.dog)) {
    return false;
  }

  if(player.inlaststand) {
    return false;
  }

  if(utility::flag("timetravel_ongoing")) {
    return false;
  }

  if(self.dog.var_6dab35a4bddd36f) {
    return false;
  }

  if(player.var_6b5c16c263b6b7ac) {
    return false;
  }

  if(player isreloading() || player isgestureplaying() || player isviewmodelanimplaying() || !isnullweapon(player.highpriorityweapon)) {
    return false;
  }

  player_forward = anglesToForward(player.angles);
  var_fe1f45c6cf461856 = anglesToForward(self.dog.angles);
  dot = vectordot(player_forward, var_fe1f45c6cf461856);

  if(dot > 0) {
    return false;
  } else if(abs(dot) < 0.8) {
    return false;
  }

  if(isDefined(player.origin) && isDefined(self.dog.origin)) {
    var_35c0fcf84b31d8e6 = abs(player.origin[2] - self.dog.origin[2]);

    if(var_35c0fcf84b31d8e6 > 12) {
      return false;
    }
  }

  if(player function_12e74dd5cd0bf7fb(self.dog)) {
    return false;
  }

  return true;
}

function function_753dceddb8453544(player) {
  if(!function_aea2c8207ce235cd(player)) {
    return;
  }

  println("<dev string:x24>" + self.dog getentitynumber());
  self.dog function_786bb6aa1b76c7ee("pet_interact", 1);
  player thread function_3b4023a072e16fff(self.dog, self);
}

function function_3b4023a072e16fff(dog, interact) {
  level endon(#"game_ended");
  interact disableplayeruseforallplayers();
  dog.var_6dab35a4bddd36f = 1;
  self.var_a2356d4b9a785bfc = 1;
  var_6c61d6f6ea7c3e11 = utility::spawn_model("tag_origin", dog gettagorigin("tag_player"), (0, 180, 0));
  var_6c61d6f6ea7c3e11 linkTo(dog, "tag_player", (0, 0, 0), (0, 180, 0));
  var_7259e1e041d483a0 = vectorNormalize(dog.origin - self.origin);
  nearbyai = getplayersandaiarrayinradius(dog.origin, 100);

  foreach(ent in nearbyai) {
    if(ent == self || ent == dog) {
      continue;
    }

    dot = vectordot(vectorNormalize(ent.origin - self.origin), var_7259e1e041d483a0);

    if(isPlayer(ent) && dot > 0.5) {
      if(!ent.var_a2356d4b9a785bfc) {
        ent knockback(vectorNormalize(ent.origin - self.origin), 550);
      }

      continue;
    }

    if(isagent(ent) && !ent.var_6dab35a4bddd36f && dot > 0.5) {
      ent zombie_knockdown::function_6fc167d4a3590991(ent.origin);
    }
  }

  self setstance("stand");
  self playerlinktoblend(var_6c61d6f6ea7c3e11, "tag_origin", 0.1, 0.1, 0.05);
  self freezecontrols(1);
  time = self playviewmodelanim("jup_con_van_pet_vm");
  time *= 0.001;
  self playanimscriptsceneevent("scripted_scene", "jup_zm_con_dog_pet");
  var_6c61d6f6ea7c3e11 utility::delaycall(0.05, &unlink);
  callback::callback("on_hellhound_petted", {
    #dog: dog
  });
  dog notify(#"hash_b75c6a736e34cbab");

  if(!level.var_d387a7914df3c24a.var_43c8defc5fca8698) {
    dog utility::waittill_notify_or_timeout("death", time);
  } else {
    utility::function_f755811828e739dd(time, dog, "death", self, "last_stand_enter", self, "death_or_disconnect");
  }

  if(isDefined(self)) {
    self.var_a2356d4b9a785bfc = 0;
    self freezecontrols(0);
    self unlink();
  }

  if(isDefined(var_6c61d6f6ea7c3e11)) {
    var_6c61d6f6ea7c3e11 delete();
  }

  if(isDefined(dog)) {
    dog.var_6dab35a4bddd36f = undefined;
  }

  if(isDefined(interact)) {
    interact enableplayeruseforallplayers();
  }
}

function private function_2d904f1f02c922d() {
  level endon(#"game_ended");
  self endon(#"death");
  player = self.var_476adfa55ff0b2bb;
  player endon(#"death_or_disconnect");
  self function_fa32376aaa88a7a2(player.origin, 700);
  var_8944ac0f93f4e1e9 = undefined;

  while(true) {
    if(!isDefined(var_8944ac0f93f4e1e9)) {
      var_8944ac0f93f4e1e9 = player.origin;
    } else if(distancesquared(var_8944ac0f93f4e1e9, player.origin) >= 90000) {
      self function_fa32376aaa88a7a2(player.origin, 700);
      var_8944ac0f93f4e1e9 = player.origin;
    }

    wait 1;
  }
}

function private function_12e74dd5cd0bf7fb(dog) {
  var_7259e1e041d483a0 = vectorNormalize(dog.origin - self.origin);
  nearbyai = getplayersandaiarrayinradius(dog.origin, 100);

  foreach(ent in nearbyai) {
    if(ent == self || ent == dog) {
      continue;
    }

    dot = vectordot(vectorNormalize(ent.origin - self.origin), var_7259e1e041d483a0);

    if(isPlayer(ent) && dot > 0.5) {
      if(!ent.var_a2356d4b9a785bfc) {
        return true;
      }

      continue;
    }

    if(isagent(ent) && dot > 0.5) {
      if(ent.var_6dab35a4bddd36f) {
        return true;
      }

      if(!ent zombie_knockdown::function_99b2020a564d9c7e(ent.origin)) {
        return true;
      }
    }
  }

  forward = vectorNormalize(anglesToForward(self.angles));
  forward *= 32;
  backward = forward * -1;
  var_82f0fb6dc1c89261 = self getcentroid();
  var_6cf2c9a861d67476 = var_82f0fb6dc1c89261 + backward;
  var_7569a94c218cf5fc = var_82f0fb6dc1c89261 + forward;
  ignore_ents = [1: dog, 0: self];
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 1);
  var_21ed40f0a175f66f = trace::sphere_trace_passed(var_82f0fb6dc1c89261, var_6cf2c9a861d67476, 32, ignore_ents, contents);
  var_d1b4ef6760959351 = trace::sphere_trace_passed(var_82f0fb6dc1c89261, var_7569a94c218cf5fc, 32, ignore_ents, contents);

  if(!var_21ed40f0a175f66f || !var_d1b4ef6760959351) {
    return true;
  }

  return false;
}