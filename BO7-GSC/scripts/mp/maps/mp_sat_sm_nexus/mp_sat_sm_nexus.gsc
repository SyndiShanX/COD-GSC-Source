/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_nexus\mp_sat_sm_nexus.gsc
***************************************************************/

#using script_353e34c229ca1589;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_sm_nexus\gen\mp_sat_sm_nexus_art;
#using scripts\mp\maps\mp_sat_sm_nexus\mp_sat_sm_nexus_fx;
#using scripts\mp\maps\mp_sat_sm_nexus\mp_sat_sm_nexus_lighting;

#namespace mp_sat_sm_nexus;

function main() {
  mp_sat_sm_nexus_art::main();
  namespace_219374b7fecebb98::main();
  namespace_cd8baf1a820c42a6::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_nexus");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread animation_suite::animationsuite();
  thread function_75841f0fb4d2dc5b();
}

function function_75841f0fb4d2dc5b() {
  level endon(#"game_ended");
  level waittill(#"scriptables_ready");
  var_f908481c0a2bce1c = "dam";
  var_29b5c0b4a41f5c1a = 30;
  move_time = 15;
  var_34cacb4d1ae4731e = getentitylessscriptablearray("river_dam", #script_noteworthy);

  foreach(button in var_34cacb4d1ae4731e) {
    button.sound_ent = spawn("script_model", button.origin);
    button scriptable::scriptable_addusedcallbackbypart("arcwire_transmitter", &function_fb300eab879eb75e);
    button scriptable::scriptable_addnotifycallback("transmitter_damaged", &function_cd7ee8ecd49d8052);
    button thread function_b4c272a86a25f88f(var_f908481c0a2bce1c, var_29b5c0b4a41f5c1a, var_34cacb4d1ae4731e);
  }

  var_354f079fb78ad366 = getEntArray("dam_door", "targetname");

  foreach(door in var_354f079fb78ad366) {
    door.start_pos = door.origin;
    door.var_633bc70335442cdc = utility::getStruct(door.target, "targetname");
    door thread function_2e41b35dabcdca59(move_time, var_29b5c0b4a41f5c1a, var_f908481c0a2bce1c);
  }

  thread function_8a3bc837e2a8e948(var_f908481c0a2bce1c);
  var_f62144e80450f7ea = 2;
  level.var_692cd3c7adb5003b = getEntArray("vac_bot", #targetname);

  foreach(vac_bot in level.var_692cd3c7adb5003b) {
    vac_bot thread function_851b7b95c5548747(var_f62144e80450f7ea);
    vac_bot thread damage_watcher();
  }

  var_951c78c73dc751cb = "secret_door";
  var_926ebccaf6561305 = 6;
  var_d39e693261bdd888 = getentitylessscriptablearray("secret_passage", #script_noteworthy);
  var_b01256179fa1ae58 = getEntArray("secret_door", "targetname");
  var_aabc4eb23d2922eb = getEntArray("secret_door_deco", "targetname");

  foreach(var_4be9f03c4e170481 in var_aabc4eb23d2922eb) {
    if(isDefined(var_4be9f03c4e170481.script_noteworthy)) {
      foreach(door in var_b01256179fa1ae58) {
        if(isDefined(door.script_noteworthy)) {
          if(var_4be9f03c4e170481.script_noteworthy == door.script_noteworthy) {
            var_4be9f03c4e170481 linkTo(door);

            if(isDefined(var_4be9f03c4e170481.script_label)) {
              door.navmodifier = var_4be9f03c4e170481;
            }
          }
        }
      }
    }
  }

  foreach(button in var_d39e693261bdd888) {
    button.sound_ent = spawn("script_model", button.origin);
    button scriptable::scriptable_addusedcallbackbypart("arcwire_transmitter", &function_fb300eab879eb75e);
    button scriptable::scriptable_addnotifycallback("transmitter_damaged", &function_cd7ee8ecd49d8052);
    button thread function_b4c272a86a25f88f(var_951c78c73dc751cb, var_926ebccaf6561305, var_d39e693261bdd888);
  }

  var_c9d9ea02af4d7fdb = getEntArray("door_custom_interactable", "targetname");

  foreach(var_13be61a4fe36f167 in var_c9d9ea02af4d7fdb) {
    var_d39e693261bdd888[var_d39e693261bdd888.size] = var_13be61a4fe36f167;
    var_13be61a4fe36f167 thread function_a8988e779e155f32();
  }

  foreach(secret_door in var_b01256179fa1ae58) {
    secret_door.var_53de8867f1100d27 = [];
    next_target = secret_door;

    while(true) {
      if(!isDefined(next_target.target)) {
        break;
      }

      pos = utility::getStruct(next_target.target, "targetname");

      if(isDefined(pos)) {
        secret_door.var_53de8867f1100d27[secret_door.var_53de8867f1100d27.size] = pos;
        next_target = pos;
        continue;
      }

      break;
    }

    secret_door thread function_f73b2126e6221692(var_951c78c73dc751cb);
  }
}

function function_b4c272a86a25f88f(var_8c51d11f9126b2fd, var_ce06871bef28fe42, var_e3a24a061f88b0cf) {
  level endon(#"game_ended");
  var_455207c226282e7a = level.prematchperiodend <= 0;

  if(game_utility_mp::isfirstround() && !var_455207c226282e7a) {
    level waittill(#"match_start_real_countdown");
  }

  while(true) {
    level waittill("activate_" + self.script_noteworthy, e_player);

    foreach(button in var_e3a24a061f88b0cf) {
      if(isDefined(button.custom)) {
        button setusableenabled(0);
        continue;
      }

      button setscriptablepartstate("arcwire_transmitter", "activate");
      button.sound_ent playSound("sfx_mp_t10_runway_conveyor_button_push");
    }

    if(isPlayer(e_player)) {
      self.e_attacker = e_player;
    }

    level notify(var_8c51d11f9126b2fd);
    wait var_ce06871bef28fe42;

    foreach(button in var_e3a24a061f88b0cf) {
      if(isDefined(button.custom)) {
        button setusableenabled(1);
        continue;
      }

      button setscriptablepartstate("arcwire_transmitter", "standby");
    }
  }
}

function private function_fb300eab879eb75e(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  button = e_instance;
  level notify("activate_" + button.script_noteworthy, e_player);
}

function private function_cd7ee8ecd49d8052(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  button = e_instance;
  level notify("activate_" + button.script_noteworthy, var_533710b0b76c405a);
}

function function_a8988e779e155f32() {
  level endon(#"game_ended");
  timer = 6;
  self makeusable();
  self setusableenabled(1);
  thread function_1f972bc305908a48(timer);
  self setCursorHint("HINT_BUTTON");
  self sethintdisplayrange(110);
  self sethintdisplayfov(270);
  self setuserange(60);
  self setusefov(250);
  self sethintonobstruction("show");
  self.custom = 1;

  while(true) {
    self waittill(#"trigger");
    level notify("activate_" + self.script_noteworthy);

    if(isDefined(self.script_label)) {
      if(self.script_label == "book") {
        thread function_af31891a9b29cb75();
      }
    }

    wait timer;
  }
}

function function_af31891a9b29cb75() {
  level endon(#"game_ended");
  self rotateTo(self.angles + (0, 0, 20), 0.75, 0.25, 0.25);
  wait 1;
  self rotateTo(self.angles - (0, 0, 20), 0.75, 0.25, 0.25);
}

function function_1f972bc305908a48(timer) {
  level endon(#"game_ended");

  while(true) {
    self setHintString(&"mp/door_use_open");
    self setusableenabled(1);
    level waittill("activate_" + self.script_noteworthy);
    self setusableenabled(0);
    wait timer;
    self setHintString(&"mp/door_use_close");
    self setusableenabled(1);
    level waittill("activate_" + self.script_noteworthy);
    self setusableenabled(0);
    wait timer;
  }
}

function function_2e41b35dabcdca59(move_time, var_11acdbf167ebb5e0, var_c2a3861a190446dc) {
  level endon(#"game_ended");

  while(true) {
    level waittill(var_c2a3861a190446dc);
    self moveTo(self.var_633bc70335442cdc.origin, move_time);
    playsoundatpos((-757.63, -1729.42, 622.12), "evt_nexus_dam_open");
    wait var_11acdbf167ebb5e0;
    level waittill(var_c2a3861a190446dc);
    self moveTo(self.start_pos, move_time);
    playsoundatpos((-757.63, -1729.42, 622.12), "evt_nexus_dam_close");
    wait var_11acdbf167ebb5e0;
  }
}

function function_8a3bc837e2a8e948(var_c2a3861a190446dc) {
  level endon(#"game_ended");
  offset = 0;
  maxoffset = 0;
  minoffset = -36;
  var_51f8199c5ea550b9 = 2;
  ticktime = 0.05;
  function_f3a6772c8b060a41(minoffset);
  offset = minoffset;
  thread function_7ed0f1888113e0b9(var_c2a3861a190446dc);

  while(true) {
    level waittill(var_c2a3861a190446dc);
    activateworldevent("water_rising_lights");

    while(offset <= maxoffset) {
      offset += var_51f8199c5ea550b9 * ticktime;
      function_f3a6772c8b060a41(offset);
      wait ticktime;
    }

    level waittill(var_c2a3861a190446dc);
    deactivateworldevent("water_rising_lights");

    while(offset >= minoffset) {
      offset -= var_51f8199c5ea550b9 * ticktime;
      function_f3a6772c8b060a41(offset);
      wait ticktime;
    }
  }
}

function function_7ed0f1888113e0b9(var_c2a3861a190446dc) {
  screen = utility::function_30dbabe3200518b("water_level", "targetname");

  while(true) {
    level waittill(var_c2a3861a190446dc);
    screen setscriptablepartstate("screen", "low_to_high");
    wait 9;
    screen setscriptablepartstate("screen", "high");
    level waittill(var_c2a3861a190446dc);
    screen setscriptablepartstate("screen", "low_to_high");
    wait 9;
    screen setscriptablepartstate("screen", "low");
  }
}

function function_851b7b95c5548747(var_f62144e80450f7ea) {
  level endon(#"game_ended");
  self endon(#"destroyed");

  if(!isnavmeshloaded()) {
    return;
  }

  var_70f83d0893b6973a = getEnt(self.target, "targetname");
  var_70f83d0893b6973a linkTo(self);
  limit = getEnt(self.script_noteworthy, "targetname");
  end = utility::getStruct(self.target, "targetname");
  var_8670c8edd5bd297e = self.origin;
  var_d411c2a16ccf33e5 = 1;
  self playLoopSound("amb_emt_robot_vacuum_motor_lp");

  while(true) {
    var_ed2690258c70d072 = getclosestpointonnavmesh(var_70f83d0893b6973a.origin);

    if(ispointinvolume(var_ed2690258c70d072, limit)) {
      self moveTo((var_ed2690258c70d072[0], self.origin[1], self.origin[2]), var_f62144e80450f7ea);
      wait var_f62144e80450f7ea;
    }

    if(5 >= distance(self.origin, var_8670c8edd5bd297e)) {
      self rotateby((0, var_d411c2a16ccf33e5 * 90, 0), var_f62144e80450f7ea, var_f62144e80450f7ea / 3, var_f62144e80450f7ea / 3);
      wait var_f62144e80450f7ea;
      var_ed2690258c70d072 = getclosestpointonnavmesh(var_70f83d0893b6973a.origin);
      self moveTo((self.origin[0], var_ed2690258c70d072[1], self.origin[2]), var_f62144e80450f7ea, var_f62144e80450f7ea / 3, var_f62144e80450f7ea / 3);
      wait var_f62144e80450f7ea;
      self rotateby((0, var_d411c2a16ccf33e5 * 90, 0), var_f62144e80450f7ea, var_f62144e80450f7ea / 3, var_f62144e80450f7ea / 3);
      wait var_f62144e80450f7ea;
      var_d411c2a16ccf33e5 *= -1;
      continue;
    }

    if(isDefined(end)) {
      if(20 >= distance(self.origin, end.origin)) {
        var_ed2690258c70d072 = end.origin;
        self moveTo((var_ed2690258c70d072[0], self.origin[1], self.origin[2]), var_f62144e80450f7ea);
        self rotateTo(end.angles, var_f62144e80450f7ea);
        wait var_f62144e80450f7ea;
        var_ed2690258c70d072 = utility::getStruct(end.target, "targetname");

        while(true) {
          if(isDefined(var_ed2690258c70d072)) {
            self moveTo((var_ed2690258c70d072.origin[0], var_ed2690258c70d072.origin[1], self.origin[2]), 2);
            wait 2;
            self rotateTo(var_ed2690258c70d072.angles, 2);
            wait 2;

            if(isDefined(var_ed2690258c70d072.script_noteworthy)) {
              wait int(var_ed2690258c70d072.script_noteworthy);
            }

            if(isDefined(var_ed2690258c70d072.target)) {
              var_ed2690258c70d072 = utility::getStruct(var_ed2690258c70d072.target, "targetname");
            } else {
              var_ed2690258c70d072 = undefined;
            }

            continue;
          }

          break;
        }
      }
    }

    var_8670c8edd5bd297e = self.origin;
  }
}

function damage_watcher() {
  var_70f83d0893b6973a = getEnt(self.target, "targetname");
  self setCanDamage(1);
  self waittill(#"damage");
  self notify(#"destroyed");
  playFXOnTag(utility::getfx("robot_vacuum_death"), self, "tag_origin");
  self stoploopsound("amb_emt_robot_vacuum_motor_lp");
  self playsoundonmovingent("dst_vacume_robot");
  var_ed2690258c70d072 = getclosestpointonnavmesh(var_70f83d0893b6973a.origin);
  self moveTo((var_ed2690258c70d072[0], var_ed2690258c70d072[1], self.origin[2]), 2, 0, 2);
}

function function_f73b2126e6221692(var_951c78c73dc751cb) {
  level endon(#"game_ended");
  index = 0;

  while(index < self.var_53de8867f1100d27.size - 1) {
    index++;
    self moveTo(self.var_53de8867f1100d27[index].origin, 3);
    waitframe();
  }

  if(isDefined(self.navmodifier)) {}

  for(var_828cbde1a34a8101 = createnavobstaclebyent(self.navmodifier); true; var_828cbde1a34a8101 = createnavobstaclebyent(self.navmodifier)) {
    level waittill(var_951c78c73dc751cb);
    self playsoundonmovingent("evt_nexus_sliding_doors_close");

    while(index > 0) {
      index--;
      self moveTo(self.var_53de8867f1100d27[index].origin, 3, 1.5, 1.5);
      wait 3;
    }

    if(isDefined(var_828cbde1a34a8101)) {
      destroynavobstacle(var_828cbde1a34a8101);
    }

    level waittill(var_951c78c73dc751cb);
    self playsoundonmovingent("evt_nexus_sliding_doors_open");

    while(index < self.var_53de8867f1100d27.size - 1) {
      index++;
      self moveTo(self.var_53de8867f1100d27[index].origin, 3, 1.5, 1.5);
      wait 3;
    }

    if(isDefined(self.navmodifier)) {}
  }
}