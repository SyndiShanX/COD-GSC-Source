/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_640b69521097c6a5.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_22800c62e91a8956;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5d3960c405a24eb9;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_fc8170c245b5da82;

function private function_77638f66bcdde2b6() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["teleport"] = "teleport";
  namespace_b76e7e4c1d057ec1::function_c0467b6eefab8cac();
}

function function_dc3675a1bcb7673f(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_77638f66bcdde2b6);
  thread namespace_a50d654301397324::wander_listener();
  callback::add("on_ai_init", &on_ai_init);
  namespace_b76e7e4c1d057ec1::function_a887d53ac5484b73();
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function function_69ff524cca32dbff(var_e6691189e2b9db57, var_cdfa363b3f6cb01e) {
  if(!isalive(var_e6691189e2b9db57)) {
    return;
  }

  if(var_e6691189e2b9db57 getaiblackboarddynamic("in_real_death") || var_e6691189e2b9db57 getaiblackboarddynamic("in_fake_death")) {
    return;
  }

  if(var_e6691189e2b9db57 zombie_stun::is_stunned()) {
    return;
  }

  if(!var_e6691189e2b9db57 val::get("special_pain")) {
    return;
  }

  if(var_e6691189e2b9db57 utility::ent_flag("disable_special_pain")) {
    return;
  }

  if(isDefined(var_e6691189e2b9db57.var_80521f0adf3a76b9) && !utility::time_has_passed(var_e6691189e2b9db57.var_80521f0adf3a76b9, 10)) {
    return;
  }

  var_e6691189e2b9db57 asm::function_7256f5ba459c840b("full_pain");
  var_e6691189e2b9db57.var_80521f0adf3a76b9 = gettime();
  var_e6691189e2b9db57 namespace_140942239b05f315::function_995b6dfb3ab95f0c();
}

function function_ba47976c06174596(var_e6691189e2b9db57, is_left) {
  if(!isalive(var_e6691189e2b9db57)) {
    return;
  }

  if(var_e6691189e2b9db57 getaiblackboarddynamic("in_real_death") || var_e6691189e2b9db57 getaiblackboarddynamic("in_fake_death")) {
    return;
  }

  if(!var_e6691189e2b9db57 val::get("pain")) {
    return;
  }

  if(isDefined(var_e6691189e2b9db57.var_73073e5c8c13a868) && !utility::time_has_passed(var_e6691189e2b9db57.var_73073e5c8c13a868, 8)) {
    return;
  }

  var_e6691189e2b9db57 function_68f2f6fd8a4ffcae(0, is_left ? 1 : 2);
  var_e6691189e2b9db57.var_73073e5c8c13a868 = gettime();
  var_e6691189e2b9db57 thread function_f7ecf3395c3f601a();
}

function private function_f7ecf3395c3f601a() {
  self notify(#"hash_e46fdc6e183bc6ce");
  self endon(#"hash_e46fdc6e183bc6ce");
  self endon(#"death");
  wait 3;
  self function_68f2f6fd8a4ffcae(0, 0);
}

function function_f8aee546f5ed4cfb(source, target_state) {
  self.var_1255ebc938b150f7 = source;
  self.var_89d59e0ee13dba2b = target_state;
}

# /