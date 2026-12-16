/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f2ec5e36fe18c11.gsc
**********************************************/

#using script_27af1dac0930f28e;
#using script_35ee5e2cef30eea2;
#using script_6276e85e5a96fa38;
#using script_7b1e082b2533e255;
#using script_d74ae0b4aa21186;
#using scripts\common\weapon;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_loadout;
#using scripts\mp\execution;
#using scripts\mp\operator;
#using scripts\mp\outline;

#namespace ftue_bots;

function ftue_bots_spawnbots(bots) {
  if(!isDefined(bots)) {
    return;
  }

  var_676d913aca1e5be8 = [];
  var_8729ea12d6c466ea = [];
  var_f791bfbb4c7c9e86 = [];

  foreach(bot in bots) {
    switch (bot.spawnpriority) {
      case #"hash_7e89154a96f625d":
        var_676d913aca1e5be8[var_676d913aca1e5be8.size] = bot;
        break;
      case #"hash_2881ce6c1efb40c5":
        var_8729ea12d6c466ea[var_8729ea12d6c466ea.size] = bot;
        break;
      case #"hash_2f27546c22430661":
        var_f791bfbb4c7c9e86[var_f791bfbb4c7c9e86.size] = bot;
        break;
      default:
        var_8729ea12d6c466ea[var_8729ea12d6c466ea.size] = bot;
        break;
    }
  }

  function_2f2439637f8ae24d(var_676d913aca1e5be8, "high_priority_bots_spawned");
  thread function_2f2439637f8ae24d(var_8729ea12d6c466ea, "mid_priority_bots_spawned");
  thread function_2616d41fcb034219(var_f791bfbb4c7c9e86, "low_priority_bots_spawned");
}

function private function_2f2439637f8ae24d(bots, notifyflag) {
  if(!isDefined(bots[0])) {
    return;
  }

  foreach(bot in bots) {
    function_451681e1065b7612(bot);
  }

  if(isDefined(notifyflag)) {
    level notify(notifyflag);
  }
}

function private function_2616d41fcb034219(bots, notifyflag) {
  if(!isDefined(bots[0])) {
    return;
  }

  level waittill(#"mid_priority_bots_spawned");

  foreach(bot in bots) {
    while(level.players.size >= level.maxclients) {
      wait 5;
    }

    function_451681e1065b7612(bot);
  }

  if(isDefined(notifyflag)) {
    level notify(notifyflag);
  }
}

function function_451681e1065b7612(bot) {
  bot.botentity = function_b39cb5d858a58b2e(bot);

  while(!(isDefined(bot.botentity) && isDefined(bot.botentity.sessionstate)) || bot.botentity.sessionstate == "spectator" || bot.botentity.sessionstate == "intermission") {
    waitframe();
  }

  bot thread ftue_bots_placebotonspawnpoint();
  level.ftuedata.botsinfo.spawnedbots++;
  return bot;
}

function private function_b39cb5d858a58b2e(spawndata) {
  assert(isDefined(spawndata.name));
  assert(isDefined(spawndata.team));
  assert(isDefined(spawndata.operatorref));
  assert(isDefined(spawndata.personality));
  bot = addbot(spawndata.name);
  connecting = spawnStruct();
  connecting.ready = 0;
  connecting.abort = 0;
  connecting.difficulty = spawndata.personality;

  if(spawndata.team == "ally") {
    spawndata.team = level.player.team;
  }

  bot bots_loadout::bot_set_loadout_class();
  bot bots::spawn_bot_latent(spawndata.team, undefined, connecting);
  waitframe();
  bot operator::createoperatorcustomization(spawndata.operatorref[0], spawndata.operatorref[1]);
  bot.sessionsquadid += level.ftuedata.botsinfo.spawnedbots + 1;
  return bot;
}

function private ftue_bots_placebotonspawnpoint() {
  while(distance(self.botentity.origin, level.ftuedata.botsinfo.inactiveposition) > 200) {
    self.botentity setOrigin(level.ftuedata.botsinfo.inactiveposition);
    waitframe();
  }

  self.botentity function_68fd705b84420ca5();

  while(!self.botentity isonground()) {
    waitframe();
  }

  self.botentity ftue_player::function_41490cf7c642d2dd(self.spawnposition, self.spawnrotation);

  if(!self.entranceonspawn) {
    self.botentity player_utility::function_dbe5a52a6654a982();
    self.botentity player_utility::function_9d378d725bb4831e("ftue_bots::ftue_bots_placeBotOnSpawnPoint()");
    self.botentity botsetflag("disable_all_ai", 1);
    self.botentity botsetflag("god_mode", 1);
  }

  self.botentity.armorhealth = 0;
  self.botentity takeallweapons();
  startingweapon = weapon::buildweapon(self.weapon, undefined, undefined, undefined, -1, undefined, undefined, undefined, 0);
  self.botentity giveweapon(startingweapon);
  self.botentity switchtoweapon(startingweapon);
  self.botentity allowreload(0);
  self.botentity ftue_player::function_f89d8d905f739aa7();
}

function function_68fd705b84420ca5() {
  assert(isbot(self));
  self botsetflag("disable_movement", 1);
  self botsetflag("disable_attack", 1);
  self allowslide(0);
  self.var_4f19e62e5fa521b5 = 0;
  self.var_5d46d2b471e1522a = 0;
  self.var_bdf1e5e6d9a325ee = 0;
  self.var_fa0b8a2a0cfa3673 = 0;
  mind::function_8a6d2c7bff38fe07(0);
}

function ftue_bots_botmakeentrance(botstruct, style) {
  if(!isbot(botstruct.botentity)) {
    return;
  }

  botstruct.botentity botsetflag("disable_all_ai", 0);
  botstruct.botentity botsetflag("god_mode", 0);
  botstruct.botentity playershow();
  botstruct.botentity player_utility::function_4688d689820ff1ed("ftue_bots::ftue_bots_botMakeEntrance()");

  if(getdvarint(@ "ftue_bots_direct_spawn", 0) == 1) {
    botstruct.botentity ftue_player::function_41490cf7c642d2dd(botstruct.destpositions["DEFAULT"][0]);
    botstruct.botentity function_d4f87a47d7c484ed(botstruct.destpositions["DEFAULT"][1]);
    botstruct function_ba44e945e60d2be6();
  } else if(isDefined(style)) {
    switch (style) {
      case #"hash_20cd76d83c2f7487":
        if(isDefined(botstruct.destpositions["DEFAULT"])) {
          botstruct function_8342ae7e10b8cd76("DEFAULT", undefined, &function_ba44e945e60d2be6, botstruct);
        }

        break;
      case #"hash_718f4c8bdaf008f8":
        if(isDefined(botstruct.destpositions["DEFAULT"])) {
          botstruct function_8342ae7e10b8cd76("DEFAULT", undefined, &function_ba44e945e60d2be6, botstruct);
          wait 0.5;
          botstruct.botentity function_eb6fe1576dac4d2d(botstruct.shoottarget);
        }

        break;
      case #"hash_4580af3edd21d3af":
        if(isDefined(botstruct.var_2c8864c3678807d3) && isDefined(botstruct.destpositions["DEFAULT"])) {
          botstruct.botentity function_38b1e65d4ed5865b(botstruct.var_2c8864c3678807d3, botstruct.destpositions["DEFAULT"][0], botstruct.destpositions["DEFAULT"][1], &function_ba44e945e60d2be6, botstruct);
        }

        break;
      default:
        botstruct.botentity ftue_player::function_41490cf7c642d2dd(botstruct.destpositions["DEFAULT"][0]);
        botstruct.botentity function_d4f87a47d7c484ed(botstruct.destpositions["DEFAULT"][1]);
        botstruct function_ba44e945e60d2be6();
        break;
    }
  } else {
    botstruct.botentity ftue_player::function_41490cf7c642d2dd(botstruct.destpositions["DEFAULT"][0]);
    botstruct.botentity function_d4f87a47d7c484ed(botstruct.destpositions["DEFAULT"][1]);
    botstruct function_ba44e945e60d2be6();
  }

  if(botstruct.disableoutline) {
    return;
  }

  if(isDefined(level.ftuedata.botsinfo.outlinedelay)) {
    wait level.ftuedata.botsinfo.outlinedelay;
  }

  botstruct.botentity outline::hudoutline_add_channel_internal("ftue_enemies", 10, "outlinefill_nodepth_orange");
  botstruct.botentity outline::hudoutline_enable_internal(level.player, "ftue_enemies");
}

function private function_ba44e945e60d2be6() {
  self.botentity setCanDamage(1);

  if(self.shootenabled) {
    self.botentity function_eb6fe1576dac4d2d(self.shoottarget);
  }

  if(self.var_4f19e62e5fa521b5) {
    self.botentity function_cd9ecf8448850ea6();
  }
}

function ftue_bots_movetoposition(position, targetlookat, var_9b9af96080795781, callback, var_65df747f706dce60) {
  assert(isbot(self));

  if(isDefined(self.var_4f19e62e5fa521b5)) {
    self.var_4f19e62e5fa521b5 = 0;
  }

  thread function_612808a62c22e42b(position, targetlookat, var_9b9af96080795781, callback, var_65df747f706dce60);
}

function private function_612808a62c22e42b(position, targetlookat, var_9b9af96080795781, callback, var_65df747f706dce60) {
  self notify(#"hash_fb56620550c35705");
  self endon(#"death_or_disconnect");
  self endon(#"hash_fb56620550c35705");
  targetposition = getclosestpointonnavmesh(position);
  function_a20327fe19f3d132(0);

  if(isDefined(targetlookat)) {
    function_d4f87a47d7c484ed(targetlookat);
  } else if(!self.var_4f19e62e5fa521b5) {
    self.var_5d46d2b471e1522a = 0;
  }

  self botclearscriptgoal();
  self botsetpathingstyle("scripted");
  self botsetscriptgoal(targetposition, 20, "objective");
  result = bots_util::bot_waittill_goal_or_fail();

  if(result != "script_goal_changed") {
    function_a20327fe19f3d132(1);
  }

  if(isDefined(var_9b9af96080795781)) {
    function_d4f87a47d7c484ed(var_9b9af96080795781);
  }

  if(isDefined(callback)) {
    if(isDefined(var_65df747f706dce60)) {
      var_65df747f706dce60 thread[[callback]]();
    } else {
      self thread[[callback]]();
    }
  }

  return true;
}

function function_bd1861389f0e47bb(position, speed, var_9b9af96080795781, callback, var_65df747f706dce60) {
  assert(isbot(self));

  if(isDefined(self.var_4f19e62e5fa521b5)) {
    self.var_4f19e62e5fa521b5 = 0;
  }

  thread function_3ed7bcba76130515(position, speed, var_9b9af96080795781, callback, var_65df747f706dce60);
}

function private function_3ed7bcba76130515(position, speed, var_9b9af96080795781, callback, var_65df747f706dce60) {
  self notify(#"hash_fb56620550c35705");
  self endon(#"death_or_disconnect");
  self endon(#"hash_fb56620550c35705");
  targetposition = getclosestpointonnavmesh(position);
  function_a20327fe19f3d132(0);
  path = [];
  path = self findpath(self.origin, targetposition);
  self botclearscriptgoal();

  for(i = 0; i < path.size; i++) {
    while(distance2d(self.origin, path[i]) > 20) {
      direction = vectortoyaw(path[i] - self.origin);
      self botsetscriptmove(direction, 0.1, speed);
      wait 0.1;
    }
  }

  self botclearscriptgoal();
  function_a20327fe19f3d132(1);

  if(isDefined(var_9b9af96080795781)) {
    function_d4f87a47d7c484ed(var_9b9af96080795781);
  }

  if(isDefined(callback)) {
    if(isDefined(var_65df747f706dce60)) {
      var_65df747f706dce60 thread[[callback]]();
    } else {
      self thread[[callback]]();
    }
  }

  return true;
}

function function_8342ae7e10b8cd76(destinationid, speed, callback, var_65df747f706dce60) {
  assert(isbot(self.botentity) && isDefined(destinationid));
  thread function_6b812b0f71b6bf7a(destinationid, speed, callback, var_65df747f706dce60);
}

function private function_6b812b0f71b6bf7a(destinationid, speed, callback, var_65df747f706dce60) {
  movement = undefined;

  if(isDefined(speed)) {
    movement = self.botentity function_3ed7bcba76130515(self.destpositions[destinationid][0], speed, self.destpositions[destinationid][1]);
  } else {
    movement = self.botentity function_612808a62c22e42b(self.destpositions[destinationid][0], undefined, self.destpositions[destinationid][1]);
  }

  if(!movement) {
    return;
  }

  self.botentity function_6619a5dbedc72f72(self.destpositions[destinationid][2]);

  if(isDefined(callback)) {
    if(isDefined(var_65df747f706dce60)) {
      var_65df747f706dce60 thread[[callback]]();
      return;
    }

    self.botentity thread[[callback]]();
  }
}

function function_38b1e65d4ed5865b(var_b828e2205a101755, targetdestination, targetlookat, callback, var_65df747f706dce60) {
  assert(isbot(self) || isDefined(var_b828e2205a101755) || isDefined(targetdestination) || isDefined(targetlookat));
  self setOrigin(var_b828e2205a101755);
  function_a20327fe19f3d132(0);
  waitframe();

  while(self isonground() == 0) {
    waitframe();
  }

  wait 1;
  function_8342ae7e10b8cd76(0, callback, var_65df747f706dce60);
}

function function_cd9ecf8448850ea6() {
  assert(isbot(self));
  thread function_56bf657e3352a9aa();
}

function private function_56bf657e3352a9aa() {
  self notify(#"hash_fde577a9f47d7a4f");
  self endon(#"death_or_disconnect");
  self endon(#"hash_fde577a9f47d7a4f");
  self.var_4f19e62e5fa521b5 = 1;

  while(self.var_4f19e62e5fa521b5) {
    wait 5 + randomfloat(5);
    middlepos = self.origin + (level.player.origin - self.origin) / 2;
    newpos = getrandomnavpoint(middlepos, 800);
    function_612808a62c22e42b(newpos);
  }
}

function function_6619a5dbedc72f72(stance) {
  if(isbot(self)) {
    self botsetstance(stance);
  }
}

function function_a20327fe19f3d132(value) {
  if(isbot(self)) {
    self botsetflag("disable_movement", value);
  }
}

function function_d4f87a47d7c484ed(target, time) {
  assert(isbot(self));
  thread function_bafcaa2ec5c1644b(target, time);
}

function private function_bafcaa2ec5c1644b(target, time) {
  self notify(#"hash_cbc2e3fe5d45d001");
  self endon(#"death_or_disconnect");
  self endon(#"hash_cbc2e3fe5d45d001");

  if(!isDefined(time)) {
    time = 0.2;
  }

  self.var_5d46d2b471e1522a = 1;

  while(self.var_5d46d2b471e1522a) {
    if(!isDefined(target)) {
      break;
    }

    if(isstring(target)) {
      switch (target) {
        case #"hash_1119adae802dcc40":
          if(!isalive(level.player)) {
            return;
          }

          var_da54bd13bd398ae = level.player getEye() + (randomfloat(0), randomfloat(0), randomfloat(0));
          self botlookatpoint(var_da54bd13bd398ae, time, "script_forced");
          break;
        case #"hash_46f2e5a2ee89ad68":
          if(!isalive(level.ftuedata.allybots[#"allybot_1"].botentity)) {
            return;
          }

          var_da54bd13bd398ae = level.ftuedata.allybots[#"allybot_1"].botentity getEye() + (randomfloat(0), randomfloat(0), randomfloat(0));
          self botlookatpoint(var_da54bd13bd398ae, time, "script_forced");
          break;
      }
    } else if(isvector(target)) {
      self botlookatpoint(target, time, "script_forced");
    } else if(isent(target)) {
      if(!isalive(target)) {
        return;
      }

      self botlookatpoint(target.origin, time, "script_forced");
    }

    wait time;
  }
}

function function_eb6fe1576dac4d2d(target) {
  assert(isbot(self));
  thread function_9b03875151a2168b(target);
}

function private function_9b03875151a2168b(target) {
  self notify(#"hash_3ee5d9821d90790a");
  self endon(#"death_or_disconnect");
  self endon(#"hash_3ee5d9821d90790a");
  thread function_bafcaa2ec5c1644b(target);
  wait 1;
  self.var_bdf1e5e6d9a325ee = 1;

  while(self.var_bdf1e5e6d9a325ee) {
    if(isstring(target)) {
      switch (target) {
        case #"hash_1119adae802dcc40":
          if(!isalive(level.player)) {
            function_d5f02df1ab458e1b("attack");
            return 1;
          }

          if(level.player sightconetrace(self getEye(), self) < 0) {
            wait 1;
            continue;
          }

          break;
        case #"hash_46f2e5a2ee89ad68":
          if(!isalive(level.ftuedata.allybots[#"allybot_1"].botentity)) {
            function_d5f02df1ab458e1b("attack");
            return 1;
          }

          if(level.ftuedata.allybots[#"allybot_1"].botentity sightconetrace(self getEye(), self) < 0) {
            wait 1;
            continue;
          }

          break;
      }
    } else if(isent(target)) {
      if(!isalive(target)) {
        function_d5f02df1ab458e1b("attack");
        return 1;
      }

      if(target sightconetrace(self getEye(), self) < 0) {
        wait 1;
        continue;
      }
    } else {
      return;
    }

    shoottime = 0.5 + randomfloat(2);
    thread function_c33b4bed76e2434d("attack", shoottime);
    wait shoottime + 1 + randomfloat(2);
  }
}

function function_c421bf5788432550(enemies) {
  assert(isbot(self) && isDefined(enemies));
  thread function_e1c7c781015ae258(enemies);
}

function private function_e1c7c781015ae258(enemies) {
  self notify(#"hash_f197a4c869249ab9");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f197a4c869249ab9");
  self.var_fa0b8a2a0cfa3673 = 1;

  while(self.var_fa0b8a2a0cfa3673) {
    targetenemy = undefined;

    foreach(enemy in enemies) {
      enemybot = level.ftuedata.enemybots[getxhash(enemy)].botentity;

      if(!isalive(enemybot)) {
        continue;
      }

      targetenemy = enemybot;
    }

    if(!isDefined(targetenemy)) {
      return 1;
    }

    function_eb6fe1576dac4d2d(targetenemy);
    wait 3 + randomfloat(3);
  }
}

function function_857b920d685fb871(targetoperator, approachspeed, executionid, callback) {
  assert(isbot(self) || !isDefined(targetoperator));
  thread function_40a127909069eb17(targetoperator, approachspeed, executionid, callback);
}

function private function_40a127909069eb17(targetoperator, approachspeed, executionid, callback) {
  self endon(#"death_or_disconnect");

  if(isDefined(executionid)) {
    execution::_giveexecution(executionid);
  }

  self.var_5d46d2b471e1522a = 0;
  var_7c3f0f5b6acfd32c = vectorNormalize(anglesToForward(targetoperator getplayerangles()));
  var_9e6dbd60c58139ab = targetoperator.origin - var_7c3f0f5b6acfd32c * 30;

  if(distance2d(self.origin, var_9e6dbd60c58139ab) > 20) {
    if(!isDefined(approachspeed)) {
      approachspeed = 1;
    }

    function_3ed7bcba76130515(var_9e6dbd60c58139ab, approachspeed);
  }

  self botlookatpoint(targetoperator getEye(), 1);
  self enableexecutionattack();

  while(!self isinexecutionattack()) {
    function_c33b4bed76e2434d("melee", 3);
    wait 3;
  }

  while(self isinexecutionattack()) {
    waitframe();
  }

  if(isDefined(callback)) {
    self thread[[callback]]();
  }
}

function function_cfa27b5899fe0eec(var_99811609371f0d7b, attackposition, callback) {
  assert(isbot(self) || !(isDefined(var_99811609371f0d7b) && isDefined(attackposition)));
  thread function_5adbc19afef6738c(var_99811609371f0d7b, attackposition, callback);
}

function private function_5adbc19afef6738c(var_99811609371f0d7b, attackposition, callback) {
  self endon(#"death_or_disconnect");
  previousequipment = self getcurrentweapon();
  self takeallweapons();
  missilelauncher = weapon::buildweapon("iw9_la_rpapa7", undefined, undefined, undefined, -1, undefined, undefined, undefined, 0);
  self giveweapon(missilelauncher);
  self givemaxammo(missilelauncher);
  self switchtoweapon(missilelauncher);

  if(distance2d(self.origin, attackposition) > 20) {
    function_612808a62c22e42b(attackposition);
  }

  function_d4f87a47d7c484ed(var_99811609371f0d7b, 4);
  wait 0.5;
  function_c33b4bed76e2434d("ads", 4);
  wait 0.5;
  var_99811609371f0d7b ftue_vehicles::function_92f94cce3bbb7327(callback);
  function_c33b4bed76e2434d("attack", 2);
  wait 1.5;

  if(isalive(var_99811609371f0d7b) > 0) {
    var_99811609371f0d7b ftue_vehicles::function_6b72156a7d62a1db(callback);
  }

  self takeallweapons();
  self giveweapon(previousequipment);
  self givemaxammo(previousequipment);
  self switchtoweapon(previousequipment);
}

function function_c33b4bed76e2434d(var_3087ad3c13f4075e, time) {
  assert(isbot(self));
  self botpressbutton(var_3087ad3c13f4075e, time);
}

function function_d5f02df1ab458e1b(var_3087ad3c13f4075e) {
  assert(isbot(self));
  self botclearbutton(var_3087ad3c13f4075e);
}