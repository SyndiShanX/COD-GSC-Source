/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spit.gsc
**************************************************************************/

#using script_1b934ce5a518748;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_fd2d2fbc48dff5d5;

function function_e2f06c2d94b763ef(var_4b4d72d84afd1ebd) {}

function function_54867ff0ab30fc90() {
  function_f3eec7389a6b8c99();
}

function function_44bbfeb13acdc6b6() {
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self.var_f744e8be8b657e6e = [];
  level callback::add("zombie_toxic_gas_spawned", &function_48976116610fb8d9, {
    #phobos: self
  });
  callback::add("on_zombie_ai_killed", &function_c6b1e85e584ae2ed);
  thread function_efa8f9d01a8a11c9();
}

function private function_c6b1e85e584ae2ed(params) {
  level callback::remove("zombie_toxic_gas_spawned", &function_48976116610fb8d9);
}

function private function_94c6ba9365e464be() {
  self.var_994139ce3c3cecf1 = gettime();
  namespace_5d8c8e7c63b470d5::function_57593f2c96dd64bc();
}

function private function_efa8f9d01a8a11c9() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    thread function_94c6ba9365e464be();
  }
}

function private function_48976116610fb8d9(params, additional_params) {
  if(isalive(additional_params.phobos)) {
    function_8dbc64d864b193e5(additional_params.phobos, params.toxic_gas);
  }
}

function function_8dbc64d864b193e5(phobos, toxic_gas) {
  phobos.var_f744e8be8b657e6e = function_5713d46873b29625(phobos.var_f744e8be8b657e6e);

  if(phobos.var_f744e8be8b657e6e.size > 15) {
    var_f1cfb700a2c6c10b = undefined;
    var_856158daa1034524 = undefined;
    var_fc7be0cf7005d019 = 0;

    while(var_fc7be0cf7005d019 < phobos.var_f744e8be8b657e6e.size) {
      Gas = phobos.var_f744e8be8b657e6e[var_fc7be0cf7005d019];

      if(!Gas.var_de80f1299517bfab && (!isDefined(var_856158daa1034524) || Gas.birthtime < var_856158daa1034524)) {
        var_856158daa1034524 = Gas.birthtime;
        var_f1cfb700a2c6c10b = Gas;
      }

      var_fc7be0cf7005d019 += 1;
    }

    if(isDefined(var_f1cfb700a2c6c10b)) {
      thread namespace_c64d7b3dd0a8ccd6::function_ec0d892977574f26(var_f1cfb700a2c6c10b);
    }
  }

  phobos.var_f744e8be8b657e6e[phobos.var_f744e8be8b657e6e.size] = toxic_gas;
}

function function_13c285f3a5c52573(phobos) {
  foreach(Gas in phobos.var_f744e8be8b657e6e) {
    if(isDefined(Gas)) {
      thread namespace_c64d7b3dd0a8ccd6::function_ec0d892977574f26(Gas);
    }
  }

  phobos.var_f744e8be8b657e6e = [];
}

function function_f70810ebb0103f22(phobos) {
  phobos.var_f744e8be8b657e6e = function_5713d46873b29625(phobos.var_f744e8be8b657e6e);
  var_7fe1fb55bb2d6630 = 0;
  var_fc7be0cf7005d019 = 0;

  while(var_fc7be0cf7005d019 < phobos.var_f744e8be8b657e6e.size) {
    Gas = phobos.var_f744e8be8b657e6e[var_fc7be0cf7005d019];

    if(!Gas.var_de80f1299517bfab && Gas.id != "from_zombie_base_toxic") {
      var_7fe1fb55bb2d6630 += 1;
    }

    var_fc7be0cf7005d019 += 1;
  }

  return var_7fe1fb55bb2d6630;
}

function function_4a731d0bd5ca8aff(taskid, params) {
  return anim.success;
}

function function_c26ec53778fdd546(taskid, params) {
  var_5ca3cc62ad480151 = gettime() - (self.var_994139ce3c3cecf1 ?? 0);
  var_41a56ae8b462ba1a = clamp(math::remap(var_5ca3cc62ad480151, 0, utility::function_4b74c15943231980(30), 0, 1), 0, 1);
  return var_41a56ae8b462ba1a;
}

function function_a65f06073a07ed03(taskid, params) {
  if(!isDefined(self.var_f744e8be8b657e6e)) {
    return 1;
  }

  var_7fe1fb55bb2d6630 = function_5713d46873b29625(self.var_f744e8be8b657e6e).size;

  if(isDefined(self.var_f73b186581cfce2f)) {
    var_7fe1fb55bb2d6630 += function_5713d46873b29625(self.var_f73b186581cfce2f).size;
  }

  var_24cb63031538dab = 1 - var_7fe1fb55bb2d6630 / 3;
  return var_24cb63031538dab;
}

function function_df4137e6e9274bfc(taskid, params) {
  if(!isDefined(self.enemy)) {
    return 0;
  }

  dist = distance(self.enemy.origin, self.origin);
  var_d0cc61378b5e595c = 800;
  var_387f6eac55078e1c = min(abs(var_d0cc61378b5e595c - dist), var_d0cc61378b5e595c);
  var_689b8d27ece8ea69 = math::remap(var_387f6eac55078e1c, var_d0cc61378b5e595c, 0, 0.5, 1);
  return var_689b8d27ece8ea69;
}

function function_f3eec7389a6b8c99() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_77df7fe7dd273e10();
}

# /