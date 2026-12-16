/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7bb183e55962d75e.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\utility;

#namespace namespace_2607576961b0ac9d;

function function_34db69b2632f401a(asmname, statename, tostatename, params) {
  if(namespace_b76ff2659823e89d::is_crawling()) {
    return false;
  }

  return true;
}

function choosestandingdeathanim(asmname, statename, params, bmoving) {
  if(!isDefined(self.damageyaw)) {
    self.damageyaw = 0;
  }

  alias = "left";

  if(self.damageyaw > 135 || self.damageyaw <= -135) {
    alias = "forward";
  } else if(self.damageyaw > 45 && self.damageyaw <= 135) {
    alias = "right";
  } else if(self.damageyaw > -45 && self.damageyaw <= 45) {
    alias = "backward";
  }

  var_955ea99c103e47bc = function_47a6783f727dd81e();

  if(var_955ea99c103e47bc != "light") {
    alias += "_" + var_955ea99c103e47bc;
  }

  deathanim = asm::asm_lookupanimfromalias(statename, alias);
  return deathanim;
}

function playdeathanim(asmname, statename, params) {
  self animmode("gravity");
  self animmode("angle deltas");
  utility::playanim(asmname, statename);
}

function choosemovingdeathanim(asmname, statename, params) {
  return choosestandingdeathanim(asmname, statename, params, 1);
}

function function_47a6783f727dd81e() {
  var_a23d03a1ea6788b2 = "light";

  if(isexplosivedamagemod(self.damagemod)) {
    var_a23d03a1ea6788b2 = "explosive";
  } else {
    ratio = self.damagetaken / self.maxhealth;

    if(ratio > 0.7) {
      var_a23d03a1ea6788b2 = "heavy";
    }
  }

  return var_a23d03a1ea6788b2;
}