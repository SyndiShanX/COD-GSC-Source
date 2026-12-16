/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34ed69ba37148c.gsc
********************************************/

#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using script_239a365a92ee4476;
#using script_32d93a194074fa6a;
#using script_4f9ce8d249a99f4a;
#using script_6981400abfcd765c;
#using script_d661692006989e6;
#using scripts\common\omnvar_utility;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\supers;

#namespace namespace_5ca030ee2826cae9;

function private autoexec __init__system__() {
  system::register(#"hash_825c7e89b047bb1b", #"br_ftue", undefined, &function_3fb8a32df8b33bab);
}

function autoexec main() {
  function_1c35c051d0b2791c();
}

function private function_1c35c051d0b2791c() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_elite_ironclad_drive", &function_4d37a7d534d9b34d, &function_a7e9c568fa476458, &function_3c5688b1042458da);
}

function private function_3fb8a32df8b33bab() {
  function_be994a18feba9f09();
}

function private function_be994a18feba9f09() {
  if(!ftue_progress::ftue_enabled() || level.var_70c897913601b59a) {
    return;
  }

  level.var_70c897913601b59a = 1;
  namespace_44e8cefed76aa88e::function_feeeaf4be5bd0641(&function_30914848f9ac21c2);
}

function private function_30914848f9ac21c2() {
  ftue_tip::function_d454ba9425f5164c(62, "hardDriveElementPicked", &function_912c4da761f6987f);
}

function private function_912c4da761f6987f(params) {
  return self.var_cc4af4ddc026ed91.size;
}

function private function_3f137b8cea432e83(player, team, owner) {
  if(player.var_6d26b789ca9db0e0) {
    return;
  }

  player.var_6d26b789ca9db0e0 = 1;
  player emp_debuff::play_emp_scramble(1, 1);

  if(player.team == team) {
    function_7a11d50686705c12(player, owner, 1);
  }
}

function private function_758b047bdfd9deaa(player, team, owner) {
  if(!player.var_6d26b789ca9db0e0) {
    return;
  }

  player.var_6d26b789ca9db0e0 = undefined;
  player emp_debuff::stop_emp_scramble(1, 1);

  if(player.team == team) {
    function_7a11d50686705c12(player, owner, 0);
  }
}

function private function_7a11d50686705c12(player, owner, value) {
  assert(isPlayer(player));
  assert(owner);
  value_max = 1;
  assert(value >= 0 && value <= value_max);
  slot = int(player.sessionuimemberindex) & 3;
  var_449fbce3a1386b34 = owner.var_cc4af4ddc026ed91;
  assert(isDefined(var_449fbce3a1386b34));
  var_449fbce3a1386b34[slot] = value;
  teammates = teams::getteamdata(owner.team, "players");

  foreach(teammate in teammates) {
    var_e5d66c1f7fd67a10 = 1;

    for(slot = 0; slot < 4; slot++) {
      var_c1b0af8862ae5d74 = slot * 1;
      var_a88f34d38839a510 = 0;
      var_449fbce3a1386b34 = owner.var_cc4af4ddc026ed91;
      assert(isDefined(var_449fbce3a1386b34));

      if(isDefined(var_449fbce3a1386b34[slot])) {
        var_a88f34d38839a510 = int(var_449fbce3a1386b34[slot]) &var_e5d66c1f7fd67a10;
      }

      teammate omnvar_utility::function_85d5f88af471ac4b("ui_br_player_in_drive_range", var_c1b0af8862ae5d74 + 0, 1, var_a88f34d38839a510);
    }
  }
}

function private function_4d37a7d534d9b34d() {
  if(self.var_6d26b789ca9db0e0) {
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_elite_ironclad_drive");
  trigger_radius = bundle.var_6d42b47701830012 ?? 500;
  var_6807c29abfaf325c = spawn("trigger_radius", self.origin, 0, trigger_radius, trigger_radius);
  var_6807c29abfaf325c enablelinkTo();
  var_6807c29abfaf325c linkTo(self);
  var_6807c29abfaf325c.var_72179c86db03bf2e = self;
  var_6807c29abfaf325c.var_ced5198c0145a9b9 = [];
  self.var_6f9220814db4f4d5 = var_6807c29abfaf325c;
  var_4dcc3dcc85f5b22 = [];

  for(slot = 0; slot < 4; slot++) {
    var_4dcc3dcc85f5b22[slot] = 0;
  }

  self.var_cc4af4ddc026ed91 = var_4dcc3dcc85f5b22;
  function_7a11d50686705c12(self, self, 1);

  if(self.var_55c3e89494042dfc && self.var_55c3e89494042dfc > gettime()) {
    lower_message::setlowermessageomnvar("elite_ironclad_drive_cooldown", self.var_55c3e89494042dfc);
  }

  trigger::makeenterexittrigger(var_6807c29abfaf325c, &function_c4f1d7a937d0fb01, &function_8d52c6bf91ba4bc1, undefined, undefined, &function_ce0558573f44572b);
  function_3f137b8cea432e83(self, var_6807c29abfaf325c.var_72179c86db03bf2e.team, var_6807c29abfaf325c.var_72179c86db03bf2e);
  thread function_7cf73c613c3d5a40();
  thread function_89ad8516942897e2();
}

function private function_a7e9c568fa476458() {
  if(self.var_6f9220814db4f4d5) {
    team = self.team;

    foreach(player in self.var_6f9220814db4f4d5.var_ced5198c0145a9b9) {
      if(player) {
        function_758b047bdfd9deaa(player, team, self);
      }
    }

    function_758b047bdfd9deaa(self, team, self);
    self.var_6f9220814db4f4d5 delete();
    self.var_6f9220814db4f4d5 = undefined;
    self.var_cc4af4ddc026ed91 = undefined;
    lower_message::setlowermessageomnvar("clear_lower_msg");
  }
}

function private function_ce0558573f44572b(var_b69b91a604b74ff6, var_6807c29abfaf325c) {
  return !isPlayer(var_b69b91a604b74ff6) || var_b69b91a604b74ff6 == var_6807c29abfaf325c.var_72179c86db03bf2e;
}

function private function_c4f1d7a937d0fb01(var_b69b91a604b74ff6, var_6807c29abfaf325c) {
  var_6807c29abfaf325c.var_ced5198c0145a9b9[self getentitynumber()] = self;

  if(!var_6807c29abfaf325c.var_37d6f85cff7a5b71) {
    function_3f137b8cea432e83(self, var_6807c29abfaf325c.var_72179c86db03bf2e.team, var_6807c29abfaf325c.var_72179c86db03bf2e);
  }
}

function private function_8d52c6bf91ba4bc1(var_6870606808cc6d14, var_6807c29abfaf325c) {
  var_6807c29abfaf325c.var_ced5198c0145a9b9[self getentitynumber()] = undefined;
  function_758b047bdfd9deaa(self, var_6807c29abfaf325c.var_72179c86db03bf2e.team, var_6807c29abfaf325c.var_72179c86db03bf2e);
}

function private function_e46b3b7667ba1bb2() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_elite_ironclad_drive");
  var_6807c29abfaf325c = self.var_6f9220814db4f4d5;
  team = self.team;

  if(var_6807c29abfaf325c) {
    var_6807c29abfaf325c endon(#"death");
    var_6807c29abfaf325c.var_37d6f85cff7a5b71 = 1;
  }

  affected_players = var_6807c29abfaf325c ? arraycopy(var_6807c29abfaf325c.var_ced5198c0145a9b9, 0) : [];
  function_758b047bdfd9deaa(self, team, self);

  foreach(player in affected_players) {
    function_758b047bdfd9deaa(player, team, self);
  }

  wait bundle.var_86e0ccfaa34d22aa ?? 10;

  if(var_6807c29abfaf325c) {
    var_6807c29abfaf325c.var_37d6f85cff7a5b71 = undefined;

    foreach(player in var_6807c29abfaf325c.var_ced5198c0145a9b9) {
      function_3f137b8cea432e83(player, team, self);
    }
  }

  function_3f137b8cea432e83(self, team, self);
}

function private function_e022565480a1b16b() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_e0a342dca33a1b99 = makeweapon("saw_ges_plyr_hard_drive");
  self giveandfireoffhand(var_e0a342dca33a1b99);
  wait 1.5;

  if(self hasweapon(var_e0a342dca33a1b99)) {
    self takeweapon(var_e0a342dca33a1b99);
  }
}

function private function_3c5688b1042458da() {
  self endon(#"death_or_disconnect");

  if(function_da4a80bfccf522c0()) {
    return false;
  }

  childthread function_e022565480a1b16b();
  childthread function_e46b3b7667ba1bb2();
  thread function_55c1440782830009();
  return false;
}

function private function_da4a80bfccf522c0() {
  if(!self.var_6f9220814db4f4d5) {
    return #"no_trigger";
  }

  if(gettime() < self.var_55c3e89494042dfc) {
    return #"hash_c0c48b7315723b10";
  }
}

function private function_7cf73c613c3d5a40() {
  self notify(#"hash_48a955e633f41c51");
  self endon(#"hash_48a955e633f41c51");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"death");

    if(!player::isinlaststand(self)) {
      self.var_55c3e89494042dfc = undefined;
      return;
    }
  }
}

function private function_55c1440782830009() {
  self notify(#"hash_95bef6a953ab3869");
  self endon(#"hash_95bef6a953ab3869");
  self endon(#"disconnect");
  level endon(#"game_ended");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_elite_ironclad_drive");
  self.var_55c3e89494042dfc = gettime() + int(bundle.var_4e6c01f722a3527a * 1000);
  lower_message::setlowermessageomnvar("elite_ironclad_drive_cooldown", self.var_55c3e89494042dfc);
  wait bundle.var_4e6c01f722a3527a;
  self.var_55c3e89494042dfc = undefined;
  lower_message::setlowermessageomnvar("clear_lower_msg");
}

function private function_89ad8516942897e2() {
  self notify(#"hash_fa10dfd22c95582e");
  self endon(#"hash_fa10dfd22c95582e");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(self.var_6f9220814db4f4d5) {
    if(self.var_6d26b789ca9db0e0) {
      if(!self.empscramblelevels[1]) {
        emp_debuff::play_emp_scramble(1, 1);
      }
    }

    foreach(player in self.var_6f9220814db4f4d5.var_ced5198c0145a9b9) {
      if(player && player.var_6d26b789ca9db0e0) {
        if(!player.empscramblelevels[1]) {
          player emp_debuff::play_emp_scramble(1, 1);
        }
      }
    }

    wait 0.1;
  }
}