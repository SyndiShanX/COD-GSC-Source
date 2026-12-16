/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31daebb3d39a2b9.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using script_239a365a92ee4476;
#using script_32d93a194074fa6a;
#using script_6981400abfcd765c;
#using script_6995a3eb7d571a9f;
#using script_86dd12fbdc320b2;
#using script_d661692006989e6;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\omnvar_utility;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\playerhealth;

#namespace isotope_core;

function private autoexec __init__system__() {
  system::register(#"hash_f841570d9e13218e", #"br_ftue", undefined, &function_3fb8a32df8b33bab);
}

function private autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("isotope_core"), &function_e5e5ef7f636721c8);
}

function function_e5e5ef7f636721c8() {
  killstreaks::registerkillstreak("isotope_core", &function_825c67a93b97edd3, &function_7e0c74c29e34584c, undefined, &function_7cfa4030cd14430c);
}

function private function_3fb8a32df8b33bab() {
  function_be994a18feba9f09();
}

function private function_be994a18feba9f09() {
  if(!ftue_progress::ftue_enabled() || level.var_70c897913601b59a) {
    return;
  }

  level.var_70c897913601b59a = 1;
  namespace_44e8cefed76aa88e::function_feeeaf4be5bd0641(&function_6b23b52ed07cdff3);
}

function private function_6b23b52ed07cdff3() {
  ftue_tip::function_d454ba9425f5164c(61, "isotopeCoreElementPicked", &function_16b5690e062e73be);
}

function private function_16b5690e062e73be(params) {
  return self.var_3893d0a858af45b5.size;
}

function private function_7e0c74c29e34584c(streakitem) {
  killstreakbundle = killstreak::function_85b2d8e857ab4898("isotope_core");
  var_8d4d6e39b72008c = spawn("trigger_radius", self.origin, 0, killstreakbundle.var_5e0edf8f55e59d89, killstreakbundle.var_adcd78cc310d1204);
  var_8d4d6e39b72008c enablelinkTo();
  var_8d4d6e39b72008c linkTo(self);
  var_8d4d6e39b72008c.owner = self;
  var_8d4d6e39b72008c.var_fea4c6c4068ad251 = [];
  var_8d4d6e39b72008c.var_fea4c6c4068ad251[self getentitynumber()] = self;
  var_8d4d6e39b72008c.var_59c8d3531f7636c = utility::function_edc4cc03e9e60b3e(@ "hash_ce93b6f4db3ac1d2", 0, killstreakbundle.var_59c8d3531f7636c);
  var_8d4d6e39b72008c.var_10bd9d8a94645dcf = utility::function_48f723fdc612ec65(@ "hash_b7501da15bd0e2cd", 0, killstreakbundle.var_10bd9d8a94645dcf);
  self.var_8d4d6e39b72008c = var_8d4d6e39b72008c;
  var_4dcc3dcc85f5b22 = [];

  for(slot = 0; slot < 4; slot++) {
    var_4dcc3dcc85f5b22[slot] = 0;
  }

  self.var_3893d0a858af45b5 = var_4dcc3dcc85f5b22;
  function_3952d9b1062c143(self, self, 1);
  trigger::makeenterexittrigger(var_8d4d6e39b72008c, &function_387c01180f655e01, &function_c67174f9838f5cc1, undefined, undefined, &function_85667ef99c1ee199);
  var_8d4d6e39b72008c thread function_258cb36661c2c31a();
  current_time = gettime();

  if(self.var_be8c7939afc6489f && self.var_3f32c43b4c22ee63 > current_time) {
    lower_message::setlowermessageomnvar("isotope_core_cooldown", self.var_3f32c43b4c22ee63);
  }

  self.healthregendisabled = 1;
  self hudoutlineenableforclients(level.players, killstreakbundle.var_af57202b34530fb8);
}

function private function_4be5b102cdf7c38e() {
  self.healthregendisabled = 0;
  var_fea4c6c4068ad251 = self.var_8d4d6e39b72008c ? self.var_8d4d6e39b72008c.var_fea4c6c4068ad251 : undefined;

  if(isDefined(var_fea4c6c4068ad251)) {
    foreach(player in var_fea4c6c4068ad251) {
      if(isPlayer(player) && player.team == self.var_8d4d6e39b72008c.owner.team) {
        function_3952d9b1062c143(player, self.var_8d4d6e39b72008c.owner, 0);
      }
    }
  }

  if(self.var_8d4d6e39b72008c) {
    self.var_8d4d6e39b72008c.var_fea4c6c4068ad251 = undefined;
  }

  self notify(#"hash_a8a63b1dbe712394");
}

function private function_387c01180f655e01(ent, var_8d4d6e39b72008c) {
  player = self;
  var_792727574b1d88b1 = player getentitynumber();
  var_8d4d6e39b72008c.var_fea4c6c4068ad251[var_792727574b1d88b1] = player;

  if(isPlayer(player) && player.team == var_8d4d6e39b72008c.owner.team) {
    function_3952d9b1062c143(player, var_8d4d6e39b72008c.owner, 1);
  }
}

function private function_c67174f9838f5cc1(ent, var_8d4d6e39b72008c) {
  player = self;
  var_792727574b1d88b1 = player getentitynumber();
  var_8d4d6e39b72008c.var_fea4c6c4068ad251[var_792727574b1d88b1] = undefined;

  if(isPlayer(player) && player.team == var_8d4d6e39b72008c.owner.team) {
    function_3952d9b1062c143(player, var_8d4d6e39b72008c.owner, 0);
  }
}

function private function_85667ef99c1ee199(ent, var_8d4d6e39b72008c) {
  return !(ent vehicle::is_vehicle() || isPlayer(ent)) || ent == var_8d4d6e39b72008c.owner;
}

function private function_3952d9b1062c143(player, owner, value) {
  assert(isPlayer(player));
  assert(owner);
  value_max = 1;
  assert(value >= 0 && value <= value_max);
  slot = int(player.sessionuimemberindex) & 3;
  var_449fbce3a1386b34 = owner.var_3893d0a858af45b5;
  assert(isDefined(var_449fbce3a1386b34));
  var_449fbce3a1386b34[slot] = value;
  teammates = teams::getteamdata(owner.team, "players");

  foreach(teammate in teammates) {
    var_e5d66c1f7fd67a10 = 1;

    for(slot = 0; slot < 4; slot++) {
      var_c1b0af8862ae5d74 = slot * 1;
      var_a88f34d38839a510 = 0;
      var_449fbce3a1386b34 = owner.var_3893d0a858af45b5;
      assert(isDefined(var_449fbce3a1386b34));

      if(isDefined(var_449fbce3a1386b34[slot])) {
        var_a88f34d38839a510 = int(var_449fbce3a1386b34[slot]) &var_e5d66c1f7fd67a10;
      }

      teammate omnvar_utility::function_85d5f88af471ac4b("ui_br_player_in_isotope_range", var_c1b0af8862ae5d74 + 0, 1, var_a88f34d38839a510);
    }
  }
}

function private function_258cb36661c2c31a() {
  self endon(#"hash_a8a63b1dbe712394");
  self endon(#"death_or_disconnect");
  killstreakbundle = killstreak::function_85b2d8e857ab4898("isotope_core");

  while(true) {
    foreach(player in self.var_fea4c6c4068ad251) {
      if(isPlayer(player)) {
        player dodamage(killstreakbundle.var_b7823eabb62b132, player.origin, player, player);
        player playsoundtoplayer(killstreakbundle.var_f35fe654b3a51dde, player);
        continue;
      }

      if(self.var_59c8d3531f7636c) {
        player dodamage(self.var_10bd9d8a94645dcf, player.origin, player, player);
      }
    }

    wait killstreakbundle.var_53fed58a7e08adaa;
  }
}

function function_a30381907703515c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  weapobj = makeweapon("saw_ges_plyr_nuclear_core");
  self giveandfireoffhand(weapobj);
  wait 1.5;

  if(self hasweapon(weapobj)) {
    self takeweapon(weapobj);
  }
}

function private function_825c67a93b97edd3(streakinfo) {
  if(!self.var_be8c7939afc6489f) {
    killstreakbundle = killstreak::function_85b2d8e857ab4898("isotope_core");
    thread function_c0e5754f3248d6d1(killstreakbundle.var_7098bc803a31cd4);
    thread isotope_core_cooldown(killstreakbundle.var_baa744d32c928cec);
    thread function_a30381907703515c();

    if(self.health > 0 && self.health < self.maxhealth) {
      playerhealth::forcehealthregen(self);
    }

    self notify(#"hash_fa5dee99e25a4e03", "isotope_core");
  }
}

function private function_c0e5754f3248d6d1(var_a5dd4f5a55fa1c2f) {
  self endon(#"hash_ff8c9339ccdfd96e");
  self endon(#"death_or_disconnect");
  self.var_8d4d6e39b72008c notify(#"hash_a8a63b1dbe712394");
  self.healthregendisabled = 0;
  wait var_a5dd4f5a55fa1c2f;
  self.var_8d4d6e39b72008c thread function_258cb36661c2c31a();
  self.healthregendisabled = 1;
}

function private isotope_core_cooldown(var_27cc0e9fd380f8a7) {
  self endon(#"disconnect");
  self.var_be8c7939afc6489f = 1;
  self.var_3f32c43b4c22ee63 = int(gettime() + var_27cc0e9fd380f8a7 * 1000);
  lower_message::setlowermessageomnvar("isotope_core_cooldown", self.var_3f32c43b4c22ee63);
  wait var_27cc0e9fd380f8a7;
  self.var_be8c7939afc6489f = undefined;
  self.var_3f32c43b4c22ee63 = undefined;
  lower_message::setlowermessageomnvar("clear_lower_msg");
}

function private function_7cfa4030cd14430c(streakitem, streakinfo, calledfrom) {
  self notify(#"hash_ff8c9339ccdfd96e");
  self hudoutlinedisable();
  lower_message::setlowermessageomnvar("clear_lower_msg");
  function_4be5b102cdf7c38e();
  self.var_8d4d6e39b72008c delete();
  self.var_3893d0a858af45b5 = undefined;
}