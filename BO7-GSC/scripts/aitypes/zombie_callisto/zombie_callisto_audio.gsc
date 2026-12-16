/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto_audio.gsc
*********************************************************************/

#using script_595089f78ef8e11b;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_d52820dfbbcb4289;

function function_82e9556dc07c7882() {
  if(utility::flag("callisto_audio")) {
    return;
  }

  utility::flag_set("callisto_audio");
  zombie_vox::function_28083d2f068d5967("ambient", "ambient", "vox_ai_cali_ambient", 1, 3000);
  zombie_vox::function_28083d2f068d5967("ambient_grunt", "ambient_grunt", "vox_ai_cali_ambient_grunt", 1, 1300);
  zombie_vox::function_28083d2f068d5967("charge_in_roar", "charge_in_roar", "vox_ai_cali_charge_in_roar", 3, 1600);
  zombie_vox::function_28083d2f068d5967("charge_end", "charge_end", "vox_ai_cali_charge_end", 3, 1000);
  zombie_vox::function_28083d2f068d5967("gut_throw_roar", "gut_throw_roar", "vox_ai_cali_gut_throw_roar", 3, 1600);
  zombie_vox::function_28083d2f068d5967("pain", "pain", "vox_ai_cali_pain", 3, 1200);
  zombie_vox::function_28083d2f068d5967("attack_bite", "attack_bite", "vox_ai_cali_attack_bite", 3, 2500);
  zombie_vox::function_28083d2f068d5967("attack_claw", "attack_claw", "vox_ai_cali_attack_claw", 3, 2500);
  zombie_vox::function_28083d2f068d5967("swarm_roar_start", "swarm_roar_start", "vox_ai_cali_swarm_roar_start", 3, 500);
  level thread function_b148545d1d1e411();
}

function function_e64eec7ba204378c() {
  thread play_zombie_ambient_repeating();
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(isDefined(self) && self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }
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

  while(true) {
    params = function_1b87ac2ceedba500();

    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        var_44bb78e47c206b2b = 1;
        zombie_vox::function_5ac4bed4a907abf5(params.var_a2ca231ce4d6b000);
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    waitframe();
  }
}

function private function_1b87ac2ceedba500() {
  params = spawnStruct();

  if(randomint(100) < 25) {
    params.var_a2ca231ce4d6b000 = "ambient";
  } else {
    params.var_a2ca231ce4d6b000 = "ambient_grunt";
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