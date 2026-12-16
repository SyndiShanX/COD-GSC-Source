/***************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini_metabones.gsc
***************************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\asm\asm;
#using scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini;
#using scripts\common\metabone;
#using scripts\common\values;

#namespace zombie_viper_mini_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_viper_mini";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;

  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "destroyed");

    if(issubstr(metabone_name, "armor")) {
      metabone::set_metabone_state(metabone_name, "exposed");

      if(metabone_name == "chest_reactor_armor") {
        metabone::function_169ab69956ed127("chest_reactor", 1);
      }
    } else {
      metabone::set_metabone_state(metabone_name, "destroyed");

      if(metabone_name == "left_launcher") {
        self._blackboard.var_e6eb6b873938dee6 |= 2;
      } else if(metabone_name == "right_launcher") {
        self._blackboard.var_e6eb6b873938dee6 |= 1;
      }

      if((self._blackboard.var_e6eb6b873938dee6 & 2) != 0 && (self._blackboard.var_e6eb6b873938dee6 & 1) != 0) {
        zombie_viper_mini::function_d0504f954ce9beeb();
      }
    }

    if(!zombie_stun::is_stunned() && !self isintraverse() && isalive(self) && val::get("special_pain")) {
      asm::function_7256f5ba459c840b("special_pain_in");
    }

    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}