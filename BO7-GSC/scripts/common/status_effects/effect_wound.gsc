/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_wound.gsc
**********************************************************/

#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\playerhealth;

#namespace namespace_7cd53dfa8f0a2c1b;

function wound(durations, maxduration, var_cde40bd7709ac952, graceperiod, damage, var_cf730378ec6521c2, attacker, inflictor, var_75285b1df018599f) {
  if(status_effects::function_98e705c3c729bbbc("wound") || utility::ent_flag("wounded_effect_grace_period")) {
    return;
  }

  var_f4592b8b68bd1a17 = status_effects::function_93edde8d0fe48bb6("wound", durations, undefined, &function_6f7ba4065a4a26ce, &function_ba972078782c1d1b);
  var_f4592b8b68bd1a17.damage = damage;
  var_f4592b8b68bd1a17.var_cf730378ec6521c2 = var_cf730378ec6521c2;
  var_f4592b8b68bd1a17.attacker = attacker;
  var_f4592b8b68bd1a17.inflictor = inflictor;
  var_f4592b8b68bd1a17.var_cdcbf96fc2d0074b = gettime();
  var_f4592b8b68bd1a17.var_8114f7a539248a1 = maxduration;
  var_f4592b8b68bd1a17.var_bdc4b2eb823f5f77 = var_cde40bd7709ac952;
  var_f4592b8b68bd1a17.var_2ca1cd018ecc2b85 = durations;
  var_f4592b8b68bd1a17.screenfx = var_75285b1df018599f;
  var_f4592b8b68bd1a17.var_5d68017a61bd7d32 = graceperiod;
  return status_effects::function_3747671c47b03216(var_f4592b8b68bd1a17);
}

function private function_6f7ba4065a4a26ce(var_b0b7445b437b0f0d) {
  if(var_b0b7445b437b0f0d.damage > 0) {
    thread function_90317ed97b8bd367(var_b0b7445b437b0f0d);
    callback::add("on_healingaura_healed", &on_healingaura_healed);
    thread function_4d460dda1eee9c4c(var_b0b7445b437b0f0d);
    thread function_1b9feb4d83c3fea7(var_b0b7445b437b0f0d);
  }

  if(isalive(self) && isDefined(var_b0b7445b437b0f0d)) {
    utility::ent_flag_set("wounded_effect");
    val::set("wound", "health_regen", 0);
    callback::callback("wounded_effect_start", var_b0b7445b437b0f0d);

    if(isPlayer(self)) {
      if(isDefined(var_b0b7445b437b0f0d.screenfx)) {
        utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
          #postfxbundlename: var_b0b7445b437b0f0d.screenfx
        }, 1, 1);
      }

      thread function_e85b2f7a3ca55b4d(var_b0b7445b437b0f0d.var_2ca1cd018ecc2b85);
    }
  }
}

function private on_healingaura_healed(params) {
  self notify(#"healing_aura_healed");
}

function private function_4d460dda1eee9c4c(var_b0b7445b437b0f0d) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_d3073c1d39f5eb56");
  wait 0.1;

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon);

    if(meansofdeath != "MOD_BLEEDOUT" || (idflags | 4294967296) == 0) {
      if(isDefined(var_b0b7445b437b0f0d.end_time) && isDefined(var_b0b7445b437b0f0d.durations) && isDefined(var_b0b7445b437b0f0d.var_8114f7a539248a1) && isDefined(var_b0b7445b437b0f0d.var_bdc4b2eb823f5f77) && isDefined(var_b0b7445b437b0f0d.var_2ca1cd018ecc2b85) && damage > 0) {
        if(var_b0b7445b437b0f0d.var_2ca1cd018ecc2b85 < var_b0b7445b437b0f0d.var_8114f7a539248a1) {
          increase = var_b0b7445b437b0f0d.var_bdc4b2eb823f5f77;

          if(var_b0b7445b437b0f0d.var_2ca1cd018ecc2b85 + increase > var_b0b7445b437b0f0d.var_8114f7a539248a1) {
            increase = var_b0b7445b437b0f0d.var_8114f7a539248a1 - var_b0b7445b437b0f0d.var_2ca1cd018ecc2b85;
          }

          var_b0b7445b437b0f0d.var_2ca1cd018ecc2b85 += increase;
          var_b0b7445b437b0f0d.end_time += utility::function_4b74c15943231980(increase);
          thread function_e85b2f7a3ca55b4d(utility::function_6f5d2e1f1ff70482(var_b0b7445b437b0f0d.end_time - gettime()));
        }
      }
    }
  }
}

function private function_e85b2f7a3ca55b4d(duration) {
  self notify(#"hash_b8081499514ad6bf");
  self endon(#"hash_b8081499514ad6bf");

  if(isPlayer(self)) {
    if(self getscriptablehaspart("wound_fx")) {
      self setscriptablepartstate("wound_fx", "off", 0);
      waitframe();

      if(isDefined(self)) {
        if(duration <= 2.5) {
          self setscriptablepartstate("wound_fx", "level_0", 0);
          return;
        }

        if(duration <= 3.5) {
          self setscriptablepartstate("wound_fx", "level_1", 0);
          return;
        }

        self setscriptablepartstate("wound_fx", "level_2", 0);
      }
    }
  }
}

function private function_1b9feb4d83c3fea7(var_b0b7445b437b0f0d) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_d3073c1d39f5eb56");
  value = utility::waittill_any_return("adrenaline_used", "healing_aura_healed");

  if(value == "adrenaline_used") {
    val::reset("wound", "health_regen");
    playerhealth::forcehealthregen(self);
  }

  if(isDefined(var_b0b7445b437b0f0d.end_time)) {
    var_b0b7445b437b0f0d.end_time = gettime();
  }
}

function private function_ba972078782c1d1b(var_b0b7445b437b0f0d) {
  utility::ent_flag_clear("wounded_effect");
  callback::callback("wounded_effect_end", var_b0b7445b437b0f0d);
  callback::remove("on_healingaura_healed", &on_healingaura_healed);
  val::reset("wound", "health_regen");

  if(isPlayer(self)) {
    playerhealth::forcehealthregen(self);

    if(isDefined(var_b0b7445b437b0f0d.screenfx)) {
      utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
        #postfxbundlename: var_b0b7445b437b0f0d.screenfx
      });
    }

    if(self getscriptablehaspart("wound_fx")) {
      self setscriptablepartstate("wound_fx", "off", 0);
    }
  }

  self notify(#"hash_d3073c1d39f5eb56");

  if(var_b0b7445b437b0f0d.var_5d68017a61bd7d32 > 0 && isalive(self)) {
    thread function_a8c9214fee6d48ce(var_b0b7445b437b0f0d.var_5d68017a61bd7d32);
  }

  if(!isalive(self) && utility::ent_flag("wounded_effect_grace_period")) {
    utility::ent_flag_clear("wounded_effect_grace_period");
  }
}

function private function_a8c9214fee6d48ce(var_5d68017a61bd7d32) {
  self notify(#"hash_afc0fe4c06d05295");
  self endon(#"hash_afc0fe4c06d05295");
  self endon(#"death_or_disconnect");
  utility::ent_flag_set("wounded_effect_grace_period");
  utility::ent_flag_clear_delayed("wounded_effect_grace_period", var_5d68017a61bd7d32);
}

function private function_90317ed97b8bd367(var_f4592b8b68bd1a17) {
  self notify(#"hash_52855ef7e0c95bb7");
  self endon(#"hash_52855ef7e0c95bb7");
  self endon(#"death_or_disconnect");
  self endon(#"hash_d3073c1d39f5eb56");

  if(var_f4592b8b68bd1a17.damage <= 0) {
    return;
  }

  waitframe();

  while(true) {
    wait var_f4592b8b68bd1a17.var_cf730378ec6521c2;
    var_f4592b8b68bd1a17.var_cdcbf96fc2d0074b += utility::function_4b74c15943231980(var_f4592b8b68bd1a17.var_cf730378ec6521c2);

    if(isent(var_f4592b8b68bd1a17.attacker)) {
      var_1b3eb30b79d38a4d = var_f4592b8b68bd1a17.attacker;
    }

    if(isDefined(var_f4592b8b68bd1a17.inflictor)) {
      inflictor = var_f4592b8b68bd1a17.inflictor;
    }

    idflags = 4294967296;
    self dodamage(var_f4592b8b68bd1a17.damage, self.origin, var_1b3eb30b79d38a4d, inflictor, "MOD_BLEEDOUT", "<explicitweaponnone>", "none", undefined, idflags);
  }
}