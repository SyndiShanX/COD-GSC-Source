/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58674f062edcfadb.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\equipment;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\rank;
#using scripts\mp\supers;

#namespace Overcharge;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  var_9c4a4a66d19adf09 = level.superglobals.staticsuperdata["super_overcharge"];

  if(!isDefined(var_9c4a4a66d19adf09)) {
    level callback::remove(#"player_spawned", &function_1a8f8a0a1cca3af0);
    return;
  }

  bundle = var_9c4a4a66d19adf09.bundle;

  if(!isDefined(bundle)) {
    level callback::remove(#"player_spawned", &function_1a8f8a0a1cca3af0);
    return;
  }

  level callback::add(#"on_ai_killed", &function_169d1ccb4f276163);
  level callback::add(#"player_death", &function_169d1ccb4f276163);

  if(isDefined(params.var_a3817c24c60dccd2)) {
    level[[params.var_a3817c24c60dccd2]]("super_overcharge", undefined, undefined, &used, undefined, undefined, &function_9a52c179a63a2121, undefined);
    supers_mp::function_19492daedcf2689a("super_overcharge", &function_ce60319d7d76c6e3);
  }

  level callback::add(#"player_spawned", &function_1a8f8a0a1cca3af0);
}

function private function_ce60319d7d76c6e3(var_9dc2382f5c5742e) {
  time = undefined;

  if(isDefined(var_9dc2382f5c5742e)) {
    time = var_9dc2382f5c5742e.staticdata.usetime;
  } else {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_overcharge");
    time = bundle.usetime;
  }

  return time ?? 0;
}

function private function_9a52c179a63a2121() {
  thread function_1a8f8a0a1cca3af0();
}

function private function_1a8f8a0a1cca3af0(params) {
  self notify(#"hash_9d267c04d5d14c47");
  self endon(#"hash_9d267c04d5d14c47");
  self endon(#"death_or_disconnect");

  while(true) {
    childthread function_fb29bdf221d35a78();

    if(!function_a657e71349e9436b()) {
      function_468546a3ab1c5793();
      break;
    }

    var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_overcharge");
    var_56e8e8b61b8e3bee = supers_mp::function_cc6f5a44b1441e16(var_12e2707d89474d8a, "remove_super");
    utility::waittill_any(var_56e8e8b61b8e3bee, "overcharge_used");
  }
}

function private function_a657e71349e9436b() {
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_overcharge");
  super_name = supers_mp::getcurrentsuperref(var_12e2707d89474d8a);

  if(var_12e2707d89474d8a == #"tactical") {
    var_793b357a7d753f49 = equipment_mp::getcurrentequipment("secondary");
    var_7d9d3c52270ed058 = equipment_mp::getequipmentammo(var_793b357a7d753f49);
  }

  if(super_name != "super_overcharge" || var_7d9d3c52270ed058 <= 0 || !(var_12e2707d89474d8a != #"default" || supers_mp::issuperready(undefined, #"default"))) {
    return false;
  }

  return true;
}

function private function_fb29bdf221d35a78() {
  self notify(#"hash_b8f48ac82dc8cc73");
  self endon(#"hash_b8f48ac82dc8cc73");
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_overcharge");
  var_71aabdf4d1329858 = supers_mp::function_cc6f5a44b1441e16(var_12e2707d89474d8a, "remove_super");
  self endon(var_71aabdf4d1329858);
  self endon(#"overcharge_used");

  if(!function_a657e71349e9436b()) {
    function_468546a3ab1c5793();
    return;
  }

  var_9c4a4a66d19adf09 = level.superglobals.staticsuperdata["super_overcharge"];
  bundle = var_9c4a4a66d19adf09.bundle;
  self.var_541dcec97b6ef957 = {
    #owningplayer: self, #bundle: bundle
  };
  var_978e95db5d033d56 = bundle.var_435465451488baff ?? 0;
  var_d26e82860d9e5bb6 = [];
  var_d26e82860d9e5bb6[var_d26e82860d9e5bb6.size] = self;
  function_a4d6547dc721827(var_d26e82860d9e5bb6, undefined, bundle);

  if(level.teambased) {
    if(getdvarint(@ "hash_cb4d7e69214dc8ff", 0)) {
      childthread function_c16ab21f85281427(var_978e95db5d033d56);
    }

    while(true) {
      var_d26e82860d9e5bb6 = squad_utility::function_ed1cc36405244cd4(var_978e95db5d033d56, 0);
      var_9d8d46552b880a0b = undefined;
      var_bddbd99649025a8c = utility::callsharedfunc(#"super_overcharge", #"hash_429fa6953cdb7c8e") ?? 0;

      if(var_bddbd99649025a8c) {
        var_9d8d46552b880a0b = function_f5762c7aecaf6c64(var_978e95db5d033d56);
      }

      function_a4d6547dc721827(var_d26e82860d9e5bb6, var_9d8d46552b880a0b, bundle);
      wait 0.2;
    }
  }
}

function private function_a4d6547dc721827(nearby_players, var_a64dbe74f2f3f2bd, bundle) {
  self.var_56b97c465e7189ae = nearby_players;
  self.var_b67faeedf0ff76eb = var_a64dbe74f2f3f2bd;

  if(!nearby_players.size) {
    if(bundle.var_bf6498fb13191c07) {
      self setclientomnvar(bundle.var_bf6498fb13191c07, 0);
    }

    if(bundle.var_402d844eda5cbec6) {
      self setclientomnvar(bundle.var_402d844eda5cbec6, 0);
    }

    return;
  }

  squad_size = squad_utility::getsquadsize(self);

  if(bundle.var_bf6498fb13191c07) {
    self setclientomnvar(bundle.var_bf6498fb13191c07, squad_size - 1);
  }

  if(bundle.var_402d844eda5cbec6) {
    if(squad_size == 1 && !var_a64dbe74f2f3f2bd) {
      self setclientomnvar(bundle.var_402d844eda5cbec6, 0);
      return;
    }

    assert(bundle.var_86497c9dc7265f1f, "<dev string:x24>");
    self setclientomnvar(bundle.var_86497c9dc7265f1f, nearby_players.size - 1);
    var_ee7909caacc5059 = nearby_players.size + (var_a64dbe74f2f3f2bd ? var_a64dbe74f2f3f2bd.size : 0);
    self setclientomnvar(bundle.var_402d844eda5cbec6, int(min(var_ee7909caacc5059, 16)));
  }
}

function private used() {
  self endon(#"death_or_disconnect");
  self notify(#"overcharge_used");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_overcharge");
  function_48ecc1b3dc185dc7(bundle);
  thread function_255bc165344d3784(bundle.var_954628c402dcf42f);
  function_20fe13b386bb5f6b(bundle);
  thread function_bdc7a9cd61c84634();
  function_bb8477042cbd9e20(bundle);
  childthread function_d4bec1a09d93ed9b();
  return true;
}

function private function_d4bec1a09d93ed9b() {
  wait 3;
  battlechatter_mp::function_f3ffc3fa6aa3a992();
}

function private function_468546a3ab1c5793() {
  waitframe();

  if(self) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_overcharge");

    if(bundle.var_402d844eda5cbec6) {
      self setclientomnvar(bundle.var_402d844eda5cbec6, 0);
    }
  }
}

function private function_bdc7a9cd61c84634() {
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_56b97c465e7189ae) || self.var_56b97c465e7189ae.size == 0) {
    return;
  }

  foreach(ent in self.var_56b97c465e7189ae) {
    if(ent) {
      function_66b4a86ffc22f7da(ent);
    }

    waitframe();
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_overcharge");
  var_2bdf3cf428503af5 = self.var_56b97c465e7189ae.size - 1;

  if(var_2bdf3cf428503af5 > 0) {
    function_e5f5b6b414a252fe(bundle, var_2bdf3cf428503af5);
  }

  function_3f8519253f6c1f21(bundle);
  utility::callsharedfunc(#"challenges", #"hash_c1ac67fc66891430", "super_overcharge", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"), self.var_56b97c465e7189ae.size);
}

function private function_66b4a86ffc22f7da(player) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_overcharge");
  player.var_598587b9c1ad0e71 = self.var_541dcec97b6ef957;

  if(player != self) {
    player.var_760b59d423d9f876[self getentitynumber()] = self.var_541dcec97b6ef957;
    var_cd34803eda35ad4b = bundle.var_b17c4312ef947596;

    if(var_cd34803eda35ad4b) {
      function_9b0065d6803f0742(player, var_cd34803eda35ad4b);
    }
  }

  if(!player.var_962fe2e37d13d847) {
    player function_17ae330a7014969a(bundle, self);
    player function_5f8b74b211d28dda(bundle, self);
    var_302de8eab5fbff59 = function_ce60319d7d76c6e3() * 1000;
    player thread function_55215e7b9468d670(var_302de8eab5fbff59, bundle, self);
  }
}

function private function_55215e7b9468d670(duration_ms, var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  self notify(#"hash_e39697627091f639");
  self endon(#"hash_e39697627091f639");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_962fe2e37d13d847 = 1;
  time_ms = gettime();
  var_35ce9229de6256b3 = spawnStruct();
  var_9f64a6addb552ab4 = time_ms + duration_ms;

  while(time_ms < var_9f64a6addb552ab4) {
    time_ms = gettime();
    function_e6ac1ef5c62a77b3(var_1987c7099916574e, var_35ce9229de6256b3);
    var_10c6718de207d43a = max(var_9f64a6addb552ab4 - time_ms, 0);
    result = utility::waittill_notify_or_timeout_return("death", min(0.5, var_10c6718de207d43a * 0.001));

    if(result == "death") {
      break;
    }
  }

  function_be0d89333f8c8901(var_1987c7099916574e, var_8ada9cbbb71e7b91);
}

function private function_694e24c123117ece(bundle) {
  return bundle.var_e6225dde71b5895d;
}

function private function_17ae330a7014969a(var_1987c7099916574e, var_e9633fa7c689e5a3) {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  var_dc277f6e111ff8d3 = function_694e24c123117ece(var_1987c7099916574e);
  function_adca1e04dd24d31d(var_dc277f6e111ff8d3);

  if(var_e9633fa7c689e5a3 != self) {
    thread function_255bc165344d3784(var_1987c7099916574e.var_73743ac6a65adce6);
  }

  function_d5bf26cf8c19220b(var_1987c7099916574e);

  if(var_1987c7099916574e.var_70d80b41f4600d3) {
    var_de9a090a334dcbd4 = var_1987c7099916574e.var_f1abe69c706500aa;
    var_d3317af20676e42a = var_1987c7099916574e.var_68e375da07a76f3f;
    var_5197ed82b1a86311 = isDefined(var_dc277f6e111ff8d3) && isDefined(var_de9a090a334dcbd4) && isDefined(var_d3317af20676e42a);
    assert(var_5197ed82b1a86311, "<dev string:x84>");

    if(var_5197ed82b1a86311) {
      var_d489665bad1c0397 = gettime() + function_ce60319d7d76c6e3() * 1000;
      thread function_f2161336a3cc8fa9(var_d489665bad1c0397, var_dc277f6e111ff8d3, var_de9a090a334dcbd4, var_d3317af20676e42a);
    }
  }
}

function private function_bb8477042cbd9e20(bundle) {
  if(!self.var_b67faeedf0ff76eb.size) {
    return;
  }

  foreach(player in self.var_b67faeedf0ff76eb) {
    if(isalive(player)) {
      player function_d27263992c63aba5(bundle, self);
    }
  }
}

function private function_f5762c7aecaf6c64(radius) {
  players = getplayersinradius(self.origin, radius);
  allies = [];

  foreach(player in players) {
    if(!player_utility::isfriendly(self.team, player)) {
      continue;
    }

    if(self.sessionsquadid == player.sessionsquadid) {
      continue;
    }

    allies[allies.size] = player;
  }

  return allies;
}

function private function_be0d89333f8c8901(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  function_429be17849ec1d68(var_1987c7099916574e);
  function_6c37d6470298eb07();

  if(isPlayer(self) && !isbot(self)) {
    var_dc277f6e111ff8d3 = function_694e24c123117ece(var_1987c7099916574e);
    function_1cd2ac8ddbc5e3ba(var_dc277f6e111ff8d3);
    function_398195e8d031589a(var_1987c7099916574e);
  }

  if(function_2289bd8afb9d55d9(var_8ada9cbbb71e7b91)) {
    self.var_598587b9c1ad0e71 = undefined;
  }

  if(var_8ada9cbbb71e7b91 != self) {
    self.var_760b59d423d9f876[var_8ada9cbbb71e7b91 getentitynumber()] = undefined;
  }

  self.var_962fe2e37d13d847 = undefined;
  self notify(#"hash_399eefe472238591");
}

function private function_f2161336a3cc8fa9(var_d489665bad1c0397, var_ade3949ef99626d, duration, frequency) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  self endon(#"hash_399eefe472238591");
  var_9a7d6796cb3dbe1a = (var_d489665bad1c0397 - gettime()) * 0.001 - duration;
  wait var_9a7d6796cb3dbe1a;
  var_b9b15168a239b871 = frequency * 0.5;
  var_c67f020cbc2f53af = 0;

  while(true) {
    if(var_c67f020cbc2f53af) {
      function_adca1e04dd24d31d(var_ade3949ef99626d);
    } else {
      function_1cd2ac8ddbc5e3ba(var_ade3949ef99626d);
    }

    var_c67f020cbc2f53af = !var_c67f020cbc2f53af;
    wait var_b9b15168a239b871;
  }
}

function private function_adca1e04dd24d31d(var_ade3949ef99626d) {
  if(isDefined(var_ade3949ef99626d)) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
      #postfxbundlename: var_ade3949ef99626d
    }, 1, 1);
  }
}

function private function_1cd2ac8ddbc5e3ba(var_ade3949ef99626d) {
  if(isDefined(var_ade3949ef99626d)) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
      #postfxbundlename: var_ade3949ef99626d
    });
  }
}

function private function_d5bf26cf8c19220b(var_1987c7099916574e) {
  sfx = var_1987c7099916574e.var_b47883ac3620b6d3;

  if(sfx) {
    self playsoundtoplayer(sfx, self);
  }
}

function private function_398195e8d031589a(var_1987c7099916574e) {
  sfx = var_1987c7099916574e.var_98c6672a7dd0df66;

  if(sfx) {
    self playsoundtoplayer(sfx, self);
  }
}

function private function_5f8b74b211d28dda(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  function_ec562c9c11c1df3(var_1987c7099916574e, var_8ada9cbbb71e7b91);
  function_ca6288d9dac3ea06(var_1987c7099916574e, var_8ada9cbbb71e7b91);
  function_d27263992c63aba5(var_1987c7099916574e, var_8ada9cbbb71e7b91);
  function_bdbd6fd1ebd5d2ec(var_1987c7099916574e);
  function_b598af7fffa1e5ab(var_1987c7099916574e, var_8ada9cbbb71e7b91);

  if(self != var_8ada9cbbb71e7b91) {
    function_f44f6b31fb399ab2(var_1987c7099916574e);
  }
}

function private function_e6ac1ef5c62a77b3(var_1987c7099916574e, var_35ce9229de6256b3) {
  function_e179ae50d9a6581e(var_1987c7099916574e, var_35ce9229de6256b3);
}

function private function_429be17849ec1d68(var_1987c7099916574e) {
  function_8cdb50d8c7e3460d(var_1987c7099916574e);
}

function private function_6c37d6470298eb07() {
  function_753c1bd63ebb7871();
}

function private function_ec562c9c11c1df3(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  if(supers_mp::isusingsuperweapon(#"default")) {
    percentage = function_2e15fe8fce0e53a9(var_1987c7099916574e, var_8ada9cbbb71e7b91) ?? 0;
    function_a454b0cdc041e9b(var_1987c7099916574e, percentage);
    return;
  }

  function_2cef8552bb0fba6d(var_1987c7099916574e);
  function_ef5715b368a543bf(var_1987c7099916574e);
}

function private function_2e15fe8fce0e53a9(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  return self == var_8ada9cbbb71e7b91 ? var_1987c7099916574e.var_f79b2427365222e4 : var_1987c7099916574e.var_38f368f7475cc8be;
}

function private function_2cef8552bb0fba6d(var_1987c7099916574e) {
  if(!var_1987c7099916574e.var_28ad501cce887767) {
    return;
  }

  current_weapon = self getcurrentweapon();

  if(function_673362ca47215d36(current_weapon)) {
    item_ammo::function_5b3e00ec8cebdbea(undefined, 1, 1, 0);
  }
}

function private function_e179ae50d9a6581e(var_1987c7099916574e, var_35ce9229de6256b3) {
  var_b08c3638b72fb45 = var_1987c7099916574e.var_4e0e9a51e9682ed;

  if(!isDefined(var_b08c3638b72fb45)) {
    return;
  }

  cooldown = var_1987c7099916574e.var_29fa38cfe2a39cec;
  time_ms = gettime();

  if(!isDefined(var_35ce9229de6256b3.var_247e732dd0cc4451)) {
    var_35ce9229de6256b3.var_247e732dd0cc4451 = time_ms;
  }

  if((time_ms - var_35ce9229de6256b3.var_247e732dd0cc4451) * 0.001 < cooldown) {
    return;
  }

  var_35ce9229de6256b3.var_247e732dd0cc4451 = undefined;
  var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");

  if(var_34c4dd9d4544b3b1) {
    equipment_mp::incrementequipmentammo(var_34c4dd9d4544b3b1, var_b08c3638b72fb45);
  }

  if(!level.var_b7e70fa484e134dc) {
    var_d1a0fa1d6b601ee1 = equipment_mp::getcurrentequipment("secondary");

    if(var_d1a0fa1d6b601ee1) {
      equipment_mp::incrementequipmentammo(var_d1a0fa1d6b601ee1, var_b08c3638b72fb45);
    }
  }
}

function private function_f44f6b31fb399ab2(var_1987c7099916574e) {
  if(!isDefined(var_1987c7099916574e.var_1462ad4fc867b96a)) {
    return;
  }

  perk::giveperk("specialty_faster_field_upgrade");
  val::set("super_overcharge", "field_upgrade_recharge_mult", var_1987c7099916574e.var_1462ad4fc867b96a);
}

function private function_8cdb50d8c7e3460d(var_1987c7099916574e) {
  if(!var_1987c7099916574e.var_4650120affb6b730) {
    return;
  }

  var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");
  var_382c92ced2f61c35 = equipment_mp::getequipmentmaxammo(var_34c4dd9d4544b3b1);
  equipment_mp::setequipmentammo(var_34c4dd9d4544b3b1, var_382c92ced2f61c35, var_382c92ced2f61c35);

  if(!level.var_b7e70fa484e134dc) {
    var_d1a0fa1d6b601ee1 = equipment_mp::getcurrentequipment("secondary");
    var_f9720a7bbc3dc8a5 = equipment_mp::getequipmentmaxammo(var_d1a0fa1d6b601ee1);
    equipment_mp::setequipmentammo(var_d1a0fa1d6b601ee1, var_f9720a7bbc3dc8a5, var_f9720a7bbc3dc8a5);
  }
}

function private function_ef5715b368a543bf(var_1987c7099916574e) {
  if(!var_1987c7099916574e.var_ed280eb631d0702) {
    return;
  }

  primary_weapon = self getcurrentweapon();

  if(function_673362ca47215d36(primary_weapon)) {
    var_b3ad3ff580f72fb = weaponclipsize(primary_weapon);
    item_ammo::function_d668d164f515b571(self, primary_weapon, var_b3ad3ff580f72fb * var_1987c7099916574e.var_ed280eb631d0702);
  }
}

function private function_ca6288d9dac3ea06(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  var_1eace92b576a584e = var_8ada9cbbb71e7b91 utility::callsharedfunc(#"super_overcharge", #"hash_5414cd4daff8eb00") ?? var_1987c7099916574e.var_188f7838bbcb6cc5;

  if(!var_1eace92b576a584e) {
    return;
  }

  var_75719f12dac7d8dc = armor::function_22290101992e4874();
  armor::function_164c824617d7e8d7(var_1eace92b576a584e);
  newplatecount = armor::function_22290101992e4874();
  var_bbd1e3f9c2091685 = newplatecount - var_75719f12dac7d8dc;

  if(var_bbd1e3f9c2091685 <= 0) {
    return;
  }

  var_8ada9cbbb71e7b91 callback::callback(#"hash_5485b2bf37f267f9", {
    #var_5a73c937b2d7ac77: self, #source: #"super_overcharge", #platecount: var_bbd1e3f9c2091685, #superowner: var_8ada9cbbb71e7b91
  });
}

function private function_d27263992c63aba5(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  if(!var_1987c7099916574e.var_83d28142c7019333) {
    return;
  }

  var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");

  if(var_34c4dd9d4544b3b1) {
    current_ammo = equipment_mp::getequipmentammo(var_34c4dd9d4544b3b1);
    max_ammo = equipment_mp::getequipmentmaxammo(var_34c4dd9d4544b3b1);

    if(current_ammo < max_ammo) {
      var_10d7c6968d5d4777 = var_8ada9cbbb71e7b91 utility::callsharedfunc(#"super_overcharge", #"hash_93a2a2cba40b1c22", self) ?? 0;
      var_bd48e8dd61a3c03c = var_10d7c6968d5d4777 ? max_ammo : var_1987c7099916574e.var_83d28142c7019333;
      equipment_mp::incrementequipmentammo(var_34c4dd9d4544b3b1, var_bd48e8dd61a3c03c);
    }
  }
}

function private function_95968d4547a275d1(var_1987c7099916574e, var_793b357a7d753f49) {
  current_ammo = equipment_mp::getequipmentammo(var_793b357a7d753f49);
  max_ammo = equipment_mp::getequipmentmaxammo(var_793b357a7d753f49);
  var_86b25c7af09df592 = var_1987c7099916574e.var_3ae73858df3bf3c;
  var_a85359eb78fc6a82 = !isDefined(var_86b25c7af09df592) || var_86b25c7af09df592 < 0 || current_ammo <= var_86b25c7af09df592;
  return current_ammo < max_ammo && var_a85359eb78fc6a82;
}

function private function_bdbd6fd1ebd5d2ec(var_1987c7099916574e) {
  if(!var_1987c7099916574e.var_5842a5b89b1be2b3) {
    return;
  }

  if(level.var_b7e70fa484e134dc && supers_mp::function_31f00fe6e0334d03(#"tactical")) {
    var_793b357a7d753f49 = equipment_mp::getcurrentequipment("secondary");
    assert(var_793b357a7d753f49);

    if(var_793b357a7d753f49) {
      if(function_95968d4547a275d1(var_1987c7099916574e, var_793b357a7d753f49)) {
        equipment_mp::incrementequipmentslotammo("secondary", var_1987c7099916574e.var_5842a5b89b1be2b3);
      }
    }
  }
}

function private function_753c1bd63ebb7871() {
  val::reset("super_overcharge", "field_upgrade_recharge_mult");
  var_6347c473d1ed8376 = val::get("field_upgrade_recharge_mult");

  if(!isDefined(var_6347c473d1ed8376) && isDefined(self.perks["specialty_faster_field_upgrade"])) {
    perk::removeperk("specialty_faster_field_upgrade");
  }
}

function private function_a454b0cdc041e9b(var_1987c7099916574e, percentage) {
  if(!percentage) {
    return;
  }

  superinfo = supers_mp::getcurrentsuper(#"default");
  useweapon = supers_mp::function_6c912116c8af1159(superinfo);

  if(!useweapon) {
    return;
  }

  clip_size = supers_mp::function_9927ca332693e216(superinfo);
  var_e01259f1edf12d94 = int(clip_size * percentage);
  var_8d3454d1b5219ce = self getweaponammoclip(useweapon);
  var_ff5896a9f74f1a66 = var_8d3454d1b5219ce + var_e01259f1edf12d94;

  if(var_1987c7099916574e.var_6d7ac0e26a0eab59 && var_ff5896a9f74f1a66 > clip_size) {
    var_6ec6573a4ffba907 = int(var_ff5896a9f74f1a66);
  } else {
    var_6ec6573a4ffba907 = int(min(var_ff5896a9f74f1a66, clip_size));
  }

  if(var_6ec6573a4ffba907 > var_8d3454d1b5219ce) {
    assert(var_6ec6573a4ffba907 <= weaponclipsize(useweapon), "<dev string:xdb>" + var_6ec6573a4ffba907 + "<dev string:x101>" + useweapon.basename + "<dev string:x11c>" + weaponclipsize(useweapon) + "<dev string:x146>");
    self setweaponammoclip(useweapon, var_6ec6573a4ffba907);
  }
}

function private function_fe706e38d7ba8fd3(var_1987c7099916574e) {
  if(isDefined(var_1987c7099916574e.var_5f86f0f12b2da30e)) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_1987c7099916574e.var_5f86f0f12b2da30e);
  }
}

function private function_b69f60f4345f46b4(var_1987c7099916574e) {
  if(isDefined(var_1987c7099916574e.var_44fcafbf148d0ac9)) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_1987c7099916574e.var_44fcafbf148d0ac9);
  }
}

function private function_e5f5b6b414a252fe(var_1987c7099916574e, var_e75daad86f817320) {
  event_name = var_1987c7099916574e.var_39dcd8517c02ffe9;

  if(isDefined(event_name)) {
    var_70b4cdbfe5752243 = rank::getscoreinfoxp(event_name) ?? 0;
    var_483da868bbe46a8 = rank::getscoreinfovalue(event_name) ?? 0;
    var_c128d622cc820d2 = var_483da868bbe46a8 * var_e75daad86f817320;
    var_8f92616d51134d99 = var_70b4cdbfe5752243 * var_e75daad86f817320;
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_1987c7099916574e.var_39dcd8517c02ffe9, undefined, var_c128d622cc820d2, var_8f92616d51134d99);
  }
}

function private function_3f8519253f6c1f21(var_1987c7099916574e) {
  if(var_1987c7099916574e.var_c1595b1899c46f9b) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_1987c7099916574e.var_c1595b1899c46f9b);
  }
}

function private function_169d1ccb4f276163(params) {
  attacker = params.eattacker ?? params.attacker;

  if(!isDefined(attacker) || !isDefined(attacker.var_598587b9c1ad0e71)) {
    return;
  }

  attacker function_5aa3e201e158d1c1(attacker.var_598587b9c1ad0e71.bundle);
}

function private function_5aa3e201e158d1c1(var_1987c7099916574e) {
  killer = self;

  if(killer == killer.var_598587b9c1ad0e71.owningplayer) {
    killer function_fe706e38d7ba8fd3(var_1987c7099916574e);
    return;
  }

  killer.var_598587b9c1ad0e71.owningplayer function_b69f60f4345f46b4(var_1987c7099916574e);
}

function private function_673362ca47215d36(weapon) {
  return !weapon::iskillstreakweapon(weapon.basename) && !weapon::issuperweapon(weapon);
}

function private function_48ecc1b3dc185dc7(bundle) {
  shader = bundle.var_17fb8369e7b0b961;

  if(shader) {
    var_2ab9ed5f59c446f4 = hud_util::function_cd054751d2d5b5c5(shader);
    var_2ab9ed5f59c446f4 thread hud_util::function_d69ae82e9a4716aa(self, bundle.var_7afb8259471f1cf9, bundle.var_b8b25ccfe378ceb2, bundle.var_568ae2734e0e9026, 1);
  }
}

function private function_255bc165344d3784(var_bb62db0bcfa19453) {
  if(!var_bb62db0bcfa19453.asset || !var_bb62db0bcfa19453.duration) {
    return;
  }

  utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
    #postfxbundlename: var_bb62db0bcfa19453.asset
  }, 1, 1);
  utility::waittill_any_in_array_or_timeout(["death", "disconnect"], var_bb62db0bcfa19453.duration);
  utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
    #postfxbundlename: var_bb62db0bcfa19453.asset
  });
}

function private function_20fe13b386bb5f6b(var_1987c7099916574e) {
  part = var_1987c7099916574e.var_2c695b17f23b3507;
  state = var_1987c7099916574e.var_e08f7b16c86912f3;

  if(!part && !state) {
    return;
  }

  utility::function_32b24db3127bff40(part, state);
}

function private function_c16ab21f85281427(radius) {
  self notify(#"hash_c17e30f3f726b21b");
  self endon(#"hash_c17e30f3f726b21b");

  while(true) {
    var_4f7d3420f55cb99d = "<dev string:x182>" + string(radius);
    printtoscreen2d(500, 350, var_4f7d3420f55cb99d, (1, 1, 1), 2);
    sphere(self.origin, radius, (0, 1, 0), 1);
    waitframe();
  }
}

function private function_938dcfd365228b85(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  if(self == var_8ada9cbbb71e7b91) {
    return var_1987c7099916574e.var_71a516c27da27451;
  }

  return var_1987c7099916574e.var_77a0c862d1831796;
}

function private function_b598af7fffa1e5ab(var_1987c7099916574e, var_8ada9cbbb71e7b91) {
  var_ae0fa0aea45b833e = function_938dcfd365228b85(var_1987c7099916574e, var_8ada9cbbb71e7b91);

  if(var_ae0fa0aea45b833e) {
    supers_mp::givesuperpoints(var_ae0fa0aea45b833e);
  }
}

function private function_21a795174429486b(var_8ada9cbbb71e7b91) {
  if(self == var_8ada9cbbb71e7b91) {
    return self.var_541dcec97b6ef957;
  }

  if(self.var_760b59d423d9f876.size) {
    return self.var_760b59d423d9f876[var_8ada9cbbb71e7b91 getentitynumber()];
  }
}

function private function_2289bd8afb9d55d9(var_8ada9cbbb71e7b91, var_2df9671ff6fe7298) {
  var_2df9671ff6fe7298 = function_21a795174429486b(var_8ada9cbbb71e7b91);
  return var_2df9671ff6fe7298 && self.var_598587b9c1ad0e71 === var_2df9671ff6fe7298;
}