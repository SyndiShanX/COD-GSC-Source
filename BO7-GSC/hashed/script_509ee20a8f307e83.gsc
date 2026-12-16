/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_509ee20a8f307e83.gsc
**********************************************/

#using script_19aec99df234f03a;
#using scripts\mp\gametypes\multi_mode.gsc;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\weapons;

#namespace multi_mode_heavy_metal;

function main() {
  multi_mode::main();
  function_10e6462b25871cbd();
}

function function_10e6462b25871cbd() {
  if(!isDefined(level.sharedfuncs[#"multimode"][#"onplayerkilled"])) {
    utility::registersharedfunc(#"multimode", #"onplayerkilled", &on_player_killed);
  }

  if(!isDefined(level.sharedfuncs[#"multimode"][#"hash_61e0fbf08357154b"])) {
    utility::registersharedfunc(#"multimode", #"hash_61e0fbf08357154b", &function_b1b1d87a7f4feb06);
  }

  if(!isDefined(level.sharedfuncs[#"multimode"][#"hash_b5e2501f9409e185"])) {
    utility::registersharedfunc(#"multimode", #"hash_b5e2501f9409e185", &function_d07c289bb0c6eb18);
  }

  if(!isDefined(level.sharedfuncs[#"multimode"][#"hash_e8742aff4abdfd2e"])) {
    utility::registersharedfunc(#"multimode", #"hash_e8742aff4abdfd2e", &function_2ed28341b47e118f);
  }

  if(!isDefined(level.sharedfuncs[#"multimode"][#"hash_592eb0a88aedc4a"])) {
    utility::registersharedfunc(#"multimode", #"hash_592eb0a88aedc4a", &function_50264883c66d6104);
  }

  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"elimination_assist", &function_334bbf00fa1fdf31);
  callback::add(#"dtp_begin", &function_d69fe9ee3e21f176);
  callback::add(#"sprint_slide_begin", &function_b44500414fa517a0);
  callback::add(#"sprint_slide_end", &function_c72009f7c0e7a76c);
}

function function_d98f90f52104dd3a(amount = 0, var_f67d3cf06e989539) {
  var_26c0d74a18d7bca3 = namespace_69e3a436b5d8370e::function_c6facc0238baaa44();
  var_82693f585d2dbfff = namespace_69e3a436b5d8370e::function_8af42f15cd41334c() + amount;
  var_82693f585d2dbfff = math::round_float(var_82693f585d2dbfff, 3);
  var_82693f585d2dbfff = clamp(var_82693f585d2dbfff, 0, level.var_93532ab90ccea78c.var_96297da92d9f0644);
  namespace_69e3a436b5d8370e::function_5f06be4b62682c68(var_82693f585d2dbfff, var_f67d3cf06e989539);
  var_774a62665c94c222 = namespace_69e3a436b5d8370e::function_c6facc0238baaa44();

  if(int(var_82693f585d2dbfff) > self.var_2c67a55da9b5aecd) {
    self setclientomnvar(o "hash_3c5c5dde8f10cb2f", int(var_82693f585d2dbfff));
    self.var_2c67a55da9b5aecd = int(var_82693f585d2dbfff);
  }

  if(var_774a62665c94c222 >= 0 && var_26c0d74a18d7bca3 != var_774a62665c94c222) {
    function_e45b9d662670222c(var_26c0d74a18d7bca3, var_774a62665c94c222);
  }

  if(amount > 0) {
    thread points::doscoreevent(level.var_93532ab90ccea78c.var_820fc8428fd5e8ec);
    function_d19832dca2891fad();
  }
}

function function_8f01c5d9a81b606b() {
  self notify(#"hash_74fb521e5df61684");
  self endon(#"hash_74fb521e5df61684");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_7b55d92da2db939c = 1;
  var_b1cc639725b04659 = 0.1;
  var_68687295a067374 = 0;
  var_f7b0c50e02bf2e64 = namespace_69e3a436b5d8370e::function_8af42f15cd41334c();
  var_91093ab59d2d7c08 = level.var_93532ab90ccea78c.var_f12e07dfbc6a71c6;

  while(self.var_37de20ad419f177c > 0) {
    wait var_b1cc639725b04659;
    var_68687295a067374 += var_b1cc639725b04659;
    var_20a4a550e912e157 = namespace_69e3a436b5d8370e::function_8af42f15cd41334c();

    if(var_20a4a550e912e157 != var_f7b0c50e02bf2e64) {
      var_68687295a067374 = 0;
      var_f7b0c50e02bf2e64 = var_20a4a550e912e157;
    }

    var_67f1d70560202dd8 = var_20a4a550e912e157 - var_91093ab59d2d7c08 * var_68687295a067374;
    var_67f1d70560202dd8 = clamp(var_67f1d70560202dd8, 0, level.var_93532ab90ccea78c.var_96297da92d9f0644);
    progress = var_91093ab59d2d7c08 > 0 ? function_cb39cc8f1e0cab94(var_67f1d70560202dd8) : 0;
    self setclientomnvar(o "ui_cranked_timer_time", progress);

    if(var_68687295a067374 >= var_7b55d92da2db939c) {
      var_68687295a067374 = 0;
      function_d98f90f52104dd3a(var_91093ab59d2d7c08 * -1, 1);
      var_f7b0c50e02bf2e64 = namespace_69e3a436b5d8370e::function_8af42f15cd41334c();
    }
  }

  if(self.var_37de20ad419f177c <= 0) {
    function_97532387c594d62e();
  }
}

function function_e45b9d662670222c(var_290f0744abd8a52f, var_a25e386bdb2778a) {
  if(var_290f0744abd8a52f == -1) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_c3c6400fae7b612");
    self setscriptablepartstate("heavy_metal_encore_fx", "on", 1);
    thread function_8f01c5d9a81b606b();
  } else if(var_a25e386bdb2778a > var_290f0744abd8a52f) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_723c56df799b5ca8");
  }

  self setclientomnvar(o "ui_hide_bonus_widget", var_a25e386bdb2778a < 0);

  if(var_a25e386bdb2778a == 0) {
    self.var_72922a0ed9e99c02 = 1;
    self.var_5978ec20993ddc51 = 1;
    return;
  }

  if(var_290f0744abd8a52f == 0) {
    self.var_72922a0ed9e99c02 = undefined;
    self.var_5978ec20993ddc51 = undefined;
  }
}

function function_e2c54f4788810c5f() {
  self.var_2c67a55da9b5aecd = 0;
  self setclientomnvar(o "ui_cranked_timer_time", 0);
  self setclientomnvar(o "ui_hide_bonus_widget", 1);
  self setclientomnvar(o "hash_3c5c5dde8f10cb2f", 0);
}

function function_97532387c594d62e() {
  if(namespace_69e3a436b5d8370e::function_c6facc0238baaa44() >= 0) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_e194a36d37b85799");
    self setscriptablepartstate("heavy_metal_encore_fx", "off", 1);
  }

  function_e2c54f4788810c5f();
  self.var_72922a0ed9e99c02 = undefined;
  self.var_5978ec20993ddc51 = undefined;
  namespace_69e3a436b5d8370e::function_5a505b4c7944bceb();
}

function function_cb39cc8f1e0cab94(score) {
  if(level.var_93532ab90ccea78c.var_f12e07dfbc6a71c6) {
    return int(score / level.var_93532ab90ccea78c.var_f12e07dfbc6a71c6 * 1000);
  }

  return 0;
}

function on_player_spawned(params) {
  var_182ca81d1df1f781 = function_cb39cc8f1e0cab94(level.var_93532ab90ccea78c.var_96297da92d9f0644);
  self setclientomnvar(o "ui_cranked_timer_time_max", var_182ca81d1df1f781);
  function_e2c54f4788810c5f();
  self setclientomnvar(o "ui_cranked_meter_is_shown", 1);
}

function function_d69fe9ee3e21f176(params) {
  if(self.var_5978ec20993ddc51) {
    velocity = self getvelocity();
    velocity = (velocity[0] * level.var_93532ab90ccea78c.var_a03394a9fdcbb0a9, velocity[1] * level.var_93532ab90ccea78c.var_a03394a9fdcbb0a9, velocity[2]);
    self setvelocity(velocity);
  }
}

function function_b44500414fa517a0(params) {
  if(self.var_72922a0ed9e99c02) {
    weapons::addextramovespeed("encore_slide_faster", float(level.var_93532ab90ccea78c.var_27777c3248414ff8) - 1);
    weapons::updatemovespeedscale();
  }
}

function function_c72009f7c0e7a76c(params) {
  if(weapons::function_67041fa03f87323c("encore_slide_faster")) {
    weapons::removeextramovespeed("encore_slide_faster");
    weapons::updatemovespeedscale();
  }
}

function on_player_killed(deathdata) {
  iskillstreakweapon = weapon::iskillstreakweapon(deathdata.objweapon);
  var_1344ad15d2d7bd21 = weapon::function_1344ad15d2d7bd21(deathdata.objweapon);
  var_72c1480c4ea11404 = !iskillstreakweapon || var_1344ad15d2d7bd21;

  if(isPlayer(deathdata.attacker) && deathdata.attacker != deathdata.victim && var_72c1480c4ea11404) {
    if(multi_mode::function_1a234dcf8d842661() || multi_mode::function_1f1f57980e4424b7()) {
      deathdata.attacker function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_b270d2ab64029868);
    } else {
      deathdata.attacker function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_ea22addb173e6a3b);
    }

    if(deathdata.attacker namespace_69e3a436b5d8370e::function_c6facc0238baaa44() >= 0) {
      deathdata.attacker namespace_26d230c726563961::playlocalsoundfx(#"hash_2bdbecf9d36663f2");
    }
  }

  if(isPlayer(deathdata.victim)) {
    deathdata.victim namespace_69e3a436b5d8370e::function_5f06be4b62682c68(0, 1);
    deathdata.victim function_97532387c594d62e();
  }
}

function function_334bbf00fa1fdf31(params) {
  if(multi_mode::function_1a234dcf8d842661() || multi_mode::function_1f1f57980e4424b7()) {
    function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_5dff73862220ffa7);
    return;
  }

  function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_f28c582197551998);
}

function function_b1b1d87a7f4feb06(player) {
  if(isPlayer(player)) {
    player function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_ece9e0fdf8536c1c);
  }
}

function function_d07c289bb0c6eb18(player) {
  if(isPlayer(player)) {
    player function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_b197885583d80bc3);
  }
}

function function_2ed28341b47e118f() {
  function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_b612d51033b66277);
}

function function_50264883c66d6104(objectivetype, label, credit_player, team, oldteam, flagobj) {
  if(isPlayer(credit_player)) {
    if(oldteam == "neutral") {
      credit_player function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_bfd44306e2feaaf4);
      return;
    }

    if(oldteam != team) {
      credit_player function_d98f90f52104dd3a(level.var_93532ab90ccea78c.var_cc93b5cf4cd8edb9);
    }
  }
}

function function_d19832dca2891fad() {
  if(self.var_37de20ad419f177c <= 1) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_b00a046aaef0a16");
    return;
  }

  if(self.var_37de20ad419f177c <= 2) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_b009f46aaef0863");
    return;
  }

  if(self.var_37de20ad419f177c <= 3) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_b009e46aaef06b0");
    return;
  }

  if(self.var_37de20ad419f177c <= 4) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_b00a546aaef1295");
    return;
  }

  if(self.var_37de20ad419f177c <= 5) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_b00a446aaef10e2");
    return;
  }

  if(self.var_37de20ad419f177c <= 6) {
    namespace_26d230c726563961::playlocalsoundfx(#"hash_b00a346aaef0f2f");
  }
}