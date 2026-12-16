/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2421dcafb2a93ef1.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_e34daa855be4fe3c;

function function_1026e8c0b4ce793b() {
  if(utility::flag("amalgam_audio")) {
    return;
  }

  utility::flag_set("amalgam_audio");
  zombie_vox::function_28083d2f068d5967("inhale", "inhale", "vox_ai_amalgam_inhale", 1, 1100);
  zombie_vox::function_28083d2f068d5967("exhale", "exhale", "vox_ai_amalgam_exhale", 1, 1100);
  zombie_vox::function_28083d2f068d5967("ambience", "ambience", "vox_ai_amalgam_ambience", 1, 2700);
  zombie_vox::function_28083d2f068d5967("attack", "attack", "vox_ai_amalgam_attack", 2, 1800);
  zombie_vox::function_28083d2f068d5967("bite", "bite", "vox_ai_amalgam_bite", 2, 1800);
  zombie_vox::function_28083d2f068d5967("grapple_tell", "grapple_tell", "vox_ai_amalgam_grapple_tell", 2, 1700);
  zombie_vox::function_28083d2f068d5967("roar", "roar", "vox_ai_amalgam_roar", 3, 3000);
  zombie_vox::function_28083d2f068d5967("pain", "pain", "vox_ai_amalgam_pain", 3, 2700);
  zombie_vox::function_28083d2f068d5967("death", "death", "vox_ai_amalgam_death", 3, 4000);
  level thread function_b148545d1d1e411();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function function_5476908442011883() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  if(!zombie val::get("allow_vo")) {
    return;
  }

  switch (event) {
    case #"hash_17f51e5d6e2d2cce":
    case #"hash_2d1406e602f0875d":
    case #"hash_4d6a319017fe1a3d":
    case #"hash_8c30dc2ed76e5d2f":
    case #"hash_c6e9d384b1d615f5":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(2.5), 1);
      break;
    default:
      break;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(isDefined(self)) {
    if(self isscriptable()) {
      utility::function_7c10ea82c1e305b8("sound_vo", "off");
    }

    if(!val::get("allow_vo")) {
      return;
    }

    var_41fd1f667b65256d = zombie_vox::function_60b4e7f5dcc09735();

    if(function_9ab89894f4bcc56c(var_41fd1f667b65256d)) {
      self stopsoundchannel(var_41fd1f667b65256d);
    }
  }

  level thread function_8dbbaafd4479600f("death", params.body, "death", "vox_ai_zombie_death", 4);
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
    if(!val::get("play_ambient_vo")) {
      wait 1;
      continue;
    }

    params = function_1b87ac2ceedba500();

    if(!var_4c32391f3ad61ce9) {
      if(utility::percent_chance(params.var_dc8cb35f39318c8e) || var_a50f94f03edff6b3 >= 15) {
        var_a50f94f03edff6b3 = 0;
        var_71ab6a9a43dcf7e6 = params.var_a2ca231ce4d6b000;
      } else {
        var_a50f94f03edff6b3++;
        var_71ab6a9a43dcf7e6 = params.var_b58be3780347f93f ? "exhale" : "exhale";
      }

      var_4c32391f3ad61ce9 = 1;
    } else {
      var_71ab6a9a43dcf7e6 = params.var_b58be3780347f93f ? "inhale" : "inhale";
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
  params.var_a2ca231ce4d6b000 = "ambience";
  params.var_b58be3780347f93f = 0;
  params.var_dc8cb35f39318c8e = 20;

  if(isDefined(self.enemy)) {
    if(asm_bb::bb_movetyperequested("run") || asm_bb::bb_movetyperequested("sprint") || asm_bb::bb_movetyperequested("super_sprint")) {
      params.var_b58be3780347f93f = 1;
      params.var_dc8cb35f39318c8e = 35;
    } else {
      params.var_dc8cb35f39318c8e = 45;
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