/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65058944addea649.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_d598cc4fc9febb8e;

function function_c808d3dbda1b17ff() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_826d4d7d3ddd05a3);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_f66695cdf2c14061);
}

function function_2c607e68bd32fcc7() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  thread function_352c1e34e7c6f128();
  thread namespace_a50d654301397324::wander_listener();
}

function private function_826d4d7d3ddd05a3(params) {
  self.var_8276841ec402381f = function_565827781d82d7c1();

  record3dtext("<dev string:x24>" + self.var_8276841ec402381f, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x39>", self);
}

function private function_f66695cdf2c14061(params) {
  function_565827781d82d7c1();
}

function private function_565827781d82d7c1() {
  animset = self.animsetname;

  if(!(isDefined(level.var_f03703868f9e8a4d[self.animsetname]) && isDefined(level.var_f03703868f9e8a4d[self.animsetname]))) {
    animset = self findoverridearchetype("default");
  }

  featurearray = [];
  alias = self function_805ca5e408d630c0(animset, "move_loop", featurearray, 1);
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }

  return alias;
}

function private function_352c1e34e7c6f128() {
  self endon(#"death");

  while(true) {
    self waittill(#"sprint_to_target_vehicle_start");
    zombie_utils::function_a8ce00e0448cb6f0("sprint", "vehicle_chase", 29);
    self waittill(#"sprint_to_target_vehicle_end");
    zombie_utils::function_a8ce00e0448cb6f0(undefined, "vehicle_chase");
  }
}