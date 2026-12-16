/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_208a12cbcccbfa63.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;

#namespace trigger;

function triggerutilityinit() {
  var_771b4366b20af151 = getEntArray("trigger_multiple_mp_enterexit", #classname);

  foreach(trigger in var_771b4366b20af151) {
    makeenterexittrigger(trigger);
  }

  var_f6a12f4c7e5f1498 = getEntArray("trigger_multiple_flag_set", #classname);

  foreach(trigger in var_f6a12f4c7e5f1498) {
    trigger function_c78a2fbdc2a6450d();
    trigger thread function_f6a12f4c7e5f1498(trigger.script_flag);
  }

  var_b9601b064ab62685 = getEntArray("trigger_multiple_flag_clear", #classname);

  foreach(trigger in var_b9601b064ab62685) {
    trigger function_c78a2fbdc2a6450d();
    trigger thread function_f6a12f4c7e5f1498(undefined, trigger.script_flag);
  }

  var_2a9b405988dccebe = getEntArray("trigger_multiple_flag_set_touching", #classname);

  foreach(trigger in var_2a9b405988dccebe) {
    trigger function_c78a2fbdc2a6450d();
    trigger thread function_7d2bac578e9bd697();
  }

  var_5b4e2994c14c6750 = getnoentvolumearray("noent_volume_trigger_flag_set", #classname);

  foreach(trigger in var_5b4e2994c14c6750) {
    trigger function_c78a2fbdc2a6450d();
    trigger thread function_f6a12f4c7e5f1498(trigger.script_flag);
  }

  var_bc490d258d591b0d = getnoentvolumearray("noent_volume_trigger_flag_clear", #classname);

  foreach(trigger in var_bc490d258d591b0d) {
    trigger function_c78a2fbdc2a6450d();
    trigger thread function_f6a12f4c7e5f1498(undefined, trigger.script_flag);
  }

  var_a4494990e39b18f4 = getnoentvolumearray("noent_volume_trigger_flag_set_touching", #classname);

  foreach(trigger in var_a4494990e39b18f4) {
    trigger function_c78a2fbdc2a6450d();
    trigger thread function_7d2bac578e9bd697();
  }
}

function private function_f6a12f4c7e5f1498(set_flag, clear_flag) {
  assert(isDefined(set_flag) || isDefined(clear_flag) || isDefined(self.script_flag_set) || isDefined(self.script_ent_flag_set) || isDefined(self.script_flag_clear) || isDefined(self.script_ent_flag_clear));
  trigger = self;
  trigger endon(#"death_or_disconnect");

  while(true) {
    trigger waittill(#"trigger", other);
    thread function_acdddeb93afd5c20(trigger, set_flag, clear_flag, other);
  }
}

function private function_acdddeb93afd5c20(trigger, set_flag, clear_flag, other) {
  trigger utility::script_delay();

  if(isDefined(set_flag) && isDefined(other)) {
    utility::flag_set(set_flag, other);
  }

  if(isDefined(clear_flag)) {
    utility::flag_clear(clear_flag);
  }

  if(isDefined(trigger.script_flag_set) && isDefined(other)) {
    utility::flag_set(trigger.script_flag_set, other);
  }

  if(isDefined(trigger.script_ent_flag_set) && isDefined(other)) {
    other utility::ent_flag_set(trigger.script_ent_flag_set);
  }

  if(isDefined(trigger.script_flag_clear)) {
    utility::flag_clear(trigger.script_flag_clear);
  }

  if(isDefined(trigger.script_ent_flag_clear) && isDefined(other)) {
    other utility::ent_flag_clear(trigger.script_ent_flag_clear);
  }
}

function private function_7d2bac578e9bd697() {
  self endon(#"death_or_disconnect");

  if(!isDefined(self.script_flag) && !isDefined(self.script_ent_flag_set)) {
    assertmsg("<dev string:x24>");
  }

  while(true) {
    self waittill(#"trigger", other);
    function_af729507dfab30(other, self.script_flag);
  }
}

function private function_af729507dfab30(ent, flag) {
  id = ent getentitynumber();

  if(self.var_f11376e76562bf0d[id] != ent) {
    var_e2b7c901cbef8a99 = 0;

    if(!isDefined(self.var_f11376e76562bf0d)) {
      self.var_f11376e76562bf0d = [];
      var_e2b7c901cbef8a99 = 1;
    }

    self.var_f11376e76562bf0d[id] = ent;

    if(var_e2b7c901cbef8a99) {
      thread function_5bd1b2e2b259c345(flag);
    }
  }
}

function private function_5bd1b2e2b259c345(flag) {
  trigger = self;
  trigger utility::script_delay();

  while(isDefined(trigger)) {
    foreach(key, ent in trigger.var_f11376e76562bf0d) {
      if(!isalive(ent) || !ent istouching(trigger)) {
        trigger.var_f11376e76562bf0d[key] = undefined;

        if(isDefined(trigger.script_ent_flag_set) && isDefined(ent)) {
          ent utility::ent_flag_clear(trigger.script_ent_flag_set);
        }

        continue;
      }

      if(isDefined(ent)) {
        if(isDefined(trigger.script_ent_flag_set)) {
          ent utility::ent_flag_set(trigger.script_ent_flag_set);
        }
      }
    }

    if(trigger.var_f11376e76562bf0d.size == 0) {
      trigger.var_f11376e76562bf0d = undefined;
      break;
    }

    if(isDefined(flag)) {
      utility::flag_set(flag);
    }

    wait 0.25;
  }

  if(isDefined(flag)) {
    utility::flag_clear(flag);
  }
}

function private function_c78a2fbdc2a6450d() {
  if(isDefined(self.script_flag_true)) {
    level thread function_8e82df2d33d0f11b(self);
  }

  if(isDefined(self.script_flag_false)) {
    level thread function_74508e1e89cee826(self);
  }
}

function private function_74508e1e89cee826(trigger) {
  tokens = utility::create_flags_and_return_tokens(trigger.script_flag_false);
  trigger function_35d1d64ad0af8c75(tokens);
  trigger utility::update_trigger_based_on_flags();
}

function private function_8e82df2d33d0f11b(trigger) {
  tokens = utility::create_flags_and_return_tokens(trigger.script_flag_true);
  trigger function_35d1d64ad0af8c75(tokens);
  trigger utility::update_trigger_based_on_flags();
}

function private function_35d1d64ad0af8c75(tokens) {
  for(i = 0; i < tokens.size; i++) {
    flag = tokens[i];

    if(!isDefined(level.trigger_flags[flag])) {
      level.trigger_flags[flag] = [];
    }

    level.trigger_flags[flag][level.trigger_flags[flag].size] = self;
  }
}

function makeenterexittrigger(trigger, enterfunc, exitfunc, var_6f7dcdd5c355e916, var_bf88e70ecb0e80ca, filterfunc, payload, var_333384ff46564ab3) {
  trigger thread triggerenterthink(enterfunc, exitfunc, var_6f7dcdd5c355e916, var_bf88e70ecb0e80ca, filterfunc, payload, var_333384ff46564ab3);
}

function triggerenterthink(enterfunc, exitfunc, var_6f7dcdd5c355e916, var_bf88e70ecb0e80ca, filterfunc, payload, var_333384ff46564ab3 = 0) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_73537c07898a047a");
  self endon(#"hash_bf0ef46ecac5ff4a");

  if(!isDefined(self.triggerenterents)) {
    self.triggerenterents = [];
  }

  if(!isDefined(self.var_a06757bbd3e0917e)) {
    self.var_a06757bbd3e0917e = [];
  }

  triggerenterents = [];
  triggerinsidetimes = [];
  thread triggerexitthink(exitfunc, var_bf88e70ecb0e80ca, payload, triggerenterents, triggerinsidetimes);

  while(true) {
    self waittill(#"trigger", triggeringent);
    onentertrigger(triggeringent, triggerenterents, triggerinsidetimes, enterfunc, var_6f7dcdd5c355e916, filterfunc, payload);

    if(var_333384ff46564ab3 && triggeringent vehicle::is_vehicle()) {
      var_e6705f650f2da26e = vehicle_occupancy::get_data(triggeringent vehicle::get_ref());

      if(var_e6705f650f2da26e) {
        occupants = vehicle_occupancy::get_all_occupants(triggeringent, 0);

        foreach(occupant in occupants) {
          onentertrigger(occupant, triggerenterents, triggerinsidetimes, enterfunc, var_6f7dcdd5c355e916, filterfunc, payload);
        }
      }
    }
  }
}

function onentertrigger(triggeringent, triggerenterents, triggerinsidetimes, enterfunc, var_6f7dcdd5c355e916, filterfunc, payload) {
  if(isDefined(filterfunc)) {
    if(isDefined(payload)) {
      if([[filterfunc]](triggeringent, self, payload)) {
        return;
      }
    } else if([[filterfunc]](triggeringent, self)) {
      return;
    }
  }

  var_b7c8a4ca6242065a = triggeringent getentitynumber();

  if(!isDefined(triggerenterents[var_b7c8a4ca6242065a])) {
    self notify(#"hash_dc7414dbd8411b32", triggeringent);

    if(isDefined(enterfunc)) {
      if(isDefined(payload)) {
        triggeringent thread[[enterfunc]](triggeringent, self, payload);
      } else {
        triggeringent thread[[enterfunc]](triggeringent, self);
      }
    }

    if(isDefined(var_6f7dcdd5c355e916)) {
      triggeringent notify(var_6f7dcdd5c355e916, self);
    }

    triggerenterents[var_b7c8a4ca6242065a] = triggeringent;
    triggerinsidetimes[var_b7c8a4ca6242065a] = gettime();

    if(!isDefined(self.var_a06757bbd3e0917e[var_b7c8a4ca6242065a])) {
      self.triggerenterents[var_b7c8a4ca6242065a] = triggeringent;
      self.var_a06757bbd3e0917e[var_b7c8a4ca6242065a] = 0;
    }

    self.var_a06757bbd3e0917e[var_b7c8a4ca6242065a]++;
  } else {
    triggerinsidetimes[var_b7c8a4ca6242065a] = gettime();
  }

  assert(triggerenterents.size == triggerinsidetimes.size);
}

function triggerexitthink(exitfunc, var_bf88e70ecb0e80ca, payload, triggerenterents, triggerinsidetimes) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_73537c07898a047a");

  while(true) {
    waittillframeend();

    if(triggerenterents.size == 0) {
      if(self.var_87a6308415df7e60) {
        self notify(#"forceExitFuncsComplete");
        break;
      }

      waitframe();
      continue;
    }

    assert(triggerenterents.size == triggerinsidetimes.size);
    var_db4ed034d94db8b0 = gettime();

    foreach(entid, ent in triggerenterents) {
      if(!isDefined(ent)) {
        triggerenterents[entid] = undefined;
        triggerinsidetimes[entid] = undefined;
        self.var_a06757bbd3e0917e[entid]--;

        if(self.var_a06757bbd3e0917e[entid] == 0) {
          self.triggerenterents[entid] = undefined;
          self.var_a06757bbd3e0917e[entid] = undefined;
        }

        continue;
      }

      assert(isDefined(triggerinsidetimes[entid]));

      if(triggerinsidetimes[entid] < var_db4ed034d94db8b0 || self.var_87a6308415df7e60) {
        self notify(#"trigger_exit", ent);

        if(isDefined(exitfunc)) {
          if(isDefined(payload)) {
            ent thread[[exitfunc]](ent, self, payload);
          } else {
            ent thread[[exitfunc]](ent, self);
          }
        }

        if(isDefined(var_bf88e70ecb0e80ca)) {
          ent notify(var_bf88e70ecb0e80ca, self);
        }

        triggerenterents[entid] = undefined;
        triggerinsidetimes[entid] = undefined;
        self.var_a06757bbd3e0917e[entid]--;

        if(self.var_a06757bbd3e0917e[entid] == 0) {
          self.triggerenterents[entid] = undefined;
          self.var_a06757bbd3e0917e[entid] = undefined;
        }
      }
    }

    if(self.var_87a6308415df7e60) {
      self notify(#"forceExitFuncsComplete");
      break;
    }

    waitframe();
  }
}

function function_29686027a52afd93(trigger, var_87a6308415df7e60) {
  level endon(#"game_ended");
  trigger endon(#"death");

  if(var_87a6308415df7e60) {
    trigger notify(#"hash_bf0ef46ecac5ff4a");
    trigger.var_87a6308415df7e60 = var_87a6308415df7e60;
    trigger utility::waittill_notify_or_timeout("forceExitFuncsComplete", 1);
    trigger.var_87a6308415df7e60 = undefined;
  }

  trigger notify(#"hash_73537c07898a047a");
  trigger.triggerenterents = undefined;
  trigger.var_a06757bbd3e0917e = undefined;
}

function function_74f5386f77f3ba14() {
  utility::flag_wait("StartGameTypeCallbackFinished");
  waitframe();
  triggerarray = getEntArray("gesture_trigger", #script_noteworthy);

  if(!isDefined(triggerarray)) {
    return;
  }

  foreach(gesture_trigger in triggerarray) {
    interaction::function_2558ae94964fd952(gesture_trigger, undefined, undefined, &function_e5dae724a3931388);
  }
}

function function_eb6d95871d0bfe3a(var_b242caa3b76bfde5) {
  if(!isDefined(var_b242caa3b76bfde5)) {
    return;
  }

  self giveandfireoffhand(makeweapon(var_b242caa3b76bfde5));
}

function function_e5dae724a3931388(player) {
  grenadename = "";

  if(isDefined(self.targetname)) {
    grenadename = self.targetname;
  }

  player function_eb6d95871d0bfe3a(grenadename);
}