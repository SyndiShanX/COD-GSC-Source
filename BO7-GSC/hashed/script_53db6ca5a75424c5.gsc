/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53db6ca5a75424c5.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_f5b270d614d5a0b0;

function private function_9f4f9cc3821ece50() {
  callback::get_template(self.animsetname) callback::add("on_vantage_point_changed", &on_vantage_point_changed);
  level.scr_anim[self.animname]["intro_finish"] = "intro_finish";
  level.scr_anim[self.animname]["assault_rounds_intro"] = "assault_rounds_intro";
  level.scr_anim[self.animname]["assault_rounds_outro"] = "assault_rounds_outro";
  level.scr_anim[self.animname]["ch_sat_zm_hornet_pap_smash_grab_diana"] = "ch_sat_zm_hornet_pap_smash_grab_diana";
}

function function_29efc5afcb6c6999(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_9f4f9cc3821ece50);
  self animmode("noclip");
  utility::ent_flag_set("zombie_asm_init_finished");
}

function function_729178a2d5099f2e() {
  featurearray = [];
  featurearray["vantage_point_move_direction"] = self.var_7bd8c0a747b9f670;
  alias = self function_805ca5e408d630c0(self.animsetname, "move", featurearray, 0);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("move", alias);
  }
}

function private on_vantage_point_changed(params) {
  function_729178a2d5099f2e();
  traversalattributes = {};
  traversalattributes.startpos = self.vantagepoints[params.var_315c3f93aa18970f].origin;
  traversalattributes.endpos = self.vantagepoints[params.var_dc86ce9c653750f0].origin;
  traversalattributes.angles = self.vantagepoints[params.var_dc86ce9c653750f0].angles;
  self.var_880d535ffe6db36f = {
    #angles: traversalattributes.angles, #origin: traversalattributes.endpos
  };

  if(traversalattributes.startpos && traversalattributes.endpos && traversalattributes.angles) {
    self settraversalattributes(traversalattributes.startpos, traversalattributes.endpos, traversalattributes.angles, traversalattributes.endpos);
  }
}