/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_675ee9e46245ef85.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_7c26053423651152;

function function_de4b52c5108673f3() {
  if(utility::flag("triton_audio")) {
    return;
  }

  utility::flag_set("triton_audio");
  zombie_vox::function_28083d2f068d5967("vox_roar_large", "vox_roar_large", "vox_ai_triton_roar_large", 3, 5300);
  zombie_vox::function_28083d2f068d5967("vox_armor_break", "vox_armor_break", "vox_ai_triton_armor_break", 3, 3000);
  zombie_vox::function_28083d2f068d5967("vox_ground_slam", "vox_ground_slam", "vox_ai_triton_ground_slam", 3, 1600);
  zombie_vox::function_28083d2f068d5967("vox_lava_spit", "vox_lava_spit", "vox_ai_triton_lava_spit", 3, 1200);
  zombie_vox::function_28083d2f068d5967("vox_lava_spit_end", "vox_lava_spit_end", "vox_ai_triton_lava_spit_end", 3, 1000);
  zombie_vox::function_28083d2f068d5967("vox_leap", "vox_leap", "vox_ai_triton_leap", 3, 700);
  zombie_vox::function_28083d2f068d5967("vox_leap_slam", "vox_leap_slam", "vox_ai_triton_leap_slam", 3, 1200);
  zombie_vox::function_28083d2f068d5967("vox_stasis_break", "vox_stasis_break", "vox_ai_triton_stasis_break", 3, 1800);
  zombie_vox::function_28083d2f068d5967("vox_stomp_roar", "vox_stomp_roar", "vox_ai_triton_stomp_roar", 3, 1300);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function function_2f7fc8bfe99a004b() {
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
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
}