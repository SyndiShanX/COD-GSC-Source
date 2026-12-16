/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46e6a605b00ce67c.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_c57c4bda2cd4484a;

function function_be7f75e77fc81607() {
  self.var_605a1fa29138f284 = [];
  self.var_d9215b502d26ae72 = [];
  self.var_699831e6357c3c22 = 0;
  self.var_873357a0f2b16f48 = 0;
  self.var_ebfc6d979ffe5272 = 0;
  self.var_ed2cd0cad2e0d352 = 0;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_4f9eac1f3bf6e01 = settings.var_e9685e7ae12fd972 ?? 12;
  self.var_7ece0922576fbb69 = settings.var_1c3199f4219d7e01 ?? 12;
  self.var_45e614a524fabcc3 = settings.var_658a0a1d24f4a388 ?? 12;
  self.var_3d39dd0cdeb41dcf = settings.var_6eafa584b790c7c6 ?? 50;
  thread function_4260b3081d72d615();
}

function function_1604db740fdad59(player, var_624ddee54ea02bfc) {
  var_f6297ef2ea83ef47 = player getentitynumber();
  var_cd63d0bf9cbbca4e = self.var_605a1fa29138f284[var_f6297ef2ea83ef47];

  if(!var_cd63d0bf9cbbca4e || var_cd63d0bf9cbbca4e[0] != player) {
    var_cd63d0bf9cbbca4e = [player, 0, var_624ddee54ea02bfc];
  } else {
    var_cd63d0bf9cbbca4e[2] = var_624ddee54ea02bfc;
  }

  self.var_605a1fa29138f284[var_f6297ef2ea83ef47] = var_cd63d0bf9cbbca4e;

  if(var_624ddee54ea02bfc && (!var_cd63d0bf9cbbca4e[1] || utility::time_has_passed(var_cd63d0bf9cbbca4e[1], getdvarfloat(@ "hash_1ee51a608740370b", self.var_4f9eac1f3bf6e01)))) {
    self.var_d9215b502d26ae72[self.var_d9215b502d26ae72.size] = player;
  }
}

function function_cfa262d4ab9638ed() {
  if(self.var_54536d6f9c8a4837 && !function_6a9f4f7d83b62132(self.var_54536d6f9c8a4837)) {
    function_f24771760c767129();
  }

  function_7336151a606fada9();
}

function function_5d712bb2b5876699(player) {
  var_cd63d0bf9cbbca4e = function_6a9f4f7d83b62132(player);

  if(!isalive(player) || !var_cd63d0bf9cbbca4e) {
    return false;
  }

  var_cd63d0bf9cbbca4e[1] = gettime();
  var_f6297ef2ea83ef47 = player getentitynumber();
  self.var_605a1fa29138f284[var_f6297ef2ea83ef47] = var_cd63d0bf9cbbca4e;
  function_1d6bc834d42f0206(player);

  if(self.var_54536d6f9c8a4837 == player) {
    function_f24771760c767129();
  }

  return true;
}

function function_169e0fd0d1155118(var_750d7db830a80973, target) {
  if(!function_4a278f68fa44b37(var_750d7db830a80973) || self.var_54536d6f9c8a4837 != target) {
    return function_5d712bb2b5876699(target);
  }

  if(var_750d7db830a80973 == "bomb") {
    self.var_ebfc6d979ffe5272 = gettime();
  } else {
    self.var_ed2cd0cad2e0d352 = gettime();
  }

  return function_5d712bb2b5876699(target);
}

function function_f24771760c767129() {
  self.var_54536d6f9c8a4837 = undefined;
  self.var_42e524e7266a8e4 = undefined;
  self.var_699831e6357c3c22 = 0;
  self.var_873357a0f2b16f48 = 0;
}

function function_a6147cfb6703733() {
  self.var_605a1fa29138f284 = [];
  self.var_d9215b502d26ae72 = [];
  function_f24771760c767129();
}

function function_4a278f68fa44b37(var_750d7db830a80973) {
  return self.var_54536d6f9c8a4837 && self.var_42e524e7266a8e4 == var_750d7db830a80973;
}

function function_3ff492a8c06c648e() {
  return self.var_54536d6f9c8a4837;
}

function function_3719f5ec7b5bd679() {
  return isalive(self.var_54536d6f9c8a4837) && function_6a9f4f7d83b62132(self.var_54536d6f9c8a4837);
}

function private function_a2a89dfdd7337252() {
  return utility::ent_flag("in_charge") || utility::ent_flag("in_dash") || utility::ent_flag("in_melee") || self.var_250c83948ce0a85e || self.var_caa78a711562a0f1 || self getaiblackboarddynamic("in_summon_stingers") || self getaiblackboarddynamic("in_full_pain") || self getaiblackboarddynamic("in_immune") || self getaiblackboarddynamic("in_move_turn");
}

function private function_6a9f4f7d83b62132(player) {
  if(!player) {
    return;
  }

  var_f6297ef2ea83ef47 = player getentitynumber();
  var_cd63d0bf9cbbca4e = self.var_605a1fa29138f284[var_f6297ef2ea83ef47];

  if(!var_cd63d0bf9cbbca4e || var_cd63d0bf9cbbca4e[0] != player || !var_cd63d0bf9cbbca4e[2]) {
    return;
  }

  return var_cd63d0bf9cbbca4e;
}

function private function_4260b3081d72d615() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    utility::waittill_any_in_array(["move_turn_end", "move_turn_orient_end", "dash_cancelled", "bBombEnded", "bchargeended", "bmeleeended"]);
    function_bad90d05b36fd236();
  }
}

function function_e70c18ec4d85221f() {
  if(function_3719f5ec7b5bd679()) {
    self.var_873357a0f2b16f48 = 1;
  }
}

function function_bad90d05b36fd236() {
  self.var_873357a0f2b16f48 = 0;
}

function function_4ba53d85ae1fd91c() {
  if(!self.var_873357a0f2b16f48 || !function_3719f5ec7b5bd679()) {
    return;
  }

  return self.var_54536d6f9c8a4837;
}

function function_8c043ec24462c79() {
  return !self.var_ebfc6d979ffe5272 || utility::time_has_passed(self.var_ebfc6d979ffe5272, getdvarfloat(@ "hash_cc64c4e5467cc437", self.var_7ece0922576fbb69));
}

function function_b997dd252e9900bd() {
  return !self.var_ed2cd0cad2e0d352 || utility::time_has_passed(self.var_ed2cd0cad2e0d352, getdvarfloat(@ "hash_fa476326aff6ca49", self.var_45e614a524fabcc3));
}

function function_e150aff9299e8439() {
  if(self.var_699831e6357c3c22 || !function_3719f5ec7b5bd679()) {
    return false;
  }

  var_274d51d09962a2f1 = self.var_42e524e7266a8e4 == "charge" ? "bomb" : "charge";
  var_bd848f126b4d2e50 = var_274d51d09962a2f1 == "bomb" ? function_8c043ec24462c79() : function_b997dd252e9900bd();

  if(!var_bd848f126b4d2e50) {
    return false;
  }

  self.var_42e524e7266a8e4 = var_274d51d09962a2f1;
  self.var_699831e6357c3c22 = 1;
  return true;
}

function private function_7336151a606fada9() {
  if(self.var_54536d6f9c8a4837 || self.var_d9215b502d26ae72.size == 0 || !isalive(self) || function_a2a89dfdd7337252()) {
    return;
  }

  var_3e7767b623a1348a = function_8c043ec24462c79();
  var_ddc32316e8aab16a = function_b997dd252e9900bd();

  if(!var_3e7767b623a1348a && !var_ddc32316e8aab16a) {
    return;
  }

  if(level.players.size >= 3) {
    self.var_54536d6f9c8a4837 = function_916e534c1686646();
  } else {
    self.var_54536d6f9c8a4837 = utility::array_random(self.var_d9215b502d26ae72);
  }

  if(var_3e7767b623a1348a && var_ddc32316e8aab16a) {
    var_9f3b893aa25fe313 = int(clamp(getdvarfloat(@ "hash_c1f6ca69932eca51", self.var_3d39dd0cdeb41dcf), 0, 100));
    self.var_42e524e7266a8e4 = randomint(100) < var_9f3b893aa25fe313 ? "charge" : "bomb";
  } else {
    self.var_42e524e7266a8e4 = var_ddc32316e8aab16a ? "charge" : "bomb";
  }

  self.var_699831e6357c3c22 = 0;
}

function private function_916e534c1686646() {
  var_fd346e68e8c2e8e7 = undefined;
  var_80e77949b0aface3 = 0;
  var_cf5599817104885c = 0;

  foreach(candidate in self.var_d9215b502d26ae72) {
    var_cd63d0bf9cbbca4e = function_6a9f4f7d83b62132(candidate);

    if(!var_cd63d0bf9cbbca4e) {
      continue;
    }

    var_e0307d8924deff9f = var_cd63d0bf9cbbca4e[1];

    if(!var_cf5599817104885c || var_e0307d8924deff9f < var_80e77949b0aface3) {
      var_fd346e68e8c2e8e7 = candidate;
      var_80e77949b0aface3 = var_e0307d8924deff9f;
      var_cf5599817104885c = 1;
    }
  }

  return var_fd346e68e8c2e8e7;
}

function private function_1d6bc834d42f0206(player) {
  var_a5c967e88ef43bc9 = [];

  foreach(candidate in self.var_d9215b502d26ae72) {
    if(candidate != player) {
      var_a5c967e88ef43bc9[var_a5c967e88ef43bc9.size] = candidate;
    }
  }

  self.var_d9215b502d26ae72 = var_a5c967e88ef43bc9;
}