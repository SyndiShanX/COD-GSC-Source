/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\destructible.gsc
***************************************/

#using script_2bf5529af94c9a0;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_734dce84c468439b;
#using scripts\common\anim;
#using scripts\common\rockable_vehicles;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\anim;
#using scripts\mp\gameobjects;
#using scripts\mp\rank;

#namespace destructible;

function init() {}

function script_model_anims() {}

#using_animtree("script_model");

function create_player_rig(player, animname, rig_model) {
  if(!isDefined(player) || isDefined(player.player_rig)) {
    return;
  }

  player.animname = animname;

  if(!isDefined(rig_model)) {
    rig_model = "viewhands_base_iw8";
  }

  player.player_rig = spawn("script_model", player.origin);
  player.player_rig setModel(rig_model);
  player.player_rig hide();
  player.player_rig.animname = animname;
  player.player_rig useanimtree(#animtree);
  player playerlinktodelta(player.player_rig, "tag_player", 1, 0, 0, 0, 0, 0, 0);
  player watch_remove_rig();
  remove_player_rig(player);
}

function remove_player_rig(player) {
  if(!(isDefined(player) && isDefined(player.player_rig))) {
    return;
  }

  player unlink();
  droppos = player getdroptofloorposition(player.origin);

  if(isDefined(droppos)) {
    player setOrigin(droppos);
  } else {
    player setOrigin(player.origin + (0, 0, 100));
  }

  player.player_rig delete();
  player.player_rig = undefined;
}

function watch_remove_rig(struct) {
  utility::waittill_any("remove_rig", "death_or_disconnect");
}

function add_destructible_array(value, type) {
  array = getEntArray(value, type);

  foreach(ent in array) {
    destructible = spawnStruct();
    add_destructible(destructible, ent);
    destructible assigninteractteam(level.teamnamelist);

    if(!isDefined(level.destructibles[value])) {
      level.destructibles[value] = [];
    }

    level.destructibles[value][level.destructibles[value].size] = destructible;
    destructible process_action("init");
  }
}

function add_destructible(struct, ent) {
  if(!isDefined(struct.ents)) {
    struct.ents = [];
  }

  struct read_properties(ent);
  struct read_actions(ent);
  struct.ents[struct.ents.size] = ent;
  ent.parent = struct;

  if(isDefined(ent.target)) {
    targets = getEntArray(ent.target, #targetname);

    if(isDefined(targets) && targets.size > 0) {
      foreach(target in targets) {
        add_destructible(struct, target);
      }
    }
  }
}

function read_properties(ent) {
  if(!isDefined(ent)) {
    return;
  }

  switch (ent.classname) {
    case #"hash_5e80cefd309127e7":
      self.use_trigger = ent;
      break;
    case #"hash_34386070076b3ec1":
      label = ent.script_label;

      if(isDefined(label)) {
        switch (label) {
          case #"hash_bab519a8c9a664ee":
            if(!isDefined(self.useobjects)) {
              self.useobjects = [];
            }

            self.useobjects["front"] = setup_bomb_object(ent.origin);
            self.useobjects["front"].scenenodekey = "front";
            break;
          case #"hash_e1339489d1059713":
            if(!isDefined(self.scenenodes)) {
              self.scenenodes = [];
            }

            self.scenenodes["front"] = ent;
            break;
          case #"hash_5ca8db6dafc678d0":
            if(!isDefined(self.useobjects)) {
              self.useobjects = [];
            }

            self.useobjects["back"] = setup_bomb_object(ent.origin);
            self.useobjects["back"].scenenodekey = "back";
            break;
          case #"hash_383a7c211337491f":
            if(!isDefined(self.scenenodes)) {
              self.scenenodes = [];
            }

            self.scenenodes["back"] = ent;
            break;
        }
      }

      break;
    case #"hash_efad986c2d96044e":
      self.scriptable = ent;
      break;
  }
}

function read_actions(ent) {
  if(!isDefined(ent.script_noteworthy)) {
    return;
  }

  types = strtok(ent.script_noteworthy, ",");

  foreach(type in types) {
    actions = strtok(type, "|");

    if(!isDefined(actions)) {
      return;
    }

    if(actions.size < 2) {
      return;
    }

    type = actions[0];

    if(!isDefined(ent.actions)) {
      ent.actions = [];
    }

    if(!isDefined(ent.actions[type])) {
      ent.actions[type] = [];
    }

    for(index = 1; index < actions.size; index++) {
      ent.actions[type][ent.actions[type].size] = actions[index];
    }
  }
}

function waittime_process_action(type, time) {
  level endon(#"game_ended");
  wait time;
  process_action(type);
}

function waitmsg_process_action(waitmsg) {
  level endon(#"game_ended");
  self waittill(waitmsg);
  process_action(waitmsg);
}

function process_action(type) {
  if(!isDefined(self.ents)) {
    return;
  }

  foreach(ent in self.ents) {
    if(isDefined(ent.actions) && isDefined(ent.actions[type])) {
      foreach(action in ent.actions[type]) {
        ent actionmap(action);
      }
    }
  }

  self.state = type;
}

function actionmap(action) {
  switch (action) {
    case #"hash_ca51c18a00a0a89c":
      self show();
      break;
    case #"hash_7ebb454a971d80d":
      self hide();
      break;
    case #"hash_b669df4fb84dddd4":
      self solid();
      break;
    case #"hash_814a3d48452ddccd":
      self notsolid();
      break;
    case #"hash_47ef848af9047e3d":
      self disconnectPaths();
      break;
    case #"hash_491ccd849f5f0b23":
      self connectpaths();
      break;
    case #"hash_9fc8c71433fa319d":
      explosionorigin = self.origin;
      rot = self.angles;
      explosioneffect = spawnfx(level._effect["breach_explode"], explosionorigin, anglesToForward(rot) * -1, (0, 0, 1));
      triggerfx(explosioneffect);
      physicsexplosionsphere(explosionorigin, 200, 100, 3);
      playrumbleonposition("grenade_rumble", explosionorigin);
      earthquake(0.5, 1, explosionorigin, 1500);
      self.parent.plantedbomb setscriptablepartstate("bomb", "destroy");
      break;
  }
}

function setup_bomb_object(position) {
  useobject = gameobjects::createhintobject(position, "HINT_BUTTON", "hud_icon_c4_plant", &"mp/breach", undefined, undefined, undefined, 800, 120, 72, 120);

  if(!isDefined(level.breachusetriggers)) {
    level.breachusetriggers = [];
  }

  level.breachusetriggers[level.breachusetriggers.size] = useobject;
  self.defused = 0;
  thread usetriggerthink(useobject);
  return useobject;
}

function bomb_planted_think(scenenodekey, player) {
  plantedteam = player.team;
  self.defused = 0;

  if(!isDefined(self.breachindex)) {
    if(!isDefined(level.breachindex)) {
      level.breachindex = 0;
    } else {
      level.breachindex++;
    }

    self.breachindex = level.breachindex;
  }

  bomb_fuse_think(plantedteam);

  if(!self.defused) {
    process_action("destroyed");
    explosionorigin = self.useobjects[scenenodekey].origin;

    if(isDefined(self.scriptable)) {
      if(scenenodekey == "front") {
        self.scriptable setscriptablepartstate("base", "destroyFront");
      } else {
        self.scriptable setscriptablepartstate("base", "destroyBack");
      }
    } else {
      rot = self.useobjects[scenenodekey].angles;
      explosioneffect = spawnfx(level._effect["breach_explode"], explosionorigin, anglesToForward(rot) * -1, (0, 0, 1));
      triggerfx(explosioneffect);
      self.plantedbomb setscriptablepartstate("bomb", "destroy");
    }

    physicsexplosionsphere(explosionorigin, 200, 100, 3);
    playrumbleonposition("grenade_rumble", explosionorigin);
    earthquake(0.5, 1, explosionorigin, 1500);

    foreach(entry in self.useobjects) {
      entry delete();
      level.breachusetriggers = arrayremove(level.breachusetriggers, entry);
    }

    wait 0.1;

    if(isDefined(player)) {
      self.plantedbomb radiusdamage(self.plantedbomb.origin, 300, 120, 10, player, "MOD_EXPLOSIVE", "bomb_site_mp");
    } else {
      self.plantedbomb radiusdamage(self.plantedbomb.origin, 300, 120, 10, undefined, "MOD_EXPLOSIVE", "bomb_site_mp");
    }

    if(isDefined(level.hostages)) {
      thread playhostagehelp(self.plantedbomb.origin);
    }
  }

  self.plantedbomb delete();
  self.plantedbomb = undefined;
  self.plantedkey = undefined;
  setomnvar("ui_ingame_timer_" + self.breachindex, 0);
  setomnvar("ui_ingame_timer_ent_" + self.breachindex, undefined);

  if(self.defused) {
    foreach(entry in self.useobjects) {
      entry setHintString(&"mp/breach");
    }

    assigninteractteam(level.teamnamelist);
    process_action("init");
  }
}

function playhostagehelp(origin) {
  wait 1;

  if(distance2d(level.hostages[0].origin, origin) < 500) {
    level.hostages[0] playSound("dx_mpb_us3_hvt_up");
  }
}

function bomb_fuse_think(team) {
  self endon(#"Defused");

  foreach(entry in self.useobjects) {
    entry setHintString(&"mp/breach_defuse");
  }

  self.timerobject = spawn("script_model", self.plantedbomb.origin);
  self.timerobject makeusable();
  assigninteractteam(team_utility::getenemyteams(team));
  currenttime = gettime();
  bombendtime = int(currenttime + 5000);
  setomnvar("ui_ingame_timer_" + self.breachindex, bombendtime);
  setomnvar("ui_ingame_timer_ent_" + self.breachindex, self.timerobject);
  var_f4f3f0356fef8102 = bombendtime - currenttime;

  while(!self.defused && var_f4f3f0356fef8102 > 0) {
    currenttime = gettime();
    var_f4f3f0356fef8102 = bombendtime - currenttime;

    if(var_f4f3f0356fef8102 < 1500) {
      if(var_f4f3f0356fef8102 <= 250) {
        self.plantedbomb playSound("breach_warning_beep_05");
      } else if(var_f4f3f0356fef8102 < 500) {
        self.plantedbomb playSound("breach_warning_beep_04");
      } else if(var_f4f3f0356fef8102 < 1500) {
        self.plantedbomb playSound("breach_warning_beep_03");
      } else {
        self.plantedbomb playSound("breach_warning_beep_02");
      }

      wait 0.25;
    } else if(var_f4f3f0356fef8102 < 3500) {
      self.plantedbomb playSound("breach_warning_beep_02");
      wait 0.5;
    } else {
      self.plantedbomb playSound("breach_warning_beep_01");
      wait 1;
    }

    if(var_f4f3f0356fef8102 < 0) {
      break;
    }
  }
}

function usetriggerthink(trigger) {
  while(true) {
    trigger waittill(#"trigger", player);

    if(!arraycontains(self.interactteams, player.team)) {
      continue;
    }

    if(player weapon::grenadeinpullback()) {
      return 0;
    }

    if(player meleeButtonPressed()) {
      return 0;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    if(!isDefined(self.plantedbomb)) {
      plantbreachc4(trigger, player);
      continue;
    }

    defusec4(player);
  }
}

function plantbreachc4(trigger, player) {
  thread watchplayerdeath(player);
  player.linktoent = player utility::spawn_tag_origin();
  player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 0, 0, 0);
  player.linktoent moveTo(self.scenenodes[trigger.scenenodekey].origin, 0.25, 0.1, 0.1);
  player.linktoent rotateTo(self.scenenodes[trigger.scenenodekey].angles, 0.25, 0.1, 0.1);
  player setstance("stand");

  if(!player givegunless()) {
    player unlink();
    player.linktoent delete();
    player.linktoent = undefined;
    return false;
  }

  if(self.cancelplant) {
    return false;
  }

  player unlink();
  player.linktoent delete();
  player.linktoent = undefined;
  player setOrigin(self.scenenodes[trigger.scenenodekey].origin);
  player setplayerangles(self.scenenodes[trigger.scenenodekey].angles);

  foreach(entry in self.useobjects) {
    entry hide();
  }

  faction = player.team == "allies" ? "usp1" : "afp1";
  player queuedialogforplayer(#"queue1", "dx_mpp_" + faction + "_breach_plant", "cop_breach_plant", 2);
  thread create_player_rig(player, "planter");
  player thread anim_mp::anim_player_solo(player, player.player_rig, "plant");
  wm_c4 = spawn("script_model", self.scenenodes[trigger.scenenodekey].origin);
  wm_c4 setModel("offhand_wm_c4");
  wm_c4.animname = "c4";
  wm_c4 useanimtree(#animtree);
  self.plantedbomb = wm_c4;
  self.plantedkey = trigger.scenenodekey;
  self.scenenodes[trigger.scenenodekey] thread animation::anim_single_solo(wm_c4, "plant");
  animlength = getanimlength(level.scr_anim["planter"]["plant"]);
  armedtimeoffset = 0.5;
  wait animlength - armedtimeoffset;

  if(self.cancelplant) {
    return false;
  }

  thread bomb_planted_think(trigger.scenenodekey, player);
  givebreachscore(player);
  wait armedtimeoffset - 0.1;
  player thread takegunless();
  remove_player_rig(player);
  process_action("onuse");
  self notify(#"hash_acfee8403a162682");
  return true;
}

function watchplayerdeath(player) {
  self endon(#"hash_acfee8403a162682");
  self.cancelplant = 0;

  while(true) {
    if(!isDefined(player) || !player::isreallyalive(player)) {
      foreach(entry in self.useobjects) {
        entry show();
      }

      if(isDefined(self.plantedbomb)) {
        self.plantedbomb delete();
        self.plantedbomb = undefined;
        self.plantedkey = undefined;
      }

      self.cancelplant = 1;
      break;
    }

    waitframe();
  }
}

function allowplayertobreach(player) {
  if(isDefined(level.breachusetriggers)) {
    foreach(trigger in level.breachusetriggers) {
      trigger enableplayeruse(player);
    }
  }
}

function disallowplayertobreach(player) {
  if(isDefined(level.breachusetriggers)) {
    foreach(trigger in level.breachusetriggers) {
      trigger disableplayeruse(player);
    }
  }
}

function defusec4(player) {
  self.defused = 1;
  self notify(#"Defused");
  givedefusescore(player);
}

function onplayerjoinedteam(player) {
  foreach(array in level.destructibles) {
    foreach(d in array) {
      d applyinteractteam(player);
    }
  }
}

function assigninteractteam(teams) {
  self.interactteams = teams;

  foreach(player in level.players) {
    applyinteractteam(player);
  }
}

function applyinteractteam(player) {
  if(self.state == "destroyed") {
    return;
  }

  if(!isDefined(self.useobjects)) {
    return;
  }

  if(arraycontains(self.interactteams, player.team)) {
    if(isDefined(self.plantedbomb)) {
      self.timerobject hidefromplayer(player);

      foreach(key, entry in self.useobjects) {
        if(key == self.plantedkey) {
          entry setuseholdduration("duration_medium");
          entry enableplayeruse(player);
          entry showtoplayer(player);
          continue;
        }

        entry disableplayeruse(player);
        entry hidefromplayer(player);
      }
    } else {
      foreach(key, entry in self.useobjects) {
        entry setuseholdduration("duration_short");
        entry enableplayeruse(player);
        entry showtoplayer(player);
      }
    }

    return;
  }

  if(isDefined(self.plantedbomb)) {
    self.timerobject showtoplayer(player);
  }

  foreach(entry in self.useobjects) {
    entry disableplayeruse(player);
    entry hidefromplayer(player);
  }
}

function givebreachscore(player) {
  event = #"breach";
  points = rank::getscoreinfovalue(event);
  player thread rank::giverankxp(event, points);
  player thread rank::scoreeventpopup(event);
}

function givedefusescore(player) {
  event = #"breach_defuse";
  points = rank::getscoreinfovalue(event);
  player thread rank::giverankxp(event, points);
  player thread rank::scoreeventpopup(event);
}

function givegunless() {
  self endon(#"death_or_disconnect");
  gunless = makeweapon("iw8_gunless");
  inventory_utility::_giveweapon(gunless, undefined, undefined, 1);
  success = inventory_utility::domonitoredweaponswitch(gunless, 0);

  if(success) {
    self.gunnlessweapon = gunless;
    val::set("gunless", "weapon_switch", 0);
    val::set("gunless", "offhand_weapons", 0);
    val::set("gunless", "melee", 0);
  } else {
    inventory_utility::_takeweapon(gunless);
    inventory_utility::forcevalidweapon();
  }

  return success;
}

function takegunless() {
  self endon(#"death_or_disconnect");

  if(!isDefined(self.gunnlessweapon) || !self hasweapon(self.gunnlessweapon)) {
    return;
  }

  self.takinggunless = 1;

  while(self hasweapon(self.gunnlessweapon)) {
    if(!inventory_utility::iscurrentweapon(self.gunnlessweapon)) {
      inventory_utility::abortmonitoredweaponswitch(self.gunnlessweapon);
    } else {
      inventory_utility::_takeweapon(self.gunnlessweapon);
      inventory_utility::forcevalidweapon();
    }

    waitframe();
  }

  self.takinggunless = 0;
  self.gunnlessweapon = undefined;
  val::reset_all("gunless");
}

function rockable_cars_init() {
  waitframe();
  rockable_vehicles::rockable_cars_init();

  if(level.projectbundle.var_1067dc4fffdf80b5) {
    level thread function_328ac3fb2f9bdbd8();
    return;
  }

  level thread rockable_cars_watch_players();
}

function private function_328ac3fb2f9bdbd8() {
  if(!(isDefined(level.rockablecars) && isDefined(level.rockablecars.cars)) || level.rockablecars.cars.size == 0) {
    return;
  }

  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(!player::isreallyalive(player)) {
        continue;
      }

      if(player ismantling() || !player isonground()) {
        continue;
      }

      car = player getmovingplatformparent();

      if(!car || !car.var_74b4660926b3c4f3 || car.var_8d918d553d786fb2) {
        continue;
      }

      btwn = player.origin - car.toppoint;

      if(vectordot(btwn, car.up) < 0) {
        continue;
      }

      forwarddot = vectordot(btwn, car.forward);
      rightdot = vectordot(btwn, car.right);

      if(forwarddot >= 0) {
        rock = rightdot >= 0 ? #"front_right" : #"front_left";
      } else {
        rock = rightdot >= 0 ? #"back_right" : #"back_left";
      }

      car thread function_953de4132f2ed0e(player, rock);
    }

    waitframe();
  }
}

function private function_953de4132f2ed0e(player, var_7b69e340f47062b6) {
  self.var_8d918d553d786fb2 = 1;
  self setscriptablepartstate(level.projectbundle.var_123b00100ba4c517 ?? #"anim_playerstandrock", var_7b69e340f47062b6, 0);

  while(true) {
    waitframe();

    if(!isDefined(player) || !player::isreallyalive(player)) {
      break;
    }

    if(player ismantling() || !player isonground()) {
      break;
    }

    movingplatformparent = player getmovingplatformparent();

    if(movingplatformparent != self) {
      break;
    }

    btwn = player.origin - self.toppoint;

    if(vectordot(btwn, self.up) < 0) {
      break;
    }

    forwarddot = vectordot(btwn, self.forward);
    rightdot = vectordot(btwn, self.right);

    if(forwarddot >= 0) {
      rock = rightdot >= 0 ? #"front_right" : #"front_left";
    } else {
      rock = rightdot >= 0 ? #"back_right" : #"back_left";
    }

    if(rock == var_7b69e340f47062b6) {
      continue;
    }

    self setscriptablepartstate(level.projectbundle.var_123b00100ba4c517 ?? #"anim_playerstandrock", rock, 0);
    var_7b69e340f47062b6 = rock;
  }

  self setscriptablepartstate(level.projectbundle.var_123b00100ba4c517 ?? #"anim_playerstandrock", hashcat(var_7b69e340f47062b6, "_up"), 0);

  while(self getscriptablepartstate(level.projectbundle.var_123b00100ba4c517 ?? #"anim_playerstandrock", 1) != #"off") {
    waitframe();
  }

  self.var_8d918d553d786fb2 = undefined;
}

function private rockable_cars_watch_players() {
  if(!(isDefined(level.rockablecars) && isDefined(level.rockablecars.cars)) || level.rockablecars.cars.size == 0) {
    return;
  }

  waitframe();
  function_5e1df6024557e751();
  level endon(#"game_ended");
  rockablecars = level.rockablecars.var_4c74567ff53cfd7a ?? level.rockablecars.cars;

  while(true) {
    foreach(player in level.players) {
      car = player getmovingplatformparent();

      if(!car || !car.var_74b4660926b3c4f3) {
        continue;
      }

      if(!level.rockablecars.var_4c74567ff53cfd7a[car.entnum ?? utility::get_entity_number(car)]) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      if(player ismantling() || !player isonground()) {
        continue;
      }

      btwn = player.origin - car.toppoint;

      if(vectordot(btwn, car.up) < 0) {
        continue;
      }

      forwarddot = vectordot(btwn, car.forward);
      rightdot = vectordot(btwn, car.right);

      if(forwarddot >= 0) {
        rock = rightdot >= 0 ? #"front_right" : #"front_left";
      } else {
        rock = rightdot >= 0 ? #"back_right" : #"back_left";
      }

      if(player.lastrock == rock) {
        continue;
      }

      if(!isDefined(car.players[player.entnum ?? utility::get_entity_number(player)])) {
        car rockable_car_add_player(player);
      }

      var_dfb6ff51ad0c8a86 = abs(forwarddot) / car.halflength;

      if(var_dfb6ff51ad0c8a86 > 1) {
        continue;
      }

      halfwidthratio = abs(rightdot) / car.halfwidth;

      if(halfwidthratio > 1) {
        continue;
      }

      if(var_dfb6ff51ad0c8a86 > 0.4 && halfwidthratio > 0) {
        car rockable_car_rock(player, var_dfb6ff51ad0c8a86, halfwidthratio, forwarddot, rightdot, rock);
      }
    }

    now = gettime();

    foreach(car in rockablecars) {
      if(!isDefined(car)) {
        continue;
      }

      foreach(id, player in car.players) {
        touchdelay = now - car.touchtimes[id];

        if(!isDefined(player) || !player::isreallyalive(player)) {
          car rockable_car_remove_player(player, id, undefined, 0);
          continue;
        }

        if(player ismantling() || !player isonground()) {
          car rockable_car_remove_player(player, id, touchdelay, 1);
          continue;
        }

        movingplatformparent = player getmovingplatformparent();

        if(movingplatformparent != car) {
          car rockable_car_remove_player(player, id, touchdelay, 1);
          continue;
        }

        btwn = player.origin - car.toppoint;

        if(vectordot(btwn, car.up) < 0) {
          car rockable_car_remove_player(player, id, touchdelay, 1);
          continue;
        }

        if(abs(vectordot(btwn, car.forward)) / car.halflength > 1) {
          car rockable_car_remove_player(player, id, touchdelay, 1);
          continue;
        }

        if(abs(vectordot(btwn, car.right)) / car.halfwidth > 1) {
          car rockable_car_remove_player(player, id, touchdelay, 1);
          continue;
        }

        car.touchtimes[id] = now;
      }
    }

    waitframe();
  }
}

function private function_5e1df6024557e751() {
  mapinfoname = getactivemapinfobundlename();

  if(mapinfoname && !function_b6f868c0d5ba41aa("mapinfo", mapinfoname, #"hash_e78234bd1c23d8bf")) {
    return;
  }

  level.rockablecars.var_4c74567ff53cfd7a = [];

  foreach(car in level.rockablecars.cars) {
    if(!isDefined(car)) {
      continue;
    }

    if(!ispointonnavmesh(car.origin)) {
      continue;
    }

    level.rockablecars.var_4c74567ff53cfd7a[car.entnum ?? utility::get_entity_number(car)] = car;
  }
}

function rockable_car_add_player(player) {
  self.players[player.entnum] = player;
  self.touchtimes[player.entnum] = gettime();
}

function rockable_car_remove_player(player, id, touchdelay, var_88e02e011dc99b74) {
  if(var_88e02e011dc99b74) {
    if(touchdelay >= 200) {
      self.players[id] = undefined;
      self.touchtimes[id] = undefined;
      self.rocktimes[id] = undefined;

      if(isDefined(player)) {
        player.lastrock = undefined;
      }
    }

    return;
  }

  self.players[id] = undefined;
  self.touchtimes[id] = undefined;
  self.rocktimes[id] = undefined;

  if(isDefined(player)) {
    player.lastrock = undefined;
  }
}

function rockable_car_rock(player, var_dfb6ff51ad0c8a86, halfwidthratio, forwarddot, rightdot, rock) {
  self setscriptablepartstate(level.projectbundle.var_123b00100ba4c517 ?? #"anim_playerstandrock", rock, 0);
  self.rocktimes[player.entnum ?? utility::get_entity_number(player)] = gettime();
  player.lastrock = rock;
}