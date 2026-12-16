/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f22b5c78b8ccf70.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_72d4bf1d7875c3a8;

function function_21563b860ead0e69(taskid) {
  function_828bcd5d0f47f465();
  self.var_d99adfef8a477dc3 = self.origin;
  self.var_2ccd5045ad629692 = [{
    #angles: self.angles, #origin: self.origin
  }];
  callback::add(#"on_ai_killed", &function_ac988a7d6993dbf6);
  zombie_utils::function_dfae6a5bd222c586(&function_e5f0cfbdaf8e51c5);
  self function_43a971093c992365(1);
  self forcenetfieldhighlod(1);
  self.var_2fc3a5fb762afb6e = 1;
  return anim.success;
}

function function_e5f0cfbdaf8e51c5(params) {
  return false;
}

function function_4c469f7f8939560e(var_98d808af46527944) {
  self.var_d99adfef8a477dc3 = var_98d808af46527944;
}

function function_1d553e9d7f5f1f2e(var_75945077a76093f5) {
  self.var_2ccd5045ad629692 = [];

  foreach(loc in var_75945077a76093f5) {
    var_d216afac03eaa6d0 = {
      #angles: (0, 0, 0), #origin: loc
    };
    self.var_2ccd5045ad629692[self.var_2ccd5045ad629692.size] = var_d216afac03eaa6d0;
  }
}

function function_5841cefc95b45c06() {
  return self.var_d99adfef8a477dc3;
}

function function_e8b7c32e77fa2ba2() {
  return self.var_2ccd5045ad629692;
}

function private function_828bcd5d0f47f465() {
  val::set("pops", "trigger_hurt_damage", 0);
  val::set("pops", "ignore_cleanup", 1);
  val::set("pops", "damage", 0);
  val::set("pops", "death", 0);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_bfa7ca2a8740bf7b = 1;
  self.ignore_enemy_count = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_5a9c952260ab1cf = 1;
  self.no_powerups = 1;
  self.var_33d9fb83f023e633 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_425a86b0db1d86c1 = [1, 1, 1];
}

function private function_ac988a7d6993dbf6(params) {
  logstring("[LOCUST BOSS] Pops has been killed");

  if(isDefined(self.body)) {
    self.body delete();
  }
}