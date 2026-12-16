/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_hellhound\zombie_hellhound_audio.gsc
***********************************************************************/

#using script_595089f78ef8e11b;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e277f4152f404bbd;

function function_6f39238c8dd13230() {
  if(utility::flag("hellhound_audio")) {
    return;
  }

  utility::flag_set("hellhound_audio");
  zombie_vox::function_28083d2f068d5967("ambient_unaware", "ambient_unaware", "vox_ai_hellhound_ambient_unaware", 1);
  zombie_vox::function_28083d2f068d5967("ambient_aware", "ambient_aware", "vox_ai_hellhound_ambient_aware", 1);
  zombie_vox::function_28083d2f068d5967("breath_inhale_slow", "breath_inhale_slow", "vox_ai_hellhound_breath_inhale_slow", 1);
  zombie_vox::function_28083d2f068d5967("breath_inhale_fast", "breath_inhale_fast", "vox_ai_hellhound_breath_inhale_fast", 1);
  zombie_vox::function_28083d2f068d5967("breath_exhale_slow", "breath_exhale_slow", "vox_ai_hellhound_breath_exhale_slow", 1);
  zombie_vox::function_28083d2f068d5967("breath_exhale_fast", "breath_exhale_fast", "vox_ai_hellhound_breath_exhale_fast", 1);
  zombie_vox::function_28083d2f068d5967("warning_close", "warning_close", "vox_ai_hellhound_warning_close", 2);
  zombie_vox::function_28083d2f068d5967("zombie_pain_start", "pain", "vox_ai_hellhound_pain", 3);
  zombie_vox::function_28083d2f068d5967("bite_vox", "attack", "vox_ai_hellhound_attack", 3);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "ambient_unaware", "ambient_unaware", "vox_ai_methone_ambient_unaware", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "ambient_aware", "ambient_aware", "vox_ai_methone_ambient_aware", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "breath_inhale_slow", "breath_inhale_slow", "vox_ai_methone_breath_inhale_slow", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "breath_inhale_fast", "breath_inhale_fast", "vox_ai_methone_breath_inhale_fast", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "breath_exhale_slow", "breath_exhale_slow", "vox_ai_methone_breath_exhale_slow", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "breath_exhale_slow", "breath_exhale_slow", "vox_ai_methone_breath_exhale_slow", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "breath_exhale_fast", "breath_exhale_fast", "vox_ai_methone_breath_exhale_fast", 1);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "warning_close", "warning_close", "vox_ai_methone_warning_close", 2);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "zombie_pain_start", "pain", "vox_ai_methone_pain", 3);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_methone", "bite_vox", "attack", "vox_ai_methone_attack", 3);
  level callback::add(#"player_connect", &function_58eee4c1dae92c42, self.basearchetype);

  foreach(player in level.players) {
    player thread function_58eee4c1dae92c42(undefined, self.basearchetype);
  }

  level thread function_b148545d1d1e411();
}

function function_d98d7202fbf6fc96() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  switch (event) {
    case #"hash_c29acedba2860c6d":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(1.5), 1);
      break;
    default:
      break;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  level thread function_8dbbaafd4479600f("death", params.body, "death", "vox_ai_hellhound_death", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_44bb78e47c206b2b = 0;
  var_a50f94f03edff6b3 = 0;
  var_4c32391f3ad61ce9 = 1;

  while(true) {
    params = function_1b87ac2ceedba500();

    if(!var_4c32391f3ad61ce9) {
      if(utility::percent_chance(params.var_dc8cb35f39318c8e) || var_a50f94f03edff6b3 >= 5) {
        var_a50f94f03edff6b3 = 0;
        var_71ab6a9a43dcf7e6 = "breath_exhale_" + params.var_b62f076d0acbb721;
      } else {
        var_a50f94f03edff6b3++;
        var_71ab6a9a43dcf7e6 = "breath_exhale_" + params.var_b62f076d0acbb721;
      }

      var_4c32391f3ad61ce9 = 1;
    } else {
      var_71ab6a9a43dcf7e6 = "breath_inhale_" + params.var_b62f076d0acbb721;
      var_4c32391f3ad61ce9 = 0;
    }

    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        var_44bb78e47c206b2b = 1;
        zombie_vox::function_5ac4bed4a907abf5(var_71ab6a9a43dcf7e6);
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    waitframe();
  }
}

function private function_1b87ac2ceedba500() {
  params = spawnStruct();
  params.var_a2ca231ce4d6b000 = "ambient_unaware";
  params.var_b62f076d0acbb721 = "slow";
  params.var_dc8cb35f39318c8e = 1;

  if(isDefined(self.enemy)) {
    params.var_a2ca231ce4d6b000 = "ambient_aware";

    if(asm_bb::bb_movetyperequested("run") || asm_bb::bb_movetyperequested("sprint") || asm_bb::bb_movetyperequested("super_sprint")) {
      params.var_b62f076d0acbb721 = "fast";
      params.var_dc8cb35f39318c8e = 1;
    } else {
      params.var_b62f076d0acbb721 = "slow";
      params.var_dc8cb35f39318c8e = 1;
    }
  }

  return params;
}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}

function private function_58eee4c1dae92c42(params, archetype) {
  thread function_4cc5da5c07ca7685(archetype);
}

function private function_4cc5da5c07ca7685(archetype) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");

  while(true) {
    wait 0.5;
    ai_array = getaiarrayinradius(self.origin, 750);

    if(isDefined(ai_array)) {
      foreach(ai in ai_array) {
        if(!(isDefined(ai) && isDefined(ai.basearchetype)) || ai.basearchetype != archetype) {
          continue;
        }

        if(ai.var_af3f040e4e1fb6af) {
          continue;
        }

        if(ai.enemy != self || !isPlayer(ai.enemy)) {
          continue;
        }

        if(function_32704f3c49d82ce1(ai)) {
          ai zombie_vox::function_5ac4bed4a907abf5("warning_close");
          ai thread function_befda447b1e3f1dc();
          wait 0.25;
        }
      }
    }
  }
}

function private function_32704f3c49d82ce1(zombie) {
  dist = 750;
  distance = distance2dsquared(self.origin, zombie.origin);
  var_2cd76410b0a08569 = distance < dist * dist;
  var_4596e86f7117b848 = distance < 40000;
  assert(isPlayer(zombie.enemy));

  if(var_4596e86f7117b848) {
    return 0;
  }

  return var_2cd76410b0a08569;
}

function private function_befda447b1e3f1dc() {
  self endon(#"death");
  self.var_af3f040e4e1fb6af = 1;
  wait 5;
  self.var_af3f040e4e1fb6af = 0;
}