/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2470c3c7a1077c48.gsc
**********************************************/

#using script_38803c236c3c0eae;
#using script_686729055b66c6e4;
#using script_73bbbdd59beab037;
#using script_74798c4b5c30ee5a;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_d4c76675ac98dc00;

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
    self.var_d5ae8d9ff7d863e2 -= params.damage;

    if(self.var_d5ae8d9ff7d863e2 <= 0 && metabone::function_81906360882441d4("claw_shield_weakpoint") != "broken") {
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
  self dodamage(var_81a4fbc692f40f48, self.origin, params.eattacker, params.einflictor, "MOD_EXPLOSIVE", undefined, "left_arm_upper", undefined, 65536);
  callback::callback(#"hash_805e7303a0ba39b1", {
    #einflictor: params.einflictor, #eattacker: params.eattacker, #var_81a4fbc692f40f48: var_81a4fbc692f40f48
  });
}