/***********************************************
 * Decompiled by ATE47 and Edited by SyndiShanX
 * Script: zm\zm_towers_shield.csc
***********************************************/

#include scripts\core_common\clientfield_shared;
#include scripts\core_common\flag_shared;
#include scripts\core_common\struct;
#include scripts\core_common\system_shared;
#include scripts\core_common\util_shared;
#include scripts\zm_common\zm_utility;

#namespace namespace_52d8d460;

autoexec __init__system__() {
  system::register(#"hash_7ca2cbd84515aff1", &__init__, undefined, undefined);
}

__init__() {
  clientfield::register("allplayers", "" + #"firestorm_shot_fx", 1, 1, "counter", &firestorm_shot_fx, 0, 0);
  clientfield::register("allplayers", "" + #"hash_18fc1da5f1785e6b", 1, 1, "counter", &function_311767a6, 0, 0);
  clientfield::register("allplayers", "" + #"charge_gem", 1, 2, "int", &function_8a2b203b, 0, 1);
  clientfield::register("allplayers", "" + #"hash_275debebcd185ea1", 1, 1, "int", &function_467afa20, 0, 1);
  clientfield::register("toplayer", "" + #"hash_dc971935944f005", 1, 1, "counter", &function_b975154f, 0, 0);
  clientfield::register("toplayer", "" + #"hash_6b725eefec5d09d1", 1, 1, "counter", &function_e8244a0c, 0, 0);
  clientfield::register("toplayer", "" + #"hash_73e9280f74528e8f", 1, 1, "counter", &function_3864f492, 0, 0);
  clientfield::register("toplayer", "" + #"hash_21ff5b4eccea85ff", 1, 1, "counter", &function_200650fb, 0, 0);
  clientfield::register("toplayer", "" + #"hash_64a830301c1adbf3", 1, 1, "counter", &function_781821bc, 0, 0);
  clientfield::register("toplayer", "" + #"hash_4f32455c6a0286cd", 1, 1, "counter", &function_f6ec8d80, 0, 0);
  clientfield::register("toplayer", "" + #"hash_32ef1785f4e55e5c", 1, 1, "counter", &function_bee087e9, 0, 0);
  clientfield::register("toplayer", "" + #"hash_2cd1bb15f71aedb8", 1, 1, "counter", &function_7faf18dd, 0, 0);
  clientfield::register("toplayer", "" + #"hash_1769e95fdb10dfae", 1, 1, "counter", &function_f2c5818e, 0, 0);
  level._effect[#"charged_eyes"] = #"hash_2d151fbde925d3e";
  level._effect[#"upgraded_charged_eyes"] = #"hash_7a37d99aaa7057cf";
  level._effect[#"firestorm_1p"] = #"hash_5a45cca38c2dd6c8";
  level._effect[#"firestorm_3p"] = #"hash_5a4cd8a38c3409da";
  level._effect[#"upgraded_firestorm_1p"] = #"hash_2c36c10b1ca1f825";
  level._effect[#"upgraded_firestorm_3p"] = #"hash_9dd3174f1e4d47b";
  level._effect[#"hash_75cfc1cd4cd9154"] = #"hash_2eeb08ff15dbd6b1";
  level._effect[#"hash_75cff1cd4cd966d"] = #"hash_5a07c709253f930e";
  level._effect[#"hash_75cfe1cd4cd94ba"] = #"hash_75bbd0f87c4680f";
  level._effect[#"hash_38570770cd6d813"] = #"hash_16d3d7ce6102593e";
  level._effect[#"hash_38571770cd6d9c6"] = #"hash_6d7100bc284c41bf";
  level._effect[#"hash_38572770cd6db79"] = #"hash_81acefeeab6c48";
  level._effect[#"hash_b6b43fcf47f973a"] = #"hash_459f76532c44d9de";
  level._effect[#"hash_b6437fcf4796428"] = #"hash_45986a532c3ea6cc";
  level._effect[#"hash_68b849e276bbf061"] = #"hash_7d92c5012968852f";
  level._effect[#"hash_68bf35e276c1ed13"] = #"hash_1cf28497519df049";
  level._effect[#"hash_1f529a78925e826b"] = #"hash_459f76532c44d9de";
  level._effect[#"hash_3e1099f1a91d23a9"] = #"hash_45986a532c3ea6cc";
  level._effect[#"hash_7df4212d44450442"] = #"hash_7d92c5012968852f";
  level._effect[#"hash_76550305a8accb7c"] = #"hash_1cf28497519df049";
}

firestorm_shot_fx(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(self.weapon == getweapon(#"zhield_zword_turret_upgraded")) {
    var_27aa6343 = level._effect[#"upgraded_firestorm_1p"];
    var_a1f103c8 = level._effect[#"upgraded_firestorm_3p"];
  } else {
    var_27aa6343 = level._effect[#"firestorm_1p"];
    var_a1f103c8 = level._effect[#"firestorm_3p"];
  }

  if(zm_utility::function_f8796df3(localclientnum)) {
    if(viewmodelhastag(localclientnum, "tag_barrels_fx")) {
      self.fx_firestorm = playviewmodelfx(localclientnum, var_27aa6343, "tag_barrels_fx");
    }

    return;
  }

  self.fx_firestorm = util::playFXOnTag(localclientnum, var_a1f103c8, self, "tag_barrels_fx");
}

function_311767a6(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(isDefined(self.fx_firestorm)) {
    killfx(localclientnum, self.fx_firestorm);
  }
}

function_467afa20(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  var_515e20e6 = 0;

  if(self.weapon == getweapon(#"zhield_zword_turret_upgraded")) {
    var_515e20e6 = 1;
  }

  if(newval) {
    if(zm_utility::function_f8796df3(localclientnum)) {
      var_a3229167 = level._effect[#"hash_1f529a78925e826b"];

      if(var_515e20e6) {
        var_a3229167 = level._effect[#"hash_7df4212d44450442"];
      }

      if(viewmodelhastag(localclientnum, "tag_blade_fx")) {
        self.fx_docked = playviewmodelfx(localclientnum, var_a3229167, "tag_blade_fx");
      }
    } else {
      var_2f34467b = level._effect[#"hash_3e1099f1a91d23a9"];

      if(var_515e20e6) {
        var_2f34467b = level._effect[#"hash_76550305a8accb7c"];
      }

      self.fx_docked = util::playFXOnTag(localclientnum, var_2f34467b, self, "tag_blade_fx");
    }

    return;
  }

  if(isDefined(self.fx_docked)) {
    killfx(localclientnum, self.fx_docked);
  }
}

function_8a2b203b(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(function_65b9eb0f(localclientnum)) {
    return;
  }

  if(!isDefined(self.fx_katar)) {
    self.fx_katar = [];
  } else if(!isarray(self.fx_katar)) {
    self.fx_katar = array(self.fx_katar);
  }

  foreach(fx in self.fx_katar) {
    killfx(localclientnum, fx);
  }

  if(isDefined(self.var_dc255e3b)) {
    self stoploopsound(self.var_dc255e3b);
    self.var_dc255e3b = undefined;
  }

  var_515e20e6 = 0;

  if(self.weapon == getweapon(#"zhield_zword_dw_upgraded")) {
    var_515e20e6 = 1;
  }

  switch (newval) {
    case 0:
      foreach(fx in self.fx_katar) {
        killfx(localclientnum, fx);
      }

      if(isDefined(self.var_d16b03db)) {
        killfx(localclientnum, self.var_d16b03db);
      }

      break;
    case 1:
      if(var_515e20e6) {
        var_2b01a8ab = level._effect[#"hash_38570770cd6d813"];
      } else {
        var_2b01a8ab = level._effect[#"hash_75cfc1cd4cd9154"];
      }

      str_sound = #"wpn_zhield_melee_upgrade_gem_1";
      break;
    case 2:
      if(var_515e20e6) {
        var_2b01a8ab = level._effect[#"hash_38571770cd6d9c6"];
      } else {
        var_2b01a8ab = level._effect[#"hash_75cff1cd4cd966d"];
      }

      str_sound = #"wpn_zhield_melee_upgrade_gem_2";
      break;
    case 3:
      if(var_515e20e6) {
        var_2b01a8ab = level._effect[#"hash_38572770cd6db79"];
        var_43a627a8 = level._effect[#"hash_68b849e276bbf061"];
        var_c10d7c76 = level._effect[#"hash_68bf35e276c1ed13"];
      } else {
        var_2b01a8ab = level._effect[#"hash_75cfe1cd4cd94ba"];
        var_43a627a8 = level._effect[#"hash_b6b43fcf47f973a"];
        var_c10d7c76 = level._effect[#"hash_b6437fcf4796428"];
      }

      if(oldval != 0) {
        str_sound = #"wpn_zhield_melee_upgrade_gem_3";
      }

      if(!isDefined(self.var_dc255e3b)) {
        if(oldval != 0) {
          self playSound(localclientnum, #"wpn_zhield_melee_ignite");
        }

        self.var_dc255e3b = self playLoopSound(#"wpn_zhield_melee_burn_lp");
      }

      break;
  }

  if(zm_utility::function_f8796df3(localclientnum)) {
    if(isDefined(var_43a627a8) && viewmodelhastag(localclientnum, "tag_blade_fx")) {
      self.fx_katar[#"flame_1p"] = playviewmodelfx(localclientnum, var_43a627a8, "tag_blade_fx");
    }

    if(isDefined(str_sound)) {
      self playSound(localclientnum, str_sound);
    }

    if(isDefined(var_2b01a8ab) && viewmodelhastag(localclientnum, "tag_gem_right3_fx") && viewmodelhastag(localclientnum, "tag_gem_left3_fx")) {
      self.fx_katar[#"r"] = playviewmodelfx(localclientnum, var_2b01a8ab, "tag_gem_right3_fx");
      self.fx_katar[#"l"] = playviewmodelfx(localclientnum, var_2b01a8ab, "tag_gem_left3_fx");
    }

    return;
  }

  if(isDefined(var_c10d7c76)) {
    self.fx_katar[#"flame_3p"] = util::playFXOnTag(localclientnum, var_c10d7c76, self, "tag_blade_fx");

    if(var_515e20e6) {
      self.var_d16b03db = util::playFXOnTag(localclientnum, level._effect[#"upgraded_charged_eyes"], self, "tag_barrels_fx");
      return;
    }

    self.var_d16b03db = util::playFXOnTag(localclientnum, level._effect[#"charged_eyes"], self, "tag_barrels_fx");
  }
}

function_b975154f(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  self function_34260ecf();

  if(newval) {
    s_start = struct::get(#"s_shield_quest_upgraded_shield_lower");
    self thread function_103be84b(localclientnum, #"lower", s_start);
  }
}

function_e8244a0c(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(newval) {
    self flag::set(#"hash_4752663d0689d2c2");
  }
}

function_3864f492(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(newval) {
    self flag::set(#"hash_4d84827b8da5223d");
  }
}

function_200650fb(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  self function_34260ecf();

  if(newval) {
    s_start = struct::get(#"s_shield_quest_upgraded_shield_katar");
    self thread function_103be84b(localclientnum, #"katar", s_start);
  }
}

function_781821bc(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(newval) {
    self flag::set(#"hash_3c5ef4492a237f89");
  }
}

function_f6ec8d80(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(newval) {
    self flag::set(#"hash_748199dab24b7972");
  }
}

function_bee087e9(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  self function_34260ecf();

  if(newval) {
    s_start = struct::get(#"s_shield_quest_upgraded_shield_upper");
    self thread function_103be84b(localclientnum, #"upper", s_start);
  }
}

function_7faf18dd(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(newval) {
    self flag::set(#"hash_5be88bdaaf36eedf");
  }
}

function_f2c5818e(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(newval) {
    self flag::set(#"hash_586e5d98fff291f8");
  }
}

function_34260ecf() {
  self endon(#"disconnect");

  if(!self flag::exists(#"hash_6f18405679f0d57")) {
    self flag::init(#"hash_6f18405679f0d57");
  }

  if(self flag::get(#"hash_6f18405679f0d57")) {
    return;
  }

  self flag::init(#"hash_4752663d0689d2c2");
  self flag::init(#"hash_3c5ef4492a237f89");
  self flag::init(#"hash_5be88bdaaf36eedf");
  self flag::init(#"hash_4d84827b8da5223d");
  self flag::init(#"hash_748199dab24b7972");
  self flag::init(#"hash_586e5d98fff291f8");
  self flag::set(#"hash_6f18405679f0d57");
}

function_103be84b(localclientnum, str_piece, s_start) {
  self endon(#"disconnect");

  switch (str_piece) {
    case #"lower":
      str_model = #"p8_zm_gla_shield_part_nose_upgrade";
      var_6b518b80 = #"hash_4752663d0689d2c2";
      var_458142a9 = #"hash_4d84827b8da5223d";
      n_drop_time = 1;
      break;
    case #"katar":
      str_model = #"p8_zm_gla_shield_part_katar_upgrade";
      var_6b518b80 = #"hash_3c5ef4492a237f89";
      var_458142a9 = #"hash_748199dab24b7972";
      n_drop_time = 0;
      break;
    case #"upper":
      str_model = #"p8_zm_gla_shield_part_eyes_upgrade";
      var_6b518b80 = #"hash_5be88bdaaf36eedf";
      var_458142a9 = #"hash_586e5d98fff291f8";
      n_drop_time = 0.5;
      break;
  }

  forcestreamxmodel(str_model);
  mdl_piece = util::spawn_model(localclientnum, str_model, s_start.origin, s_start.angles);
  mdl_piece playLoopSound(#"hash_1520069daa9734fd", 1);
  self flag::wait_till(var_6b518b80);

  if(str_piece != #"katar") {
    s_end = struct::get(s_start.target);
    mdl_piece moveTo(s_end.origin, n_drop_time);
    mdl_piece rotateTo(s_end.angles, n_drop_time);
  }

  if(isDefined(self)) {
    self flag::wait_till(var_458142a9);
    mdl_piece stoploopsound(1);
  }

  if(isDefined(self)) {
    self playSound(localclientnum, #"zmb_crafting_pickup_generic");
  }

  mdl_piece delete();
  stopforcestreamingxmodel(str_model);
}