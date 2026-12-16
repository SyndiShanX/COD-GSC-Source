/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_437ee0f94301721b.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9cd089cdedbfd3bd;

function function_554d03240b1eff2a(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private function_cfbb84b3d7bc65b8() {}

function private on_ai_init(params) {}

function function_cda57855e80cbb23(statename) {
  animid = asm::asm_getanim(self.asmname, statename);
  animation = asm::asm_getxanim(statename, animid);
  return getanimlength(animation);
}

function function_deeec13fa9a25427() {
  self asmsetstate(self.asmname, "pain_intro");
}

function function_7292c874e8f51c30() {
  asm::asm_fireevent(self.asmname, "exit_pain");
}

function death() {
  self asmsetstate(self.asmname, "death_generic");
}

function function_28d3f05a6fe4ac36(phase) {
  featurearray = [];
  featurearray["fight_phase"] = phase;
  states = ["pain_intro", "pain_loop", "pain_outro"];

  foreach(state in states) {
    alias = self function_805ca5e408d630c0(self.asmname, state, featurearray, 0);

    if(isDefined(alias)) {
      self function_695b8e1b655c2796(state, alias);
    }
  }
}

function function_2f75d2599080596a(asmname, params) {
  self function_786bb6aa1b76c7ee("in_pain", 1);
}

function function_71bddc779b65611f(asmname, params) {
  self function_f2df0257c63f229("in_pain");
}