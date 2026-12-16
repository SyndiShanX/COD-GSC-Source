/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17124ef387302ed9.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_33781ab60ef13663;
#using script_51a093502a988075;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_ba599e64c8b2ec1e;

function private function_ae4f5cd736d03eba() {
  namespace_18052412ffe544da::function_1b99bf5d23c4ac37();
  namespace_7e2991bc3f84c62a::function_b53ccf032ed6922f(1);
  function_d79921de481ce6f4();
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &on_is_moving_melee_changed);
  callback::get_template(self.animsetname) callback::add("on_turned", &on_is_moving_melee_changed);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &on_is_moving_melee_changed);
  level.scr_anim[self.animname]["portal_jump_up"] = "portal_jump_up";
}

function function_cffea90c0041bae7(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_ae4f5cd736d03eba);
  namespace_18052412ffe544da::function_90f46bc571a9860f();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  variant_asm::function_1e9b4a2fe400d128("melee");
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function on_is_moving_melee_changed(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function function_d79921de481ce6f4() {
  variant_asm::function_84cb8a08b7472273("melee", &function_a51510d63b8a632, &function_3301a5711e996c8);
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "sprint"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "brainrot"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, undefined));
}

function private function_774051f9d32fd993(is_moving_melee, var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.is_moving_melee = is_moving_melee;
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_a51510d63b8a632(struct) {
  alias = "";

  if(isDefined(struct.is_moving_melee)) {
    alias += self.is_moving_melee ? "move" : "static";

    if(istrue(self.is_moving_melee) != struct.is_moving_melee) {
      return;
    }
  }

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += "_" + struct.var_a0ba2bd8aec21d38;

    if(zombie_utils::function_bf1464d09f4e4b40()) {
      if(struct.var_a0ba2bd8aec21d38 == "brainrot") {
        return alias;
      } else {
        return;
      }
    }

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  return alias;
}

function private function_3301a5711e996c8(alias) {
  self function_695b8e1b655c2796("melee", alias);
}