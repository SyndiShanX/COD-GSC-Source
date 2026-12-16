/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_200c1cd00f9ab885.gsc
**********************************************/

#using script_1260535c202c8074;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_15efdb5808058ab7;
#using script_193e3e231841082f;
#using script_3397bed1b741f042;
#using script_36d7680b337b15b;
#using script_51003dec974513a9;
#using scripts\common\utility;

#namespace namespace_153c278125d34c42;

function function_46a4e367482479b4(aitypescriptbundle) {
  zombie_deathworm::function_c656aff8b16e1569(aitypescriptbundle);
  zombie_deathworm::function_e6d75e5a4c6ce2a(aitypescriptbundle);
  zombie_deathworm::function_f75ab22ab2a61630(aitypescriptbundle);
}

function private function_5dcf3bb8aa3149be() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
}

function function_e87e7eda93105917(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_5dcf3bb8aa3149be);
  namespace_636cb8a8ba015294::function_a883f9060cf5847e();
  namespace_6698c489bf4d184b::function_99e731f751967d69();
  zombie_deathworm::function_62c27f585ed7ad2();
  zombie_deathworm::function_7f8c6a309d2a1324();
  zombie_deathworm::function_618572541de574a();
  zombie_deathworm::function_239d52aeeea5099f();
  utility::ent_flag_set("zombie_asm_init_finished");
}