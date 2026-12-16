/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_315f1c0a3c1a8527.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_36f5de816f718fa9;

function function_d18a8e4e982c57a4() {
  if(utility::flag("diana_audio")) {
    return;
  }

  utility::flag_set("diana_audio");
  zombie_vox::function_28083d2f068d5967("ambient", "ambient", "vox_ai_diana_ambient", 1, 3500);
  zombie_vox::function_28083d2f068d5967("arrival", "arrival", "vox_ai_diana_arrival", 3);
  zombie_vox::function_28083d2f068d5967("depart", "depart", "vox_ai_diana_depart", 3);
  zombie_vox::function_28083d2f068d5967("pain", "pain", "vox_ai_diana_pain", 3);
  zombie_vox::function_28083d2f068d5967("projectile_attack", "projectile_attack", "vox_ai_diana_roar", 3);
  level thread function_b148545d1d1e411();
}

function function_17b4bd7924f06e1a() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(isDefined(self) && self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  level thread function_8dbbaafd4479600f("death", params.body, "death", "vox_ai_diana_death", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self notify(#"hash_b4b9e5da26c7a7ca");
  self endon(#"hash_b4b9e5da26c7a7ca");
  self endon(#"hash_4ad5af914cce06a3");
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_71ab6a9a43dcf7e6 = undefined;

  while(true) {
    params = function_1b87ac2ceedba500();
    var_71ab6a9a43dcf7e6 = params.var_a2ca231ce4d6b000;
    var_520303cc736f6f2d = params.var_d92936facdeb4848;

    if(utility::percent_chance(params.var_dc8cb35f39318c8e)) {
      var_71ab6a9a43dcf7e6 = "ambient";
    } else {
      var_71ab6a9a43dcf7e6 = undefined;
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

    wait var_520303cc736f6f2d;
  }
}

function private function_1b87ac2ceedba500() {
  params = spawnStruct();
  params.var_a2ca231ce4d6b000 = "ambient";
  params.var_dc8cb35f39318c8e = 80;
  params.var_d92936facdeb4848 = 5;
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