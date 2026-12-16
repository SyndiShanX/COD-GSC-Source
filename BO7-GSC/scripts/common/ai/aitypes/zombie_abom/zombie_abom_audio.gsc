/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_abom\zombie_abom_audio.gsc
***********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e9fbd333adcdcbb7;

function function_55915a3b2efceec8() {
  if(utility::flag("abom_audio")) {
    return;
  }

  utility::flag_set("abom_audio");
  zombie_vox::function_28083d2f068d5967("ambient_unaware", "ambient_unaware", "vox_ai_abom_ambient_unaware", 1);
  zombie_vox::function_28083d2f068d5967("ambient_aware", "ambient_aware", "vox_ai_abom_ambient_aware", 1);
  zombie_vox::function_28083d2f068d5967("roar_start", "roar_start", "vox_ai_abom_roar_start", 3);
  zombie_vox::function_28083d2f068d5967("roar_loop", "roar_loop", "vox_ai_abom_roar_loop", 3);
  zombie_vox::function_28083d2f068d5967("roar_end", "roar_end", "vox_ai_abom_roar_end", 3);
  zombie_vox::function_28083d2f068d5967("pain", "pain", "vox_ai_abom_pain", 3);
  zombie_vox::function_28083d2f068d5967("quick_roar", "quick_roar", "vox_ai_abom_quick_roar", 3);
  zombie_vox::function_28083d2f068d5967("breath_inhale", "breath_inhale", "vox_ai_abom_unaware_inhale", 1, 2225);
  zombie_vox::function_28083d2f068d5967("breath_exhale", "breath_exhale", "vox_ai_abom_unaware_exhale", 1, 2225);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_abom_mega", "breath_inhale", "breath_inhale", "vox_ai_abom_mega_unaware_inhale", 3);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_abom_mega", "breath_exhale", "breath_exhale", "vox_ai_abom_mega_unaware_exhale", 3);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_abom_mega", "roar_start", "roar_start", "vox_ai_abom_mega_roar_start", 3);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_abom_mega", "roar_loop", "roar_loop", "vox_ai_abom_mega_roar_loop", 3);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_abom_mega", "roar_end", "roar_end", "vox_ai_abom_mega_roar_end", 3);
  level thread function_b148545d1d1e411();
}

function function_c1d2491007ce653e() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  switch (event) {
    case #"hash_a6ff7cd9f24bf577":
      if(zombie isscriptable()) {
        zombie setscriptablepartstate("sound_vo", "roar_loop");
        zombie notify(#"hash_5ecce2eb6bdf4968");
        zombie function_db115bc2080982ff();
      }

      return;
    case #"hash_9c129a1f158d2d10":
      zombie function_10d5fe00818f9b80();
      break;
    default:
      break;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(isDefined(self) && self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  if(isDefined(self) && issubstr(self.subclass, "mega")) {
    level thread function_8dbbaafd4479600f("death", params.body, "death", "vox_ai_abom_mega_death", 4);
    return;
  }

  level thread function_8dbbaafd4479600f("death", params.body, "death", "vox_ai_abom_death", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self notify(#"hash_b4b9e5da26c7a7ca");
  self endon(#"hash_b4b9e5da26c7a7ca");
  self endon(#"hash_4ad5af914cce06a3");
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_44bb78e47c206b2b = 0;
  var_a50f94f03edff6b3 = 0;
  var_71ab6a9a43dcf7e6 = undefined;
  var_4c32391f3ad61ce9 = 1;

  while(true) {
    params = function_d58d7d8c08edf7e7();

    if(params.var_a2ca231ce4d6b000 == "ambient_aware") {
      wait 1;
      continue;
    }

    if(!var_4c32391f3ad61ce9) {
      if(utility::percent_chance(params.var_dc8cb35f39318c8e) || var_a50f94f03edff6b3 >= 5) {
        var_a50f94f03edff6b3 = 0;
        var_71ab6a9a43dcf7e6 = "breath_exhale";
      } else {
        var_a50f94f03edff6b3++;
        var_71ab6a9a43dcf7e6 = "breath_exhale";
      }

      var_4c32391f3ad61ce9 = 1;
    } else {
      var_71ab6a9a43dcf7e6 = "breath_inhale";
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
  params.var_dc8cb35f39318c8e = 80;

  if(isDefined(self.enemy)) {
    params.var_a2ca231ce4d6b000 = "ambient_aware";

    if(asm_bb::bb_movetyperequested("run") || asm_bb::bb_movetyperequested("sprint") || asm_bb::bb_movetyperequested("super_sprint")) {
      params.var_b62f076d0acbb721 = "fast";
      params.var_dc8cb35f39318c8e = 100;
    } else {
      params.var_b62f076d0acbb721 = "slow";
      params.var_dc8cb35f39318c8e = 80;
    }
  }

  return params;
}

function private function_d58d7d8c08edf7e7() {
  params = spawnStruct();
  params.var_a2ca231ce4d6b000 = "ambient_unaware";
  params.var_dc8cb35f39318c8e = 100;

  if(isDefined(self.enemy)) {
    params.var_a2ca231ce4d6b000 = "ambient_aware";

    if(asm_bb::bb_movetyperequested("run") || asm_bb::bb_movetyperequested("sprint") || asm_bb::bb_movetyperequested("super_sprint")) {
      params.var_b62f076d0acbb721 = "fast";
      params.var_dc8cb35f39318c8e = 100;
    } else {
      params.var_b62f076d0acbb721 = "slow";
      params.var_dc8cb35f39318c8e = 80;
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

function private function_db115bc2080982ff() {
  self notify(#"hash_4ad5af914cce06a3");
}

function private function_10d5fe00818f9b80() {
  thread play_zombie_ambient_repeating();
}