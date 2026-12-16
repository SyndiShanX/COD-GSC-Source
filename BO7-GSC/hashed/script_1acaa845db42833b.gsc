/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1acaa845db42833b.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_5cc5924977a8d232;

function function_d83419c0d1ae541(asmname, statename, params) {
  animaliasparam = undefined;

  if(isstring(params)) {
    animaliasparam = params;
  }

  self endon(statename + "_finished");
  self orientmode("face current");
  self animmode("live_ragdoll");

  if(isDefined(animaliasparam)) {
    animid = asm::asm_getanim(asmname, statename, animaliasparam);
  } else {
    animid = asm::asm_getanim(asmname, statename);
  }

  self aisetanim(statename, animid);
  endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));

  if(endnote == "code_move") {
    endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));
  }
}

function function_3c18ca2cedef736c(asmname, statename, blendtime, params) {
  self endon(statename + "_finished");
  animid = asm::asm_getanim(asmname, statename);
  animname = asm::asm_getxanim(statename, animid);
  self aisetanim(statename, animid);
  asm::asm_playfacialanim(asmname, statename, animname);
  self setliveragdollrecoveryanim(animname);
  endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));

  if(endnote == "code_move") {
    endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));
  }
}

function function_7047abb22e6d0c08(asmname, statename, params) {
  utility::ent_flag_set("in_liveragdoll");
  self._blackboard.var_1739d55cfbcc7550 = 1;
}

function function_eab2e7d62c57e317(asmname, statename, params) {
  utility::ent_flag_clear("in_liveragdoll");
  self._blackboard.var_1739d55cfbcc7550 = 0;

  if(!isDefined(utility::function_5918594658d3ffba(self.origin, 36, 36))) {
    self kill();
    return;
  }

  self stopliveragdoll();
}