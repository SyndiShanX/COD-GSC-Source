/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: zm\ai\zm_ai_catalyst.csc
***********************************************/

#using scripts\core_common\ai\systems\fx_character;
#using scripts\core_common\ai_shared;
#using scripts\core_common\animation_shared;
#using scripts\core_common\clientfield_shared;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;
#using scripts\zm_common\zm_transformation;

#namespace zm_ai_catalyst;

function private autoexec __init__system__() {
  system::register(#"zm_ai_catalyst", &preinit, undefined, undefined, undefined);
}

function private preinit() {
  if(!isarchetypeloaded(#"catalyst")) {
    return;
  }

  level._effect[#"fx8_aat_opposite_exp"] = "zm_weapons/fx8_aat_opposite_exp";
  level._effect[#"fx8_cata_cor_aura"] = "zm_ai/fx8_cata_cor_aura";
  level._effect[#"fx8_cata_cor_aura_locked"] = "zm_ai/fx8_cata_cor_aura_locked";
  level._effect[#"fx8_cata_water_purify"] = "zm_ai/fx8_cata_water_purify";
  level._effect[#"fx8_cata_elec_blast"] = "zm_ai/fx8_cata_elec_blast";
  level._effect[#"fx8_cata_elec_blast"] = "zm_ai/fx8_cata_elec_blast";
  level._effect[#"fx8_cata_plasma_blast"] = "zm_ai/fx8_cata_plasma_blast";
  level._effect[#"fx8_cata_plasma_blast_tell_head"] = "zm_ai/fx8_cata_plasma_blast_tell_head";
  level._effect[#"fx8_cata_plasma_blast_tell_torso"] = "zm_ai/fx8_cata_plasma_blast_tell_torso";
  function_b6fd8c68();
  ai::add_archetype_spawn_function(#"catalyst", &function_5608540a);
}

function function_b6fd8c68() {
  clientfield::register("actor", "catalyst_aura_clientfield", 1, 3, "int", &function_213aaacc, 0, 0);
  clientfield::register("actor", "catalyst_damage_explosion_clientfield", 1, 1, "counter", &function_b3c2dc1c, 0, 0);
  clientfield::register("actor", "corrosive_miasma_clientfield", 1, 1, "int", &function_8cc5be3b, 0, 0);
  clientfield::register("actor", "water_catalyst_purified", 1, 1, "int", &function_72d9d9e7, 0, 0);
  clientfield::register("actor", "electricity_catalyst_blast", 1, 1, "int", &function_dce55f49, 0, 0);
  clientfield::register("actor", "plasma_catalyst_blast", 1, 1, "int", &function_1578a764, 0, 0);
  clientfield::register("actor", "corrosive_death_clientfield", 1, 1, "int", &function_5c22755, 0, 0);
}

function private function_213aaacc(localclientnum, oldvalue, newvalue, bnewent, binitialsnap, fieldname, wasdemojump) {
  self util::waittill_dobj(fieldname);

  switch (wasdemojump) {
    case 1:
      spawn_sfx = "zmb_ai_catalyst_corrosive_spawn";
      break;
    case 4:
      spawn_sfx = "zmb_ai_catalyst_water_spawn";
      break;
    case 3:
      spawn_sfx = "zmb_ai_catalyst_electric_spawn";
      break;
    case 2:
      spawn_sfx = "zmb_ai_catalyst_plasma_spawn";
      break;
    default:
      fxclientutils::function_ae92446(fieldname, self, self.fxdef);
      return;
  }

  if(isDefined(self)) {
    fxclientutils::playfxbundle(fieldname, self, self.fxdef);
  }
}

function private function_b3c2dc1c(localclientnum, oldvalue, newvalue, bnewent, binitialsnap, fieldname, wasdemojump) {
  util::playFXOnTag(wasdemojump, level._effect[#"fx8_aat_opposite_exp"], self, "j_spine4");
  playSound(0, #"zmb_ai_catalyst_plasma_explode", self.origin);
}

function private function_8cc5be3b(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, wasdemojump) {
  if(wasdemojump) {
    self.var_565b4840 = util::playFXOnTag(fieldname, level._effect[#"fx8_cata_cor_aura"], self, "j_spine4");
    self.var_430cfa87 = util::playFXOnTag(fieldname, level._effect[#"fx8_cata_cor_aura_locked"], self, "tag_origin");

    if(!isDefined(self.var_8c3a51be)) {
      self.var_8c3a51be = self playLoopSound("zmb_ai_catalyst_corrosive_lp");
    }

    return;
  }

  if(isDefined(self.var_565b4840)) {
    stopfx(fieldname, self.var_565b4840);
    self.var_565b4840 = undefined;
  }

  if(isDefined(self.var_430cfa87)) {
    stopfx(fieldname, self.var_430cfa87);
    self.var_430cfa87 = undefined;
  }

  if(isDefined(self.var_8c3a51be)) {
    self stoploopsound(self.var_8c3a51be);
  }
}

function private function_72d9d9e7(localclientnum, oldvalue, newvalue, bnewent, binitialsnap, fieldname, wasdemojump) {
  if(wasdemojump === 1) {
    self.var_5fe1f99b = util::playFXOnTag(fieldname, level._effect[#"fx8_cata_water_purify"], self, "tag_eye");

    if(!isDefined(self.var_983b7af9)) {
      self playSound(fieldname, #"zmb_ai_catalyst_water_buff_start");
      self.var_983b7af9 = self playLoopSound(#"zmb_ai_catalyst_water_buff_lp");
    }

    return;
  }

  if(isDefined(self.var_5fe1f99b)) {
    stopfx(fieldname, self.var_5fe1f99b);
    self.var_5fe1f99b = undefined;
  }

  if(isDefined(self.var_983b7af9)) {
    self playSound(fieldname, #"zmb_ai_catalyst_water_buff_end");
    self stoploopsound(self.var_983b7af9);
    self.var_983b7af9 = undefined;
  }
}

function private function_dce55f49(localclientnum, oldvalue, newvalue, bnewent, binitialsnap, fieldname, wasdemojump) {
  if(wasdemojump === 1) {
    self playSound(fieldname, #"zmb_ai_catalyst_electric_burst");
    self thread function_8c78e227(fieldname);
    return;
  }

  if(isDefined(self.var_5e3f0a3c)) {
    stopfx(fieldname, self.var_5e3f0a3c);
    self.var_5e3f0a3c = undefined;
    self notify(#"scream_attack_done");
  }
}

function private function_8c78e227(localclientnum) {
  self notify(#"hash_28942d030dbe705");
  self endon(#"hash_28942d030dbe705");

  if(isDefined(self.var_c1e13a67)) {
    self.var_c1e13a67 delete();
  }

  str_tag = "tag_eye";
  v_origin = self gettagorigin(str_tag);
  self.var_c1e13a67 = util::spawn_model(localclientnum, "tag_origin", v_origin, self.angles);
  self.var_5e3f0a3c = util::playFXOnTag(localclientnum, level._effect[#"fx8_cata_elec_blast"], self.var_c1e13a67, "tag_origin");
  self waittill(#"death", #"scream_attack_done");
  self.var_c1e13a67 delete();
}

function private function_1578a764(localclientnum, oldvalue, newvalue, bnewent, binitialsnap, fieldname, wasdemojump) {
  util::playFXOnTag(wasdemojump, level._effect[#"fx8_cata_plasma_blast"], self, "j_spine4");
  playSound(0, #"zmb_ai_catalyst_plasma_explode", self.origin);
  function_2a9101fe(wasdemojump, #"hash_528115ad9eebc84f", self.origin);
}

function private function_5c22755(localclientnum, oldvalue, newvalue, bnewent, binitialsnap, fieldname, wasdemojump) {
  self util::waittill_dobj(fieldname);

  if(wasdemojump && isDefined(self) && self.subarchetype === #"catalyst_corrosive") {
    animname = self getprimarydeltaanim();

    if(!isDefined(animname) || animname != "ai_t8_zm_zod_catalyst_corrosive_death_01" && animname != "ai_t8_zm_zod_catalyst_corrosive_death_02") {
      animname = "ai_t8_zm_zod_catalyst_corrosive_death_01";
    }

    script_model = util::spawn_anim_model(fieldname, "c_t8_zmb_catalyst_decay_body_noreveal", self gettagorigin("j_mainroot"), self.angles);

    if(isDefined(script_model)) {
      script_model attach("c_t8_zmb_catalyst_decay_head_noreveal");
      script_model thread function_ce9e3dc7(animname);
    }
  }
}

function private function_ce9e3dc7(animname) {
  self endon(#"death");
  var_1d3061ce = animname + "_scale";
  animlength = int(getanimlength(var_1d3061ce) * 1000);

  if(animlength <= 0) {
    return;
  }

  starttime = gettime();
  endtime = starttime + animlength;
  self thread animation::play(var_1d3061ce);

  while(endtime > gettime()) {
    scale = 1 - (gettime() - starttime) / animlength;

    if(scale > 0) {
      self setscale(scale);
    }

    waitframe(1);
  }

  self delete();
}

function private function_5608540a(localclientnum) {
  self.var_fab3cf78 = #"hash_10bdf06ea5640d49";
}