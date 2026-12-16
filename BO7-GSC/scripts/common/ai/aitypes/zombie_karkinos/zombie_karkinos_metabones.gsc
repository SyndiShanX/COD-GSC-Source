/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_karkinos\zombie_karkinos_metabones.gsc
***********************************************************************************/

#using script_1442463ff6d46b11;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_6710c984c2db5429;
#using scripts\asm\asm;
#using scripts\common\ai\aitypes\zombie_karkinos\zombie_karkinos;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_karkinos_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_karkinos";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
  metabone::function_7b57cab1f2311c7b(var_fb56e56d94279338, &function_7af73e5c3e2c4b17);
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;

  if(metabone_name == "armored_head") {
    metabone::set_metabone_state(metabone_name, "destroyed");
    metabone::function_169ab69956ed127(metabone_name, 1);
  }

  var_f0eef09f67c94327 = "destroyed";

  if(metabone_name == "claw_shield") {
    function_3449b9a9972187ae(params);
  }

  if(!zombie_stun::is_stunned() && !self isintraverse()) {
    if(isalive(self) && val::get("special_pain")) {
      self notify(#"vox_pain");
      asm::function_7256f5ba459c840b("special_pain_in");

      if(self getaiblackboarddynamic("in_claw_hammer") == 1) {
        namespace_51233d160314b3e2::function_4f6c78051a5befc7();
      }
    }
  }

  if(isalive(self)) {
    thread namespace_6c38140be570bdf6::karkinos_enrage(self.var_e9d61b2bbbf7228d, 0);

    if(metabone_name != "claw_shield") {
      utility::function_32b24db3127bff40(metabone_name, var_f0eef09f67c94327);
    }
  }
}

function private function_7af73e5c3e2c4b17(params) {
  if(params.metabone_name == "claw_shield_weakpoint") {
    utility::function_32b24db3127bff40("claw_shield_wp_imp", "on");
    self.shield_health -= params.damage;

    if(self.shield_health <= 0 && metabone::function_81906360882441d4("claw_shield_weakpoint") != "broken") {
      metabone::destroy_metabone("claw_shield", params.eattacker, params.einflictor, "MOD_EXPLOSIVE");
    }
  }
}

function private function_3449b9a9972187ae(params) {
  zombie_karkinos::function_71f2ed7dd8e85bc8(0);
  metabone::set_metabone_state("claw_shield_weakpoint", "broken");
  metabone::function_169ab69956ed127("claw_shield_weakpoint", 0);
  self.var_37803508b6cd5e84 = 1;
  var_81a4fbc692f40f48 = self.maxhealth * self.var_2dc84a9c9c61f38a * 0.01;
  self dodamage(var_81a4fbc692f40f48, self.origin, params.eattacker, params.einflictor, "MOD_EXPLOSIVE", undefined, "left_arm_upper", undefined, 1073807360);
  callback::callback(#"hash_805e7303a0ba39b1", {
    #einflictor: params.einflictor, #eattacker: params.eattacker, #var_81a4fbc692f40f48: var_81a4fbc692f40f48
  });
}