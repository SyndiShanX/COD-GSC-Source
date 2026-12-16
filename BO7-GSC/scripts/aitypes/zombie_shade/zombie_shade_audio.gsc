/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_shade\zombie_shade_audio.gsc
***************************************************************/

#using script_595089f78ef8e11b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4fdfa1d7fda5113b;

function function_45dd9f685e16e82a() {
  zombie_vox::function_28083d2f068d5967("ambient", "ambient", "vox_ai_shade_ambient", 1, 3000);
  zombie_vox::function_28083d2f068d5967("melee", "melee", "vox_ai_shade_melee", 2, 1500);
  zombie_vox::function_28083d2f068d5967("melee_vehicle", "melee_vehicle", "vo`give ammox_ai_shade_melee", 2, 1500);
  zombie_vox::function_28083d2f068d5967("jump_vehicle", "jump_vehicle", "vox_ai_shade_jump_onto_vehicle", 2);
  zombie_vox::function_28083d2f068d5967("on_vehicle_roar", "on_vehicle_roar", "vox_ai_shade_roar", 2, 1500);
  zombie_vox::function_28083d2f068d5967("pain", "pain", "vox_ai_shade_pain", 3, 1500);
  zombie_vox::function_28083d2f068d5967("stunned", "stunned", "vox_ai_shade_stunned", 3, 1500);
  zombie_vox::function_28083d2f068d5967("blackhole", "blackhole", "vox_ai_shade_blackhole", 3, 1500);
  zombie_vox::function_28083d2f068d5967("knockdown", "knockdown", "vox_ai_shade_knockdown", 3, 1750);
  zombie_vox::function_28083d2f068d5967("jump", "jump", "vox_ai_shade_jump", 2, 1750);
  zombie_vox::function_28083d2f068d5967("land", "land", "vox_ai_shade_land", 2, 1750);
  level thread function_b148545d1d1e411();
}

function function_1fb6e22ae7e86384() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  if(!zombie val::get("allow_vo")) {
    return;
  }

  if(zombie utility::function_9f2c41c1dcc8c94("gib_head", "gibbed_alive")) {
    return;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  if(utility::function_9f2c41c1dcc8c94("gib_head", "gibbed")) {
    return;
  }

  level thread zombie_vox::function_e7828eef0e4316d6(params.body, "death", "vox_ai_shade_death", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  while(true) {
    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1 && !self.var_a8e9ab5fba96d982) {
        zombie_vox::function_5ac4bed4a907abf5("ambient");
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    wait randomfloatrange(1, 2.5);
  }
}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}