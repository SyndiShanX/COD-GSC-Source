/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31ee2a173f3499b7.gsc
**********************************************/

#using script_318bf1750f5608d0;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_5441a11286579ddc;
#using script_54a05cbb2455bc6f;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_75994df35243cb2a;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using script_778531fe28c80026;
#using scripts\common\callbacks;
#using scripts\common\queue;
#using scripts\common\scripted_widgets;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\bots\bots;
#using scripts\mp\loot\common_item;

#namespace namespace_a9612201fa22447e;

function function_9a6c8369d58aa951() {
  level.ztron.var_17ef28c21a544a65 = level.ztron.var_17ef28c21a544a65 ?? spawnStruct();
  function_be161c45a2d650a8();
  function_fe248a8ee5d10c6f();
  function_941dde4ba9fc1156();
  function_1df027349cb7e08f();
  function_6935dfeec4b455db();
  function_9a11cae4bd0c8dbb();
  ui::lui_registercallback("ztron_meta_tab_show", &function_a45608c800fc82e5);
  ui::lui_registercallback("ztron_meta_tab_hide", &function_8bad9acac0039608);
  ui::lui_registercallback("ztron_meta_purchase", &function_dff727b8dcf05b7b);
  namespace_2dd658552b1714b4::function_296352cc506eecef();
  namespace_c6844df2197438db::function_4ac735395b173fe("countdown_tick", "evt_ztron_countdown");
  namespace_c6844df2197438db::function_4ac735395b173fe("countdown_go", "evt_ztron_countdown_go");
  namespace_c6844df2197438db::function_4ac735395b173fe("hazard_zone", "uin_doa_splash_hazard_zone");
  namespace_c6844df2197438db::function_4ac735395b173fe("bonus_room", "uin_doa_splash_bonus_room");
  namespace_c6844df2197438db::function_4ac735395b173fe("silverback_challenge", "uin_doa_splash_silverback_challenge_begin");

  level thread function_bc0a9b0ef41264ca();
}

function function_f123792f377b1341() {
  setomnvar("ui_ztron_remaining_enemy_count", 0);
}

function main() {
  function_f123792f377b1341();
}

function function_cb44f155ea13ada2() {
  if(level.ztron.var_821569a51a0437ae) {
    return false;
  }

  return !level.ztron.var_8d2acc8bcc0c7053;
}

function function_4eb411ba146450() {
  level.ztron.var_8d2acc8bcc0c7053 = 1;
  setomnvar("ui_ztron_current_round_num", 0);
}

function function_559d7c88c3ffd811() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  level.ztron.var_8d2acc8bcc0c7053 = 0;
  setomnvar("ui_ztron_current_round_num", level.ztron.roundnumber);
}

function function_37aad40e39a9fdfe(promptref, var_e4b842a370d7b03a, var_e4b841a370d7ae07) {
  assert(promptref, "<dev string:x24>");
  function_158c77eefa35b8d3(promptref, var_e4b842a370d7b03a, var_e4b841a370d7ae07);
}

function function_145537baebbb5014(promptref, var_e4b842a370d7b03a, var_e4b841a370d7ae07) {
  assert(promptref, "<dev string:x65>");
  thread function_a2048f7681715723(promptref, var_e4b842a370d7b03a, var_e4b841a370d7ae07);
}

function function_ed63f265289260bb() {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_24215d7a620e26e7();
    }
  }
}

function function_b22cd181cc427c09() {
  function_24215d7a620e26e7();
}

function function_652bebdb4a15c169(challengename) {
  function_37aad40e39a9fdfe("challenge_start", challengename);
}

function function_b13bf7aa05e282b4(challengename) {
  function_f0b6e8c0ec2f6c2d("<dev string:xa8>", challengename, 1);
}

function function_c970ade722a495c3(var_c20deeca6634e9d5, var_432837c73cc5752) {
  function_37aad40e39a9fdfe("bonus_room", var_c20deeca6634e9d5, var_432837c73cc5752);
}

function function_f7a15c1e9bacb543(var_8166982ad7436aff) {
  function_145537baebbb5014("fate_pickup", var_8166982ad7436aff);
}

function function_e8ba2d9576176792(var_432837c73cc5752) {
  function_37aad40e39a9fdfe("fate_bonus_room_intro");
}

function private function_fe248a8ee5d10c6f() {
  level function_9775098283ada556();
  level thread function_5f0faf8e118f7a7b();
}

function private function_9775098283ada556() {
  level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c = [];
  var_d1760b611f5a88c8 = getscriptbundle(%"hash_e6ad93508d5b45e");
  assert(var_d1760b611f5a88c8, "<dev string:xb8>");
  var_51cb3681510c3454 = var_d1760b611f5a88c8.promptlist;
  var_c1040049794b3d60 = var_51cb3681510c3454.size;

  for(i = 0; i < var_c1040049794b3d60; i++) {
    var_b4f5da484b21efb = var_51cb3681510c3454[i];
    var_b4f5da484b21efb.var_8984274053f994b1 = i + 1;
    level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[var_b4f5da484b21efb.ref] = var_b4f5da484b21efb;
  }

  if(getdvarint(@ "hash_a673ff22938fd83c", 0) == 1) {
    var_92582c35db5bbe91 = getscriptbundle(%"hash_29cc1b42be67c154");

    if(isDefined(var_92582c35db5bbe91)) {
      var_216602a6111f51f = var_92582c35db5bbe91.promptlist;

      for(i = 0; i < var_216602a6111f51f.size; i++) {
        var_b4f5da484b21efb = var_216602a6111f51f[i];
        var_b4f5da484b21efb.var_8984274053f994b1 = var_c1040049794b3d60 + i + 1;
        level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[var_b4f5da484b21efb.ref] = var_b4f5da484b21efb;
      }
    }
  }
}

function private function_af52d668cba503d4(var_8999fa42061744c7) {
  assert(isxhash(var_8999fa42061744c7), "<dev string:xe6>");
  var_6faeacc415d67838 = level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[var_8999fa42061744c7];
  assert(isDefined(var_6faeacc415d67838), "<dev string:x118>" + getxhashsourcename(var_8999fa42061744c7));
  var_3c4e360968e410c3 = var_6faeacc415d67838.var_8984274053f994b1;
  assert(var_3c4e360968e410c3 <= 127, "<dev string:x14e>");
  return var_3c4e360968e410c3;
}

function private function_5f0faf8e118f7a7b() {
  level endon(#"ztron_game_is_over");

  while(true) {
    level utility::waittill_any("arena_completed", "ztron_exit_taken", "bonus_room_completed", "slayer_event_finished", "start_game_ended");
    function_ed63f265289260bb();
    waitframe();
  }
}

function private function_158c77eefa35b8d3(promptref, param1, param2) {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player thread function_a2048f7681715723(promptref, param1, param2);
    }
  }
}

function private function_a2048f7681715723(promptref, param1, param2) {
  self notify(#"hash_c1cc9a0b96b06670");
  self endon(#"hash_c1cc9a0b96b06670");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  assert(promptref, "<dev string:x1c6>");
  var_73ada3f7fdcbef2b = isstring(promptref) ? getxhash(promptref) : promptref;
  omnvarvalue = function_de31418eabe6bee2(var_73ada3f7fdcbef2b, param1, param2);
  self setclientomnvar("ui_ztron_prompt_bits", omnvarvalue);
  self setclientomnvar("ui_ztron_prompt_pulse", gettime());
  soundalias = function_297555f404b90f41(var_73ada3f7fdcbef2b);

  if(isDefined(soundalias)) {
    self playlocalsound(soundalias);
  }

  var_8fc6929ec1a73de6 = function_983e779dee1ea979(var_73ada3f7fdcbef2b);

  if(!var_8fc6929ec1a73de6) {
    return;
  }

  waitframe();
  self setclientomnvar("ui_ztron_prompt_bits", 0);
}

function private function_de31418eabe6bee2(var_73ada3f7fdcbef2b, param1, param2) {
  var_6fb49d0e4ce9153 = function_af52d668cba503d4(var_73ada3f7fdcbef2b);

  if(!isDefined(var_6fb49d0e4ce9153)) {
    return 0;
  }

  value = 0;
  value += var_6fb49d0e4ce9153 << 0;

  if(isDefined(param1)) {
    param1 = function_4b44577c695e3962(var_73ada3f7fdcbef2b, param1, 1);
    assert(isint(param1), "<dev string:x201>");
    value += param1 << 7;
  }

  if(isDefined(param2)) {
    param2 = function_4b44577c695e3962(var_73ada3f7fdcbef2b, param2, 2);
    assert(isint(param2), "<dev string:x236>");
    value += param2 << 17;
  }

  return value;
}

function private function_24215d7a620e26e7() {
  self setclientomnvar("ui_ztron_prompt_bits", 0);
  self setclientomnvar("ui_ztron_prompt_pulse", gettime());
}

function private function_4b44577c695e3962(var_73ada3f7fdcbef2b, param, paramindex) {
  assert(isxhash(var_73ada3f7fdcbef2b), "<dev string:x26b>");
  assert(isDefined(param), "<dev string:x2ac>");
  assert(isDefined(paramindex), "<dev string:x2e7>");
  var_6faeacc415d67838 = level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[var_73ada3f7fdcbef2b];
  var_6e6bea9f0ff543ac = undefined;

  switch (paramindex) {
    case 1:
      var_6e6bea9f0ff543ac = var_6faeacc415d67838.var_1c07937fcecd5b01;
      break;
    case 2:
      var_6e6bea9f0ff543ac = var_6faeacc415d67838.var_7896666c87351d9e;
      break;
    default:
      break;
  }

  if(!isDefined(var_6e6bea9f0ff543ac)) {
    return param;
  }

  return function_fc76def703d56598(var_6e6bea9f0ff543ac, param);
}

function private function_983e779dee1ea979(promptref) {
  assert(isxhash(promptref), "<dev string:x327>");
  var_6faeacc415d67838 = level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[promptref];
  return istrue(var_6faeacc415d67838.var_7e49796c2dc960c);
}

function private function_297555f404b90f41(promptref) {
  assert(isxhash(promptref), "<dev string:x35d>");
  var_6faeacc415d67838 = level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[promptref];
  return var_6faeacc415d67838.soundalias;
}

function private function_f0b6e8c0ec2f6c2d(promptref, paramref, paramindex) {
  assert(isDefined(promptref), "<dev string:x395>");
  assert(isDefined(paramref), "<dev string:x3e3>");
  assert(isDefined(paramindex), "<dev string:x430>");
  promptref = isstring(promptref) ? getxhash(promptref) : promptref;
  paramref = isstring(paramref) ? getxhash(paramref) : paramref;
  var_6faeacc415d67838 = level.ztron.var_17ef28c21a544a65.var_d5d3f80351305c6c[promptref];
  var_6e6bea9f0ff543ac = undefined;

  switch (paramindex) {
    case 1:
      var_6e6bea9f0ff543ac = var_6faeacc415d67838.var_1c07937fcecd5b01;
      break;
    case 2:
      var_6e6bea9f0ff543ac = var_6faeacc415d67838.var_7896666c87351d9e;
      break;
    default:
      break;
  }

  assert(isDefined(var_6e6bea9f0ff543ac), "<dev string:x47f>" + getxhashsourcename(promptref) + "<dev string:x4e2>" + paramindex + "<dev string:x4f0>");
  var_3752eaf7923e1e6f = level.ztron.var_17ef28c21a544a65.var_e046c442c54ef47[var_6e6bea9f0ff543ac];
  assert(var_3752eaf7923e1e6f, "<dev string:x4f3>" + getxhashsourcename(var_6e6bea9f0ff543ac) + "<dev string:x544>");
  assert(isDefined(var_3752eaf7923e1e6f[paramref]), "<dev string:x54f>" + getxhashsourcename(var_6e6bea9f0ff543ac));
}

function function_58681cbec0799512() {
  foreach(player in level.players) {
    for(i = 0; i < 4; i++) {
      player thread function_ecddb0816040db5c(i, 0, 0);
    }
  }
}

function function_da161949f457f822(banner) {
  var_8984274053f994b1 = function_fc76def703d56598(%"hash_35087f266b66f89d", banner);

  foreach(player in level.players) {
    player thread function_ecddb0816040db5c(self.sessionuimemberindex, 1, var_8984274053f994b1);
  }
}

function function_65167952d8c180ac(banner) {
  if(!isPlayer(self)) {
    return;
  }

  var_8984274053f994b1 = function_fc76def703d56598(%"hash_35087f266b66f89d", banner);
  thread function_ecddb0816040db5c(self.sessionuimemberindex, 1, var_8984274053f994b1);
}

function private function_ecddb0816040db5c(var_8bc333046a418cb6, actiontype, strindex) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  squadindex = var_8bc333046a418cb6 + 1;
  value = 0;
  value += actiontype << 0;
  value += strindex << 7;
  omnvarname = "ui_ztron_player_banner_" + squadindex;
  self setclientomnvar(omnvarname, value);
  waitframe();
  self setclientomnvar(omnvarname, 2);
  return value;
}

function function_e5c28b773c483dbb(banner) {
  strindex = function_fc76def703d56598(%"hash_35087f266b66f89d", banner);

  foreach(player in level.players) {
    player thread function_8fd66f3591fbb4c4(self.sessionuimemberindex, strindex);
  }
}

function function_881375a170813656() {
  value = 0;
  value += 0;

  foreach(player in level.players) {
    player setclientomnvar("ui_ztron_player_banner_5", value);
  }
}

function private function_8fd66f3591fbb4c4(var_8bc333046a418cb6, strindex) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  squadindex = var_8bc333046a418cb6 + 1;
  value = 0;
  value += 1;
  value += strindex << 7;
  value += squadindex << 14;
  self setclientomnvar("ui_ztron_player_banner_5", value);
  waitframe();
  self setclientomnvar("ui_ztron_player_banner_5", 2);
}

function function_1c7f07676f1a155b() {
  thread function_8243fa1809b7d3e3(0, 0, 0);
}

function function_d43781ee65f990d() {
  foreach(player in level.players) {
    player thread function_8243fa1809b7d3e3(0, 0, 0);
  }
}

function function_787d89891b886acf(hintref, durations = 8, force = 0, hinttype = 1, var_5cbc964ba0b7c294 = 0) {
  var_8984274053f994b1 = function_fc76def703d56598(%"hash_5b35bf57b6e362ba", hintref);
  thread function_8243fa1809b7d3e3(hinttype, var_8984274053f994b1, durations, force, var_5cbc964ba0b7c294);
}

function function_6e791be3702fa2a8(hintref, delay = 0, durations = 8, force = 0, hinttype = 1, var_5cbc964ba0b7c294 = 0) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  if(delay > 0) {
    wait delay;
  }

  foreach(player in level.players) {
    var_8984274053f994b1 = function_fc76def703d56598(%"hash_5b35bf57b6e362ba", hintref);
    player thread function_8243fa1809b7d3e3(hinttype, var_8984274053f994b1, durations, force, var_5cbc964ba0b7c294);
  }
}

function private function_8243fa1809b7d3e3(actiontype, strindex, durations, force = 0, var_5cbc964ba0b7c294 = 0) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  if(!isPlayer(self) || !isDefined(strindex)) {
    return;
  }

  if(!isDefined(self.ztron.var_b6f09fd8df4d1bb[strindex])) {
    self.ztron.var_b6f09fd8df4d1bb[strindex] = 0;
  }

  if(!force && self.ztron.var_b6f09fd8df4d1bb[strindex] >= 2 && 0 != strindex) {
    return;
  }

  value = 0;
  value += actiontype << 0;
  value += strindex << 7;
  value += durations << 14;
  value += var_5cbc964ba0b7c294 << 24;
  self setclientomnvar("ui_ztron_player_hint", value);
  waitframe();
  self setclientomnvar("ui_ztron_player_hint", 2);
  self.ztron.var_b6f09fd8df4d1bb[strindex] += 1;
}

function private function_941dde4ba9fc1156() {
  level callback::add(#"hash_a170ada7569c82e5", &function_f4f63fc49d3111a7);
  level callback::add(#"hash_5b0ba7dbe42fc385", &function_cf43dfceec15f3bf);
}

function private function_f4f63fc49d3111a7(params) {
  assert(params, "<dev string:x5aa>");
  assert(isDefined(params.squadmemberindex), "<dev string:x5dc>");
  assert(isDefined(params.count), "<dev string:x61f>");
  setomnvar("ui_ztron_nuke_count_" + params.squadmemberindex, params.count);
}

function private function_cf43dfceec15f3bf(params) {
  assert(params, "<dev string:x657>");
  assert(isDefined(params.squadmemberindex), "<dev string:x68a>");
  assert(isDefined(params.count), "<dev string:x6ce>");
  setomnvar("ui_ztron_boost_count_" + params.squadmemberindex, params.count);
}

function function_ee51f6fb7a9e1e40(params) {
  assert(params, "<dev string:x707>");
  assert(isDefined(params.squadmemberindex), "<dev string:x73b>");
  assert(isDefined(params.count), "<dev string:x780>");
  setomnvar("ui_ztron_score_" + params.squadmemberindex, params.count);
}

function function_a412ceb9a2302a81(params) {
  assert(params, "<dev string:x7ba>");
  assert(isDefined(params.squadmemberindex), "<dev string:x7f4>");
  assert(isDefined(params.count), "<dev string:x83f>");
  setomnvar("ui_ztron_score_multix_" + params.squadmemberindex, params.count);
}

function function_62fb0213ded4c790(params) {
  assert(params, "<dev string:x87f>");
  assert(isDefined(params.squadmemberindex), "<dev string:x8c1>");
  assert(isDefined(params.count), "<dev string:x914>");
  setomnvar("ui_ztron_score_multix_progress_" + params.squadmemberindex, params.count);
}

function private function_1df027349cb7e08f() {
  level callback::add(#"hash_400f60cbd2e2cb11", &function_690da4cc46cb881f);
}

function private function_690da4cc46cb881f(params) {
  assert(params, "<dev string:x95c>");
  assert(isDefined(params.squadmemberindex), "<dev string:x991>");
  assert(isDefined(params.var_51e3426ba05df110), "<dev string:x9d7>");
  assert(isDefined(params.var_18fa818f9cc3998f), "<dev string:xa15>");
  setomnvar("ui_ztron_weapon_lv_" + params.squadmemberindex, int(params.var_51e3426ba05df110));
  setomnvar("ui_ztron_weapon_pi_" + params.squadmemberindex, int(params.var_18fa818f9cc3998f));
}

function function_cd73203f57d03da0(params) {
  assert(params, "<dev string:xa5a>");
  assert(isDefined(params.squadmemberindex), "<dev string:xa93>");
  assert(isDefined(params.count), "<dev string:xadd>");
  setomnvar("ui_ztron_lives_count_" + params.squadmemberindex, params.count);
}

function function_134f592b4d4851c1(endtimems) {
  if(level.ztron.var_821569a51a0437ae && !level.ztron.var_7bccdb18d1ded9f2) {
    setomnvar("ui_ztron_count_down_time_ms", 2147483647);
    return;
  }

  setomnvar("ui_ztron_count_down_time_ms", endtimems);
}

function function_f41315c660256627(durationms) {
  endtimems = gettime() + durationms;
  function_134f592b4d4851c1(endtimems);
}

function function_ce7fbecb1ea8d56f() {
  if(level.ztron.var_821569a51a0437ae && !level.ztron.var_7bccdb18d1ded9f2) {
    setomnvar("ui_ztron_count_down_time_ms", 2147483647);
    return;
  }

  setomnvar("ui_ztron_count_down_time_ms", 0);
}

function function_2a3f45a4f0ab93b6(timesec) {
  function_f41315c660256627(timesec * 1000);
}

function function_f6f4dd304ac8569b() {
  function_ce7fbecb1ea8d56f();
}

function function_1f463ca364400259() {
  self notify(#"hash_46901b4e735636d1");
  self endon(#"hash_46901b4e735636d1");
  level endon(#"ztron_game_is_over");
  level waittill(#"hash_c1b1475af2f47aa3");
  level.ztron.var_2d51a400e1397bda = gettime();
  level.ztron.var_c6662bd024bb6e72 = undefined;
  setomnvar("ui_ztron_count_down_time_ms", 2147483647);

  while(!isDefined(level.ztron.var_c6662bd024bb6e72)) {
    var_7e7231dce60fc802 = int(clamp(gettime() - level.ztron.var_2d51a400e1397bda, 0, 10000000));
    setomnvar("ui_ztron_blitz_race_time_s", var_7e7231dce60fc802);
    waitframe();
  }
}

function function_ce37a481d70a78ed() {
  if(!isDefined(level.ztron.var_2d51a400e1397bda)) {
    return;
  }

  level.ztron.var_c6662bd024bb6e72 = int(clamp(gettime() - level.ztron.var_2d51a400e1397bda, 0, 10000000));
  setomnvar("ui_ztron_blitz_race_time_s", level.ztron.var_c6662bd024bb6e72);
  setomnvar("ui_ztron_count_down_time_ms", 0);
}

function function_3579c3e1cfd9f4ba(success = 0) {
  breakdown = spawnStruct();
  breakdown.var_7e7231dce60fc802 = level.ztron.var_c6662bd024bb6e72 ?? 0;
  breakdown.var_555bf8898d04c464 = level.ztron.var_5c68ef607a79b127 ?? 0;
  var_5346d0ac68fab7c1 = namespace_4f98d1d7dc3196d::function_de5c10056990b7da("chronoCollector");
  var_3ffd2f2efd0e00e9 = 40000 + var_5346d0ac68fab7c1 * 5000;
  var_f4357ab18f2b9946 = 1;

  if(level.ztron.var_baa92581d736bcde > 0) {
    var_f4357ab18f2b9946 = level.ztron.var_82d1944280581536 / level.ztron.var_baa92581d736bcde;
  }

  var_f4357ab18f2b9946 = clamp(var_f4357ab18f2b9946, 1, getdvarint(@ "party_maxplayers", 1));
  breakdown.var_a4c8ebfac02e5c3 = int(breakdown.var_555bf8898d04c464 * var_3ffd2f2efd0e00e9 / var_f4357ab18f2b9946);
  breakdown.var_400fd5601ee45aca = 0;
  breakdown.var_6a3e64a6616b0e00 = 0;
  self setclientomnvar("ui_ztron_meta_token_count", 0);
  var_30984e234b94dfac = namespace_4f98d1d7dc3196d::function_929384f55e44537f();
  var_400fd5601ee45aca = self.ztron.meta.tokens ?? 0;
  iprintln("^3Breakdown: allMaxed=" + var_30984e234b94dfac + " tokens=" + var_400fd5601ee45aca);

  if(var_30984e234b94dfac && var_400fd5601ee45aca > 0) {
    breakdown.var_400fd5601ee45aca = var_400fd5601ee45aca;
    breakdown.var_6a3e64a6616b0e00 = var_400fd5601ee45aca * 15000;
    breakdown.var_a4c8ebfac02e5c3 += breakdown.var_6a3e64a6616b0e00;
    self setclientomnvar("ui_ztron_meta_token_count", var_400fd5601ee45aca);
    self.ztron.meta.tokens = 0;
    namespace_4f98d1d7dc3196d::function_c2b0649474e1e376();
    iprintln("^2Breakdown: converted " + var_400fd5601ee45aca + " tokens to " + breakdown.var_6a3e64a6616b0e00 + "ms");
  }

  breakdown.lives = namespace_bb872699c4855b6e::function_4f2852a8848fa4ce();
  breakdown.bombs = namespace_a6a7fe92789f4ad9::function_d99937c243f5f1d6();
  breakdown.var_59f1f1595961cbe = namespace_33e886a9a5b55137::function_a4ca73e22464e330();
  breakdown.var_c79dd4a4f76a303 = 0;

  if(isDefined(self.ztron) && isDefined(self.ztron.score)) {
    breakdown.var_c79dd4a4f76a303 = int(self.ztron.score.points / 10000);
  }

  breakdown.var_5e94ad8f8f707a52 = breakdown.lives * 20000;
  breakdown.var_706fe7d2dc428b6c = breakdown.bombs * 12000;
  breakdown.var_f67fd7b25b10507d = breakdown.var_59f1f1595961cbe * 7500;
  breakdown.var_6c666286214fa16b = breakdown.var_c79dd4a4f76a303 * 500;
  breakdown.var_9e1b039eb653064f = self.ztron.var_821569a51a0437ae.var_9e1b039eb653064f ?? 0;
  breakdown.var_bb5d405632cf9df8 = self.ztron.var_821569a51a0437ae.var_bb5d405632cf9df8 ?? 0;
  breakdown.var_c1602c8627eaecf8 = self.ztron.var_821569a51a0437ae.var_c1602c8627eaecf8 ?? 0;
  breakdown.var_f46ce1edc06a1312 = self.ztron.var_821569a51a0437ae.var_f46ce1edc06a1312 ?? 0;
  var_1a397ba01e827061 = namespace_4f98d1d7dc3196d::function_de5c10056990b7da("timeThief");
  var_d186fca5e3702a81 = 1 + 0.1 * var_1a397ba01e827061;
  breakdown.var_63b850cd1542822f = int(breakdown.var_9e1b039eb653064f * 25 * var_d186fca5e3702a81);
  breakdown.var_50a5be0ba51746c6 = int(breakdown.var_bb5d405632cf9df8 * 500 * var_d186fca5e3702a81);
  breakdown.var_c683cbbeb0718bc6 = int(breakdown.var_c1602c8627eaecf8 * 5000 * var_d186fca5e3702a81);
  breakdown.var_16a93834edecd7c8 = int(breakdown.var_f46ce1edc06a1312 * 20000 * var_d186fca5e3702a81);
  breakdown.var_67c9cb7aae4c59c9 = breakdown.var_63b850cd1542822f + breakdown.var_50a5be0ba51746c6 + breakdown.var_c683cbbeb0718bc6 + breakdown.var_16a93834edecd7c8;
  breakdown.var_fb79a014a10a91af = breakdown.var_a4c8ebfac02e5c3 + breakdown.var_5e94ad8f8f707a52 + breakdown.var_706fe7d2dc428b6c + breakdown.var_f67fd7b25b10507d + breakdown.var_6c666286214fa16b + breakdown.var_67c9cb7aae4c59c9;
  breakdown.var_30e0e22993cf04e7 = breakdown.var_7e7231dce60fc802 - breakdown.var_fb79a014a10a91af;

  if(breakdown.var_30e0e22993cf04e7 < 0) {
    breakdown.var_30e0e22993cf04e7 = 0;
  }

  breakdown.success = success;
  self.ztron.var_821569a51a0437ae.breakdown = breakdown;
  return breakdown;
}

function function_7716b71d0d232366() {
  if(scripted_widgets::is_active("ztron_blitz_breakdown")) {
    return;
  }

  function_ed63f265289260bb();
  setomnvar("ui_ztron_remaining_enemy_count", 0);
  setomnvar("ui_ztron_blitz_escape_dur_s", 0);
  setomnvar("ui_ztron_blitz_pip_state", 0);
  self setclientomnvar("ui_ztron_blitz_meta_hint", 0);
  widget_struct = spawnStruct();
  widget_struct.remove_on_death = 1;
  scripted_widgets::create("ztron_blitz_breakdown", "scripted_widget_ztron_blitz_breakdown", widget_struct);
  breakdown = self.ztron.var_821569a51a0437ae.breakdown;
  fields = [];
  fields["elapsed_ms"] = breakdown.var_7e7231dce60fc802;
  fields["timepieces_count"] = breakdown.var_555bf8898d04c464;
  fields["timepieces_deduct_ms"] = breakdown.var_a4c8ebfac02e5c3;
  fields["lives_count"] = breakdown.lives;
  fields["lives_deduct_ms"] = breakdown.var_5e94ad8f8f707a52;
  fields["bombs_count"] = breakdown.bombs;
  fields["bombs_deduct_ms"] = breakdown.var_706fe7d2dc428b6c;
  fields["boosts_count"] = breakdown.var_59f1f1595961cbe;
  fields["boosts_deduct_ms"] = breakdown.var_f67fd7b25b10507d;
  fields["score_count"] = breakdown.var_c79dd4a4f76a303;
  fields["score_deduct_ms"] = breakdown.var_6c666286214fa16b;
  fields["otk_total_deduct_ms"] = breakdown.var_67c9cb7aae4c59c9;
  fields["otk_basic_count"] = breakdown.var_9e1b039eb653064f;
  fields["otk_basic_deduct_ms"] = breakdown.var_63b850cd1542822f;
  fields["otk_special_count"] = breakdown.var_bb5d405632cf9df8;
  fields["otk_special_deduct_ms"] = breakdown.var_50a5be0ba51746c6;
  fields["otk_elite_count"] = breakdown.var_c1602c8627eaecf8;
  fields["otk_elite_deduct_ms"] = breakdown.var_c683cbbeb0718bc6;
  fields["otk_boss_count"] = breakdown.var_f46ce1edc06a1312;
  fields["otk_boss_deduct_ms"] = breakdown.var_16a93834edecd7c8;
  fields["final_time_ms"] = breakdown.var_30e0e22993cf04e7;
  fields["line_delay_ms"] = 500;
  scripted_widgets::function_dd7a63eea5bde0dc("ztron_blitz_breakdown", fields, 1);
}

function function_ccc4f097446d1043() {
  if(scripted_widgets::is_active("ztron_blitz_breakdown")) {
    self notify(#"hash_343fde5c43955f6f");
    scripted_widgets::destroy("ztron_blitz_breakdown");
  }
}

function function_545666b11d318ade(force = 0) {
  if(getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    force = 2;
  }

  self.ztron.var_6cfa99f2d797699d = force == 2;
  self setclientomnvar("ui_ztron_gobblegum_force_display", force);
}

function function_f5177e090dadd8f4(force = 0) {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_545666b11d318ade(force);
    }
  }
}

function function_2bea9afab8148cc7(benable) {
  foreach(player in level.players) {
    player setclientomnvar("ui_ztron_super_enable_to_show", benable);
  }
}

function function_38a72e402dc87ace() {
  function_4460fee577dfadba();
}

function function_3cd1e7679d332da7(var_14d75b25f833a4ab) {
  if(!self.ztron) {
    return;
  }

  self.ztron.var_bca1a69030befaca = var_14d75b25f833a4ab;
  function_4460fee577dfadba();
}

function private function_4460fee577dfadba() {
  var_3c3145d3b1998e96 = function_7b13c7490db090e4();
  armorvalue = function_f085f654457d1feb();
  function_c103cc825a3a036f(self.sessionuimemberindex, var_3c3145d3b1998e96, armorvalue);
}

function private function_7b13c7490db090e4() {
  assert(isDefined(self), "<dev string:xb1c>");
  assert(isDefined(self.ztron), "<dev string:xb51>");

  if(self.ztron.var_bca1a69030befaca) {
    return false;
  }

  return function_f085f654457d1feb() > 0;
}

function private function_f085f654457d1feb() {
  assert(isDefined(self), "<dev string:xb1c>");
  assert(isDefined(self.ztron), "<dev string:xb51>");
  return self.ztron.var_6fe8ea86c8758aec ?? 0;
}

function private function_c103cc825a3a036f(sessionuimemberindex, var_3c3145d3b1998e96, armorvalue) {
  assert(isDefined(sessionuimemberindex), "<dev string:xb92>");
  assert(isDefined(var_3c3145d3b1998e96), "<dev string:xbda>");
  assert(isDefined(armorvalue), "<dev string:xc19>");
  assert(armorvalue <= 3, "<dev string:xc57>" + armorvalue + "<dev string:xc97>" + 3);
  var_39b714439b8aac38 = "ui_ztron_armor_" + sessionuimemberindex;
  omnvarvalue = 0;
  omnvarvalue += (var_3c3145d3b1998e96 ? 1 : 0) << 0;
  omnvarvalue += armorvalue << 1;
  setomnvar(var_39b714439b8aac38, omnvarvalue);
}

function function_c0e9929809a7d942() {
  assert(isDefined(self.sessionuimemberindex), "<dev string:xca0>");
  var_140349963ca4f7b5 = getomnvar("ui_ztron_should_show_plunder_" + self.sessionuimemberindex);
  return var_140349963ca4f7b5;
}

function function_f7e6c4641e827bf8(var_9afd627d9ef8ae21, timeout) {
  if(level.ztron.var_95d8c7a469393957) {
    return;
  }

  assert(isDefined(self.sessionuimemberindex), "<dev string:xca0>");
  setomnvar("ui_ztron_should_show_plunder_" + self.sessionuimemberindex, var_9afd627d9ef8ae21 ? 1 : 0);

  if(isDefined(timeout)) {
    thread function_6d5c61978de2c559(timeout);
  }
}

function function_6d5c61978de2c559(timeout) {
  self endon(#"disconnect");
  wait timeout;
  setomnvar("ui_ztron_should_show_plunder_" + self.sessionuimemberindex, 0);
}

function private function_6935dfeec4b455db() {
  var_58e2ce5444dc29de = getscriptbundle(%"hash_53b91298f9d931fe");
  assert(var_58e2ce5444dc29de, "<dev string:xcde>");
  var_7b20ce98eb20604b = var_58e2ce5444dc29de.var_f769f7791d1dc1d;
  level.ztron.var_17ef28c21a544a65.var_847e8710e6cf7a14 = [];
  var_c1040049794b3d60 = var_7b20ce98eb20604b.size;

  for(i = 0; i < var_c1040049794b3d60; i++) {
    entrystruct = var_7b20ce98eb20604b[i];
    level.ztron.var_17ef28c21a544a65.var_847e8710e6cf7a14[entrystruct.var_5a5f787591779ad1] = entrystruct;
    entrystruct.var_b0e22dbfdf596bb3 = i + 1;
  }

  level callback::add(#"player_connect", &function_59a833ed495ffdb4);
}

function private function_59a833ed495ffdb4(params) {
  function_13e6f3cff9f6c2bb(function_63994aadb805dfac());
}

function function_13e6f3cff9f6c2bb(var_bd3057133eaa4a01) {
  assert(isxhash(var_bd3057133eaa4a01), "<dev string:xd19>");
  assert(isDefined(level.ztron.var_17ef28c21a544a65.var_847e8710e6cf7a14), "<dev string:xd69>");
  entry = level.ztron.var_17ef28c21a544a65.var_847e8710e6cf7a14[var_bd3057133eaa4a01];

  if(!entry) {
    assertmsg("<dev string:xdab>" + getxhashsourcename(var_bd3057133eaa4a01) + "<dev string:xe01>");
    return;
  }

  self setclientomnvar("ui_ztron_keybinding_ref", entry.var_b0e22dbfdf596bb3);
}

function function_47fba147a5ea5291(var_bd3057133eaa4a01) {
  assert(var_bd3057133eaa4a01, "<dev string:xe03>");
  assert(level.ztron.var_17ef28c21a544a65.var_847e8710e6cf7a14, "<dev string:xe4c>");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_13e6f3cff9f6c2bb(var_bd3057133eaa4a01);
    }
  }
}

function function_f07e07779189a689(var_bd3057133eaa4a01 = function_63994aadb805dfac()) {
  function_47fba147a5ea5291(var_bd3057133eaa4a01);
}

function function_d3d5fb2ecccb6e13(var_bd3057133eaa4a01 = function_63994aadb805dfac()) {
  function_13e6f3cff9f6c2bb(var_bd3057133eaa4a01);
}

function private function_63994aadb805dfac() {
  if(level.ztron.var_95d8c7a469393957) {
    var_40d9a5eddcaf51ac = getdvarint(@ "hash_12202845e7a09a61", 0) == 1 ? #"hash_136d749507edd4cb" : #"arena_hardcore";
  } else {
    var_40d9a5eddcaf51ac = getdvarint(@ "hash_12202845e7a09a61", 0) == 1 ? #"arena_fps" : #"arena";
  }

  return var_40d9a5eddcaf51ac;
}

function function_767b331f1efd12c9(var_432837c73cc5752) {
  function_c970ade722a495c3(namespace_296243f309bcb5e7::function_cde77f9397691a61(var_432837c73cc5752), "racing_description");
}

function function_96897bdfbaa6298b() {
  function_70f07b9fc0432f17(2);
  function_37aad40e39a9fdfe("racing_count_down");
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_tick");
  wait 1;
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_tick");
  wait 1;
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_tick");
  wait 1;
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_go");
}

function function_d03865600d43ade() {
  function_70f07b9fc0432f17(3);
  function_37aad40e39a9fdfe("racing_start");
}

function function_4f292e068db3b5ab() {
  function_70f07b9fc0432f17(1);
  function_f5177e090dadd8f4(2);
}

function function_44e8216813f94f57() {
  function_70f07b9fc0432f17(0);
  function_f5177e090dadd8f4(0);
}

function function_f262d9b2b1d0c583(var_6d08661398e196fc) {
  assert(isDefined(self.sessionuimemberindex), "<dev string:xe92>");
  assert(isint(var_6d08661398e196fc), "<dev string:xed8>");
  assert(var_6d08661398e196fc <= 999, "<dev string:xf0e>" + 999);
  var_6d08661398e196fc = int(min(var_6d08661398e196fc, 999));
  setomnvar("ui_ztron_racing_remain_laps_" + function_aad29328502ffe83(self.sessionuimemberindex), var_6d08661398e196fc);
}

function function_30b8cab14b533909(var_b7d167f2f8b15b2) {
  assert(isDefined(self.sessionuimemberindex), "<dev string:xf5d>");
  assert(isint(var_b7d167f2f8b15b2), "<dev string:xfa3>");
  assert(var_b7d167f2f8b15b2 <= 999, "<dev string:xfdc>" + 999);
  var_b7d167f2f8b15b2 = int(min(var_b7d167f2f8b15b2, 999));
  setomnvar("ui_ztron_racing_own_boosters_count_" + function_aad29328502ffe83(self.sessionuimemberindex), var_b7d167f2f8b15b2);
}

function function_3ff205a35de1fb9d(var_2e5a57420e76ff22) {
  assert(isDefined(self.sessionuimemberindex), "<dev string:x102e>");
  assert(isint(var_2e5a57420e76ff22), "<dev string:x1074>");
  assert(var_2e5a57420e76ff22 <= 999, "<dev string:x10aa>" + 999);
  var_2e5a57420e76ff22 = int(min(var_2e5a57420e76ff22, 999));
  setomnvar("ui_ztron_racing_kills_" + function_aad29328502ffe83(self.sessionuimemberindex), var_2e5a57420e76ff22);
}

function function_2c4a59567887a7dc(gemsCount) {
  assert(isDefined(self.sessionuimemberindex), "<dev string:x10f9>");
  assert(isint(gemsCount), "<dev string:x113e>");
  assert(gemsCount <= 999, "<dev string:x1172>" + 999);
  gemsCount = int(min(gemsCount, 999));
  setomnvar("ui_ztron_racing_gems_" + function_aad29328502ffe83(self.sessionuimemberindex), gemsCount);
}

function function_55784a0916b0cb86(endtimems, var_b468a0506bca16b0 = 0) {
  assert(isint(endtimems), "<dev string:x11bf>");
  assert(isint(var_b468a0506bca16b0), "<dev string:x11ee>");
  assert(endtimems <= 134217727, "<dev string:x121c>" + 134217727);
  assert(var_b468a0506bca16b0 <= 31, "<dev string:x1264>" + 31);
  var_eab458606cf2dc03 = (var_b468a0506bca16b0 << 0) + (endtimems << 5);
  setomnvar("ui_ztron_racing_time_bits", var_eab458606cf2dc03);
}

function function_6447749c19d2e5ac(var_a9fd009c96fde6fc) {
  assert(isDefined(var_a9fd009c96fde6fc), "<dev string:x12ab>");
  assert(isint(var_a9fd009c96fde6fc.var_c19085b8da352d56), "<dev string:x12ed>");
  assert(isint(var_a9fd009c96fde6fc.var_b91cda526e6e2023), "<dev string:x1340>");
  assert(isint(var_a9fd009c96fde6fc.var_6f328661d639ec04), "<dev string:x1396>");
  var_5b75580e29aea71e = 0;
  var_5b75580e29aea71e += var_a9fd009c96fde6fc.var_c19085b8da352d56 << 0;
  var_5b75580e29aea71e += var_a9fd009c96fde6fc.var_b91cda526e6e2023 << 4;
  var_5b75580e29aea71e += var_a9fd009c96fde6fc.var_6f328661d639ec04 << 14;
  setomnvar("ui_ztron_racing_init_data_bits", var_5b75580e29aea71e);
}

function function_16f36d279c740aa(winner) {
  squadindex = 0;

  if(isDefined(winner)) {
    squadindex = winner.sessionuimemberindex + 1;
  } else {
    assertmsg("<dev string:x13f2>");
  }

  function_37aad40e39a9fdfe("racing_winner", squadindex);
}

function function_9e17b295214b44f6() {
  function_70f07b9fc0432f17(4);
}

function private function_70f07b9fc0432f17(var_c95efbc0576b6155) {
  function_aa5210c266fb86f5(var_c95efbc0576b6155);
  setomnvar("ui_ztron_racing_stage", var_c95efbc0576b6155);
}

function function_8a888030d7860092(var_e30b725e5a8dbd21) {
  setomnvar("ui_ztron_force_display_minimap", var_e30b725e5a8dbd21);
}

function private function_aa5210c266fb86f5(var_c95efbc0576b6155) {
  if(!isDefined(var_c95efbc0576b6155)) {
    assertmsg("<dev string:x1421>");
    return 0;
  }

  switch (var_c95efbc0576b6155) {
    case 0:
    case 1:
    case 2:
    case 3:
    case 4:
      println("<dev string:x1459>" + var_c95efbc0576b6155);
      return 1;
    default:
      assertmsg("<dev string:x145e>" + var_c95efbc0576b6155 + "<dev string:x1489>");
      return 0;
  }
}

function function_477495be638928c3() {
  for(i = 0; i < 4; i++) {
    setomnvar("ui_ztron_side_heli_health_" + i, -1);
    setomnvar("ui_ztron_side_heli_fuel_percentage_" + i, 0);
  }
}

function function_a4f9663d5b871640() {
  if(isDefined(self.sessionuimemberindex)) {
    setomnvar("ui_ztron_side_heli_health_" + self.sessionuimemberindex, -1);
    setomnvar("ui_ztron_side_heli_fuel_percentage_" + self.sessionuimemberindex, 0);
  }
}

function function_ba4ed5d9b5ec4bae() {
  if(isDefined(self.sessionuimemberindex)) {
    vehicle = self.ztron.vehicle;
    setomnvar("ui_ztron_side_heli_health_" + self.sessionuimemberindex, vehicle.health ?? -1);
  }
}

function function_76bcd958c9d09b8c() {
  if(isDefined(self.sessionuimemberindex)) {
    vehicle = self.ztron.vehicle;
    percent = 0;

    if(vehicle.maxfuel > 0 && vehicle.fuel >= 0) {
      percent = clamp(vehicle.fuel / vehicle.maxfuel, 0, 1);
    }

    setomnvar("ui_ztron_side_heli_fuel_percentage_" + self.sessionuimemberindex, percent);
  }
}

function function_835bf4fbcc8fb1a3(var_c1abfd3a2e052507, var_f79921e04efb033 = 0) {
  assert(isint(var_c1abfd3a2e052507), "<dev string:x1499>");
  assert(isint(var_f79921e04efb033), "<dev string:x14db>");
  assert(var_f79921e04efb033 <= 31, "<dev string:x151c>" + 31 + "<dev string:x1551>" + "<dev string:x159a>");
  bits = 0;

  if(var_f79921e04efb033 > 0) {
    bits += var_f79921e04efb033 << 0;
  }

  bits += var_c1abfd3a2e052507 << 5;
  setomnvar("ui_ztron_slayer_end_time_bits", bits);
}

function function_e43f76fd8ed80050(var_72eb9bb9dd9d7a86) {
  function_37aad40e39a9fdfe(var_72eb9bb9dd9d7a86 ? "slayer_victory" : "slayer_lost");
}

function function_b0e9b66c0b941d65(bossname) {
  function_f0b6e8c0ec2f6c2d("<dev string:x15b8>", bossname, 1);
}

function function_b44e50728d85a55f() {
  setomnvar("ui_ztron_slayer_treasure_bits", 0);
}

function function_415162ed1c0ab5a5(var_ea502ccf9cba2996, var_d449bffd276da80d) {
  assert(isint(var_ea502ccf9cba2996), "<dev string:x15d3>");
  assert(isint(var_d449bffd276da80d), "<dev string:x1618>");
  assert(var_d449bffd276da80d > 0, "<dev string:x1659>");

  if(var_d449bffd276da80d <= 0) {
    return;
  }

  bits = 0;
  bits += 1;
  var_91c84c9c1df78ba9 = minint(int(var_ea502ccf9cba2996 / var_d449bffd276da80d * 1000), 1000);
  bits += var_91c84c9c1df78ba9 << 1;
  setomnvar("ui_ztron_slayer_treasure_bits", bits);
}

function function_5c155905dff981cc(var_cc1db5713803951) {
  assert(isint(var_cc1db5713803951), "<dev string:x1695>");
  setomnvar("ui_ztron_slayer_wave_number", var_cc1db5713803951);
}

function function_21c2c21ccce1057d(endtimems) {
  setomnvar("ui_ztron_slayer_store_count_down", endtimems);
}

function function_5307e621c8b48b6c() {
  setomnvar("ui_ztron_slayer_store_count_down", 0);
}

function function_df7c17144068ff35(flag) {
  setomnvar("ui_ztron_store_alert", flag);
}

function function_b3cd3901851be921(livescount) {
  assert(isint(livescount), "<dev string:x16d5>");
  assert(function_b3e8608039ca6bf9(livescount, 0, 7), "<dev string:x16f4>" + 0 + "<dev string:x1710>" + 7 + "<dev string:xe01>");
  setomnvar("ui_ztron_slayer_team_lives", livescount);
}

function private function_be161c45a2d650a8() {
  level.ztron.var_17ef28c21a544a65.var_e046c442c54ef47 = [];
  bundles = getscriptbundlenames(#"hash_a177b54447dcc15f");

  foreach(bundlename in bundles) {
    bundle = getscriptbundle(bundlename);

    if(!isDefined(bundle.var_6981107be48ef427)) {
      continue;
    }

    var_91fc77eda3e565d6 = [];

    foreach(index, var_2214a7dd1cacc91e in bundle.var_6981107be48ef427) {
      var_2214a7dd1cacc91e.var_8984274053f994b1 = index + 1;
      var_91fc77eda3e565d6[var_2214a7dd1cacc91e.scriptref] = var_2214a7dd1cacc91e;
    }

    level.ztron.var_17ef28c21a544a65.var_e046c442c54ef47[bundlename] = var_91fc77eda3e565d6;
  }
}

function function_fc76def703d56598(bundlename, var_73ada3f7fdcbef2b) {
  assert(level.ztron.var_17ef28c21a544a65, "<dev string:x1713>");
  assert(level.ztron.var_17ef28c21a544a65.var_e046c442c54ef47, "<dev string:x1744>");
  assert(bundlename, "<dev string:x1775>");
  assert(var_73ada3f7fdcbef2b, "<dev string:x17a0>");
  bundlename = isstring(bundlename) ? getxhash(bundlename) : bundlename;
  var_73ada3f7fdcbef2b = isstring(var_73ada3f7fdcbef2b) ? getxhash(var_73ada3f7fdcbef2b) : var_73ada3f7fdcbef2b;
  var_f4d9f3d643b780a3 = level.ztron.var_17ef28c21a544a65.var_e046c442c54ef47[bundlename];
  assert(var_f4d9f3d643b780a3, "<dev string:x17c8>" + getxhashsourcename(bundlename) + "<dev string:x544>");
  var_2214a7dd1cacc91e = var_f4d9f3d643b780a3[var_73ada3f7fdcbef2b];
  assert(var_2214a7dd1cacc91e, "<dev string:x17ea>" + getxhashsourcename(var_73ada3f7fdcbef2b) + "<dev string:x180c>" + getxhashsourcename(bundlename) + "<dev string:x544>");
  return var_2214a7dd1cacc91e.var_8984274053f994b1;
}

function function_1f8c50793b1b92a7() {
  function_f5177e090dadd8f4(2);
  setomnvarforallclients("ui_ztron_disable_scoreboard", 1);
  setomnvar("ui_ztron_should_show_overworld", 1);

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::function_bc948fc39bbbb4bc(1, "ztron_overworld");
  }
}

function function_b459bf478e9a18c0() {
  setomnvar("ui_ztron_should_show_overworld", 0);

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::function_bc948fc39bbbb4bc(0, "ztron_overworld");
  }

  function_f5177e090dadd8f4(0);
  setomnvarforallclients("ui_ztron_disable_scoreboard", 0);
}

function function_aad29328502ffe83(sessionuimemberindex) {
  return sessionuimemberindex + 1;
}

function function_b3e8608039ca6bf9(number, min, max) {
  return number >= min && number <= max;
}

function function_e871c2190f0db007(var_7e0d24a9bb7c209a, loop, soundevent = undefined, var_41ebcbc1776b7ed1 = 0) {
  foreach(player in level.players) {
    player function_7fc64650d9716884(var_7e0d24a9bb7c209a, loop, soundevent, var_41ebcbc1776b7ed1);
  }
}

function function_bddb5fe817c432f1() {
  foreach(player in level.players) {
    player function_54f9628bde9b896();
  }
}

function function_7fc64650d9716884(var_7e0d24a9bb7c209a, loop, soundevent = undefined, var_41ebcbc1776b7ed1 = 0) {
  if(!isDefined(var_7e0d24a9bb7c209a)) {
    return;
  }

  self setclientomnvar("ui_ztron_disable_scoreboard", 1);
  function_545666b11d318ade(2);
  zm_utility::function_bc948fc39bbbb4bc(1, "ztron_movie_fade");

  if(var_41ebcbc1776b7ed1) {
    self setclientomnvar("ui_zm_bink_overlay_state", 2);
  } else {
    self setclientomnvar("ui_zm_bink_overlay_state", 1);
  }

  if(loop) {
    self function_73788e9f76af4fad(var_7e0d24a9bb7c209a, 1);
  } else {
    self playcinematicforplayer(var_7e0d24a9bb7c209a, 1);
  }

  if(isDefined(soundevent)) {
    self playsoundevent(soundevent);
  }
}

function function_54f9628bde9b896() {
  self stopcinematicforplayer(1, 1);
  self setclientomnvar("ui_zm_bink_overlay_state", 0);
  self setclientomnvar("ui_ztron_disable_scoreboard", 0);
  zm_utility::function_bc948fc39bbbb4bc(0, "ztron_movie_fade");
  function_545666b11d318ade(0);
}

function function_464c14312837a513() {
  setomnvar("ui_ztron_selected_branch_count", 0);
  setomnvar("ui_ztron_selected_branch", namespace_52aba2f352ef9408::function_34cfaede9c9a96ef());
  waitframe();
  setomnvar("ui_ztron_selected_branch_count", namespace_52aba2f352ef9408::function_d0cfe1c172136d8a());
}

function function_747abd5a8ffb630e(bundlename) {
  var_27a1c8d9b799d398 = getscriptbundle(bundlename);
  assert(var_27a1c8d9b799d398, "<dev string:x181c>");
  var_baa7c9291067a04f = var_27a1c8d9b799d398.tipslist;
  var_c1040049794b3d60 = var_baa7c9291067a04f.size;

  for(i = 0; i < var_c1040049794b3d60; i++) {
    var_2df3e903c8a3a37 = var_baa7c9291067a04f[i];
    var_2df3e903c8a3a37.var_8984274053f994b1 = i + 1;
    level.ztron.var_17ef28c21a544a65.var_a0d6ae666a1ed24c[var_2df3e903c8a3a37.ref] = var_2df3e903c8a3a37;
  }
}

function function_9a11cae4bd0c8dbb() {
  level.ztron.var_17ef28c21a544a65.var_a0d6ae666a1ed24c = [];
  function_747abd5a8ffb630e(%"hash_202de6dc77abf9b1");

  if(getdvarint(@ "hash_a673ff22938fd83c", 0) == 1) {
    function_747abd5a8ffb630e(%"hash_3cb409a42cda73c1");
  }
}

function private function_3fbff69381657d4(var_8999fa42061744c7) {
  assert(isxhash(var_8999fa42061744c7), "<dev string:x1846>");
  var_95f29427e415f718 = level.ztron.var_17ef28c21a544a65.var_a0d6ae666a1ed24c[var_8999fa42061744c7];
  assert(isDefined(var_95f29427e415f718), "<dev string:x1876>" + getxhashsourcename(var_8999fa42061744c7));
  var_b3d189c6337ac2a3 = var_95f29427e415f718.var_8984274053f994b1;
  return var_b3d189c6337ac2a3;
}

function function_5f0c791ad5b0768a(var_1e8a2c14dce03e29) {
  assert(var_1e8a2c14dce03e29, "<dev string:x18aa>");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player thread function_fa8cb9aab9b2f1ef(var_1e8a2c14dce03e29);
    }
  }
}

function function_50d443b158550ecd(tipref) {
  self notify(#"hash_328d3a4330363b83");
  self endon(#"hash_328d3a4330363b83");

  if(!isDefined(level.ztron.var_549d6ef4c8626f7b)) {
    level.ztron.var_549d6ef4c8626f7b = [];
  }

  level.ztron.var_549d6ef4c8626f7b[level.ztron.var_549d6ef4c8626f7b.size] = tipref;
}

function function_5c32841a472fb828() {
  self notify(#"hash_21c66b1760659fe5");
  self endon(#"hash_21c66b1760659fe5");
  level endon(#"ztron_game_is_over");

  while(level.ztron.var_549d6ef4c8626f7b.size) {
    tipref = level.ztron.var_549d6ef4c8626f7b[0];
    level.ztron.var_549d6ef4c8626f7b[0] = undefined;
    function_cdc669dbc8ea2101(level.ztron.var_549d6ef4c8626f7b);
    level thread function_5f0c791ad5b0768a(tipref);
    wait 0.65;
  }
}

function private function_29c21e1faf71de6e(var_73ada3f7fdcbef2b) {
  var_3cffd94ebecd1133 = function_3fbff69381657d4(var_73ada3f7fdcbef2b);

  if(!isDefined(var_3cffd94ebecd1133)) {
    return 0;
  }

  var_da2d39ec3e03f885 = self getclientomnvar("ui_ztron_tips_bits");
  var_444830535c8fa86b = int(mod(mod(var_da2d39ec3e03f885, 10) + 1, 10));
  value = 0;
  value = var_3cffd94ebecd1133 * 10 + var_444830535c8fa86b;
  return value;
}

function function_fa8cb9aab9b2f1ef(var_1e8a2c14dce03e29) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  var_73ada3f7fdcbef2b = isstring(var_1e8a2c14dce03e29) ? getxhash(var_1e8a2c14dce03e29) : var_1e8a2c14dce03e29;
  omnvarvalue = function_29c21e1faf71de6e(var_73ada3f7fdcbef2b);
  self setclientomnvar("ui_ztron_tips_bits", omnvarvalue);
}

function function_901bb77b1e0ac87a(itemindex) {
  if(self.ztron.var_293457251497a573) {
    return;
  }

  assert(gettime() <= self.ztron.var_ea3cdf2bb86080e8);
  var_441ef10dd4256aee = undefined;

  foreach(item in self.ztron.var_1273ec6eee47c2) {
    if(item.globalindex == itemindex) {
      var_441ef10dd4256aee = item;
      break;
    }
  }

  if(var_441ef10dd4256aee) {
    handled = namespace_8ab6993a2b4bab2::function_3a560377b08e2c42(var_441ef10dd4256aee.itemref);

    if(!handled) {
      handled = namespace_8ab6993a2b4bab2::function_42606f145c609140(var_441ef10dd4256aee.itemref);
    }

    self.ztron.var_a29e0ac675549772 = var_441ef10dd4256aee;
    self.ztron.var_1273ec6eee47c2 = undefined;
    self notify(#"ztron_fate_upgrade_item_chosen");
    playFX(utility::getfx("slayer_store_reward_impact"), self.origin);
  }
}

function function_870efd04e2df9aab() {
  if(self.ztron.var_1273ec6eee47c2 && self.ztron.var_1273ec6eee47c2.size > 0) {
    var_335dd2a900ad43ab = utility::array_random(self.ztron.var_1273ec6eee47c2);
    handled = namespace_8ab6993a2b4bab2::function_3a560377b08e2c42(var_335dd2a900ad43ab.itemref);

    if(!handled) {
      handled = namespace_8ab6993a2b4bab2::function_42606f145c609140(var_335dd2a900ad43ab.itemref);
    }

    playFX(utility::getfx("slayer_store_reward_impact"), self.origin);
  }

  self.ztron.var_ea3cdf2bb86080e8 = gettime();
  self.ztron.var_1273ec6eee47c2 = undefined;
}

function private function_3674af9ad8a86f4f(params, start_time, endons) {
  widget_struct = spawnStruct();
  widget_struct.remove_on_death = 1;
  scripted_widgets::create(params.ref, params.widget_type, widget_struct);

  if(isDefined(params.param)) {
    scripted_widgets::function_93b2788e05115648(params.ref, params.param);
  }

  var_f2b9a806f67fa912 = 255;
  fields = [];
  keys = ["fate_upgrade_index_1", "fate_upgrade_index_2", "fate_upgrade_index_3"];

  for(i = 0; i < keys.size; i++) {
    key = keys[i];
    var_d2bd9026638333a = params.var_2fa18946cd98c98b[i];
    fields[key] = var_d2bd9026638333a ? var_d2bd9026638333a.globalindex : var_f2b9a806f67fa912;
  }

  if(params.duration) {
    fields["fate_upgrade_duration"] = params.duration;
  }

  scripted_widgets::function_dd7a63eea5bde0dc(params.ref, fields, 1);
  self.ztron.var_ea3cdf2bb86080e8 = gettime() + params.duration * 1000;
  self.ztron.var_1273ec6eee47c2 = params.var_2fa18946cd98c98b;
  ui::lui_registercallback("ztron_store_purchase", &function_901bb77b1e0ac87a);
}

function private function_a8c612553787f70b(params, start_time, var_fe902fd1ef1785b4) {
  if(var_fe902fd1ef1785b4) {
    return false;
  }

  if(self.ztron.var_293457251497a573) {
    return false;
  }

  if(!isDefined(self.ztron.var_1273ec6eee47c2)) {
    return true;
  }

  return !scripted_widgets::is_active(params.ref);
}

function private function_822422302851d29e(params) {
  foreach(player in level.players) {
    if(player scripted_widgets::is_active(params.ref)) {
      return;
    }
  }

  ui::function_c2505ff7b7fc55a4("ztron_store_purchase", &function_901bb77b1e0ac87a);
  level notify(#"ztron_fate_upgrade_choices_finished");
}

function private function_faa46729b5651cb3(params, start_time) {
  function_870efd04e2df9aab();
  function_f6f4dd304ac8569b();
  scripted_widgets::destroy(params.ref);
  function_822422302851d29e(params);
}

function private function_4deb3a329576fed9(params, start_time) {
  function_870efd04e2df9aab();
  function_f6f4dd304ac8569b();
  scripted_widgets::destroy(params.ref);
  function_822422302851d29e(params);
}

function function_f3f27f759044ef63(var_6e488144472f7af9, duration, lifetime, widget_type) {
  if(!isDefined(var_6e488144472f7af9) || var_6e488144472f7af9.size == 0) {
    return;
  }

  assert(duration > 0 && duration < 256);

  if(!isDefined(params)) {
    params = spawnStruct();
  }

  if(!isDefined(params.ref)) {
    params.ref = "ztron_fate_upgrade";
  }

  if(!isDefined(params.widget_type)) {
    params.widget_type = widget_type ?? "scripted_widget_ztron_fate_upgrade";
  }

  params.var_2fa18946cd98c98b = var_6e488144472f7af9;
  params.duration = duration;

  if(scripted_widgets::is_active(params.ref)) {
    return;
  }

  item = spawnStruct();
  item.init_func = &function_3674af9ad8a86f4f;
  item.break_func = &function_a8c612553787f70b;
  item.interrupt_func = &function_faa46729b5651cb3;
  item.finish_func = &function_4deb3a329576fed9;
  item.func_params = params;
  item.duration = lifetime ?? duration;
  thread queue::function_8b2f4edf07bdea0c(params.ref, item);
}

function function_8fe5f14acd1bb71e() {
  if(!isDefined(params)) {
    params = spawnStruct();
  }

  if(!isDefined(params.ref)) {
    params.ref = "ztron_fate_upgrade";
  }

  scripted_widgets::destroy(params.ref);
}

function private function_dff727b8dcf05b7b(param) {
  var_868a2a6ea40f13cf = ["fleetFeet", "deadshot", "armory", "timeThief", "thickSkin", "chronoCollector", "diseaseInflictor", "scavenger", "secondWind", "masterBlaster"];
  selectedindex = int(param);

  if(selectedindex < 0 || selectedindex >= var_868a2a6ea40f13cf.size) {
    return;
  }

  attribute = var_868a2a6ea40f13cf[selectedindex];
  success = namespace_4f98d1d7dc3196d::function_41e30e89d071b06f(attribute);

  if(success) {
    function_e4c6bb291268e9d5();
    namespace_5dacfe5e65973b06::function_7f458cb3544acb6b();
    self notify(#"hash_9741ab5569a50963");
  }
}

function function_e4c6bb291268e9d5() {
  if(!isDefined(self.ztron) || !isDefined(self.ztron.meta)) {
    return;
  }

  var_868a2a6ea40f13cf = ["fleetFeet", "deadshot", "armory", "timeThief", "thickSkin", "chronoCollector", "diseaseInflictor", "scavenger", "secondWind", "masterBlaster"];
  self setclientomnvar("ui_ztron_meta_token_count", namespace_4f98d1d7dc3196d::function_64f7efe5d5024f66());

  for(i = 0; i < var_868a2a6ea40f13cf.size; i++) {
    self setclientomnvar("ui_ztron_meta_level_" + i, namespace_4f98d1d7dc3196d::function_36f7e718fb0fa424(var_868a2a6ea40f13cf[i]));
  }
}

function private function_a45608c800fc82e5(param) {
  function_e4c6bb291268e9d5();
}

function private function_8bad9acac0039608(param) {}

function function_b4c1134ed6d00708(data) {
  player = data.player;
  var_8f043866645d0c80 = data.var_8f043866645d0c80 ?? 1;
  var_abe37d5e31a6b83e = data.var_abe37d5e31a6b83e ?? 0;
  player setclientomnvar("ui_ztron_meta_token_count", var_abe37d5e31a6b83e);
  player function_e4c6bb291268e9d5();
  player setclientomnvar("ui_ztron_meta_token_toast", 1);
  player thread function_5b87970944a6f167();
  player function_787d89891b886acf("META_SCOREBOARD_HINT", 10, 1);
  player namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("meta_token_awarded_group"));
}

function private function_5b87970944a6f167() {
  self endon(#"disconnect");
  wait 5;
  self setclientomnvar("ui_ztron_meta_token_toast", 0);
}

function function_a9f44f8a92e81c65() {
  if("" == "") {
    return;
  }

  foreach(player in level.players) {
    player setclientomnvar("", 1);
    player thread function_74c05a00afd311fa();
  }
}

function function_1efa96816bcbb6ae() {
  if("" == "") {
    return;
  }

  self setclientomnvar("", 0);
}

function private function_74c05a00afd311fa(delay = 5) {
  self endon(#"disconnect");

  if(delay) {
    wait delay;
  }

  function_1efa96816bcbb6ae();
}

function private function_bc0a9b0ef41264ca() {
  self notify(#"hash_74dafa822b01efbe");
  self endon(#"hash_74dafa822b01efbe");
  level endon(#"ztron_game_is_over");
  function_27d5d0320fc45963();

  while(true) {
    if(!level.var_3b4c897516e86826) {
      wait 1;
      continue;
    }

    foreach(dvar, func in level.var_3b4c897516e86826) {
      if(getDvar(dvar, "<dev string:x18e7>") != "<dev string:x18e7>") {
        [[func]](function_a13e29c5db16fa11(dvar));
        break;
      }
    }

    wait 1;
  }
}

function private function_a13e29c5db16fa11(dvarname) {
  params = getDvar(dvarname, "<dev string:x18e7>");
  setDvar(dvarname, "<dev string:x18e7>");
  return strtok(params, "<dev string:x18e8>");
}

function private function_27d5d0320fc45963() {
  function_b668f827a5fefc62(@ "hash_58ff7b6520c1b3c2", &function_8c7d28e68ad8f775);
  function_b668f827a5fefc62(@ "hash_8063fdf349b7636e", &function_5448ce67d79476aa);
  function_b668f827a5fefc62(@ "hash_1d605b3592dad398", &function_fda3275d06e68745);
  function_b668f827a5fefc62(@ "hash_3a37626ae49b7f66", &function_9a2bb6f29bc1635e);
  function_b668f827a5fefc62(@ "hash_feaf3fe973a4b51", &function_1d0971891db8a2ad);
  function_b668f827a5fefc62(@ "hash_b6b612001d2d9ba0", &function_af461c6db77be60c);
  function_b668f827a5fefc62(@ "hash_2a3242648c995c36", &function_b97557cf4758535d);
  function_b668f827a5fefc62(@ "hash_6e4341bf21e40de1", &function_718a58507357cc21);
  function_b668f827a5fefc62(@ "hash_c6427542ed9835b3", &function_3310bd509de997e2);
  function_b668f827a5fefc62(@ "hash_da4b8e9af3591b4e", &function_712d80b968049c29);
  function_b668f827a5fefc62(@ "hash_798403c5351c0ded", &function_de6849bfb8dc4cc4);
  function_b668f827a5fefc62(@ "hash_17787a34d794329f", &function_c00284148fd3d9db);
  function_b668f827a5fefc62(@ "hash_8a45a7f7aaaf4ed4", &function_dfe2b1c0f09791c3);
  function_b668f827a5fefc62(@ "hash_8ceaaf1a02dd2e32", &function_ae493d204fcdf4c4);
  function_b668f827a5fefc62(@ "hash_4cb024d790400730", &function_dbc3f330ea352070);
  function_b668f827a5fefc62(@ "hash_9749b6bbb3583c35", &function_589e2d493be60784);
  function_b668f827a5fefc62(@ "hash_f9398412c06426db", &function_13877050d4d89143);
  function_b668f827a5fefc62(@ "hash_4168bc87da3f02fc", &function_2bc20c75d490a150);
  function_b668f827a5fefc62(@ "hash_7e56fb416a5090ab", &function_7e47e166bcd30595);
  function_b668f827a5fefc62(@ "hash_ac2287f012909697", &function_90471b772a5d209a);
  function_b668f827a5fefc62(@ "hash_a11d14508c794ee1", &function_6066b12431f616e3);
  function_b668f827a5fefc62(@ "hash_e410b7ff0516ea01", &function_a4292c6b8749e1e9);
  function_b668f827a5fefc62(@ "hash_6142af8c50e44313", &function_64a738ae2941bdc9);
  function_b668f827a5fefc62(@ "hash_28663c8868a659d1", &function_e09be485c4451c68);
  function_b668f827a5fefc62(@ "hash_2916d692e8629a36", &function_933d72bddeaa6392);
  function_b668f827a5fefc62(@ "hash_ce96c3cb47603234", &function_2bea788d87639d5e);
  function_b668f827a5fefc62(@ "hash_b9bd14e152924315", &function_df6f550bc728414f);
  function_b668f827a5fefc62(@ "hash_dd4f3ba9fd051047", &function_594a87e444f4df56);
}

function private function_594a87e444f4df56(tokens) {
  if(tokens.size > 0) {
    foreach(player in level.players) {
      if(int(tokens[0]) == 1 || int(tokens[0]) == 2) {
        var_6e488144472f7af9 = player namespace_8ab6993a2b4bab2::function_2106022388ab40d(int(tokens[0]));
        player function_f3f27f759044ef63(var_6e488144472f7af9, 60);
        continue;
      }

      if(int(tokens[0]) == 3) {
        player function_8fe5f14acd1bb71e();
      }
    }
  }
}

function private function_b668f827a5fefc62(dvarname, func) {
  level.var_3b4c897516e86826 = level.var_3b4c897516e86826 ?? [];
  level.var_3b4c897516e86826[dvarname] = func;
}

function private function_8c7d28e68ad8f775(tokens) {
  promptref = tokens.size >= 1 ? tokens[0] : undefined;
  p1 = tokens.size >= 2 ? tokens[1] : undefined;
  p2 = tokens.size >= 3 ? tokens[2] : undefined;
  p1 = isDefined(p1) ? int(p1) : p1;
  p2 = isDefined(p2) ? int(p2) : p2;
  function_37aad40e39a9fdfe(promptref, p1, p2);
}

function private function_5448ce67d79476aa(tokens) {
  if(tokens.size != 3) {
    iprintln("<dev string:x18ea>");
    return;
  }

  hudindex = int(tokens[0]);
  var_ec5ec035c085ebbf = int(tokens[1]) == 1;
  itemname = tokens[2];

  foreach(player in level.players) {
    if(player.sessionuimemberindex == hudindex) {
      if(var_ec5ec035c085ebbf) {
        fakeitem = spawnStruct();
        item_bundle = getscriptbundle("<dev string:x1973>" + itemname);
        var_34cdd5cda21b2ad1 = item_bundle.scriptable;
        fakeitem.count = 1;
        player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
      } else {
        player thread namespace_a6a7fe92789f4ad9::function_35260497c4cb7b2c();
      }

      break;
    }
  }
}

function private function_fda3275d06e68745(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x1983>");
    return;
  }

  var_f118922d6f1d1e00 = int(tokens[0]);
  livescount = int(tokens[1]);
  function_cd73203f57d03da0({
    #count: livescount, #squadmemberindex: var_f118922d6f1d1e00
  });
}

function private function_9a2bb6f29bc1635e(tokens) {
  if(tokens.size < 2) {
    iprintln("<dev string:x19fe>");
    return;
  }

  entnumber = int(tokens[0]);
  dialogref = tokens[1];
  var_93c482a62804ce3e = tokens.size >= 3 ? int(tokens[2]) == 1 : 0;
  var_525bc80e74cc6950 = tokens.size >= 4 ? int(tokens[3]) == 1 : 1;
  ent = getentbynum(entnumber);

  if(ent) {
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash(dialogref), var_93c482a62804ce3e, var_525bc80e74cc6950);
  }
}

function private function_1d0971891db8a2ad(tokens) {
  if(tokens.size < 2) {
    iprintln("<dev string:x1a64>");
    return;
  }

  entnumber = int(tokens[0]);
  groupref = tokens[1];
  var_93c482a62804ce3e = tokens.size >= 3 ? int(tokens[2]) == 1 : 0;
  var_525bc80e74cc6950 = tokens.size >= 4 ? int(tokens[3]) == 1 : 1;
  ent = getentbynum(entnumber);

  if(ent) {
    ent namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash(groupref), var_93c482a62804ce3e, var_525bc80e74cc6950);
  }
}

function private function_af461c6db77be60c(tokens) {
  if(tokens.size < 2) {
    iprintln("<dev string:x1ac8>");
    return;
  }

  entnumber = int(tokens[0]);
  var_f3abe5b9977379d3 = int(tokens[1]);
  ent = getentbynum(entnumber);

  if(ent) {
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b25>"), 0, 1, [var_f3abe5b9977379d3]);
  }
}

function private function_b97557cf4758535d(tokens) {
  if(tokens.size < 1) {
    iprintln("<dev string:x1b30>");
    return;
  }

  entnumber = int(tokens[0]);
  ent = getentbynum(entnumber);

  if(ent) {
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b73>"), 0, 1, [0, 1, 2]);
  }
}

function private function_718a58507357cc21(tokens) {
  if(tokens.size < 1) {
    iprintln("<dev string:x1b30>");
    return;
  }

  entnumber = int(tokens[0]);
  ent = getentbynum(entnumber);

  if(ent) {
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b7f>"));
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b86>"));
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b25>"), 0, 1, [0]);
    ent namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b73>"), 0, 1, [0, 0, 0]);
  }
}

function private function_3310bd509de997e2(tokens) {
  p1 = getentbynum(0);

  if(p1) {
    p1 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b7f>"));
    p1 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b73>"), 0, 1, [0, 0, 0]);
  }

  p2 = getentbynum(1);

  if(p2) {
    p2 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b86>"));
  }

  p3 = getentbynum(2);

  if(p3) {
    p3 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("<dev string:x1b25>"), 0, 1, [2]);
  }
}

function private function_712d80b968049c29(tokens) {
  player = level.players[0];
  var_5886c60adc4c174d = [];
  count = 5;

  for(i = 0; i < count; i++) {
    var_ffe9f5369589000c = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("<dev string:x1b8d>"), player.origin + (50, 50 * (i + 1), 0), undefined, undefined, 1, 1);
    var_ffe9f5369589000c.ignoreall = 1;
    var_ffe9f5369589000c namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1b7f>");
    var_5886c60adc4c174d[var_5886c60adc4c174d.size] = var_ffe9f5369589000c;
  }

  wait 2;

  for(i = 0; i < count; i++) {
    var_5886c60adc4c174d[i] agent_utils::despawnagent();
  }
}

function private function_c00284148fd3d9db(tokens) {
  if(tokens.size > 0) {
    var_66d37246470376ab = tokens[0];
  }

  var_6a7de201a9563440 = var_66d37246470376ab == "<dev string:x1b96>";
  me = level.players[0];
  me namespace_2dd658552b1714b4::function_927bb94feca983e8(#"crab_greeting", 0, 1, var_6a7de201a9563440);
}

function private function_dfe2b1c0f09791c3(tokens) {
  if(level.players.size < 2) {
    bots::spawn_bots(1, "<dev string:x1b98>");
  }

  wait 3;

  for(i = 0; i < 5; i++) {
    level.players[0] namespace_2dd658552b1714b4::function_927bb94feca983e8(#"crab_greeting");
    level.players[1] namespace_2dd658552b1714b4::function_927bb94feca983e8(#"bubble_message_papaback");
  }
}

function private function_ae493d204fcdf4c4(tokens) {
  if(level.players.size < 4) {
    fill = 4 - level.players.size;
    bots::spawn_bots(fill, "<dev string:x1b98>");
  }

  wait 2;
  level.players[0] namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1b73>");
  level.players[0] namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1b9f>");
  level.players[1] namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1bb7>");
  level.players[1] namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1bcc>");
  level.players[2] namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1be1>");
  level.players[3] namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1bf7>");
  wait 1;
  level utility::flag_set("<dev string:x1c0d>");
}

function private function_dbc3f330ea352070(tokens) {
  me = level.players[0];
  me namespace_2dd658552b1714b4::function_927bb94feca983e8(#"player_last_stand_group", 1);
  me namespace_2dd658552b1714b4::function_927bb94feca983e8(#"player_last_stand_group", 1);
  me namespace_2dd658552b1714b4::function_927bb94feca983e8(#"player_last_stand_group", 1);
  waitframe();
  me namespace_2dd658552b1714b4::function_927bb94feca983e8(#"player_last_stand_group", 1);
  waitframe();
  me namespace_2dd658552b1714b4::function_927bb94feca983e8(#"player_last_stand_group", 1);
}

function private function_de6849bfb8dc4cc4(tokens) {
  if(level.players.size < 4) {
    bots::spawn_bots(3, "<dev string:x1b98>");
  }

  wait 3;

  foreach(p in level.players) {
    p namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("<dev string:x1b7f>");
  }

  wait 1;

  foreach(p in level.players) {
    if(isbot(p)) {
      kick(p getentitynumber());
      break;
    }
  }
}

function private function_589e2d493be60784(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x1c24>");
    return;
  }

  var_2f2e8cf6f666d618 = int(tokens[0]);
  var_14d75b25f833a4ab = int(tokens[1]) == 1;

  foreach(player in level.players) {
    if(player.sessionuimemberindex == var_2f2e8cf6f666d618) {
      player function_3cd1e7679d332da7(var_14d75b25f833a4ab);
      break;
    }
  }
}

function private function_13877050d4d89143(tokens) {
  if(tokens.size != 1) {
    iprintln("<dev string:x1cbf>");
    return;
  }

  var_2f2e8cf6f666d618 = int(tokens[0]);

  foreach(player in level.players) {
    if(player.sessionuimemberindex == var_2f2e8cf6f666d618) {
      player.ztron.ArmorVest = 1;
      player.ztron.var_6fe8ea86c8758aec = player.ztron.ArmorVest;
      player function_38a72e402dc87ace();
      break;
    }
  }
}

function private function_2bc20c75d490a150(tokens) {
  if(tokens.size != 1) {
    iprintln("<dev string:x1cbf>");
    return;
  }

  var_2f2e8cf6f666d618 = int(tokens[0]);

  foreach(player in level.players) {
    if(player.sessionuimemberindex == var_2f2e8cf6f666d618) {
      player.ztron.var_6fe8ea86c8758aec++;
      player function_38a72e402dc87ace();
      break;
    }
  }
}

function private function_7e47e166bcd30595(tokens) {
  if(tokens.size != 1) {
    iprintln("<dev string:x1cbf>");
    return;
  }

  var_2f2e8cf6f666d618 = int(tokens[0]);

  foreach(player in level.players) {
    if(player.sessionuimemberindex == var_2f2e8cf6f666d618) {
      if(player.ztron.var_6fe8ea86c8758aec > 0) {
        player.ztron.var_6fe8ea86c8758aec--;
        player function_38a72e402dc87ace();
      }

      break;
    }
  }
}

function private function_90471b772a5d209a(tokens) {
  progress = int(tokens[0]);

  if(level.players.size < 4) {
    bots::spawn_bots(4 - level.players.size, "<dev string:x1b98>");
  }

  wait 2;

  if(progress >= 1) {
    foreach(index, p in level.players) {
      p.var_94365ca571140795 = spawnStruct();

      if(index <= 2) {
        p.ztron.ArmorVest = 1;
        p.ztron.var_6fe8ea86c8758aec = p.ztron.ArmorVest;
        p function_38a72e402dc87ace();
        p.var_94365ca571140795.var_2168c9d5c00d7917 = index == 2;
        p.var_94365ca571140795.var_52409666fc5dbe6c = index == 1;
      }
    }
  }

  wait 2;

  if(progress >= 2) {
    foreach(p in level.players) {
      if(p.ztron.ArmorVest && !p.var_94365ca571140795.var_2168c9d5c00d7917) {
        p.ztron.var_6fe8ea86c8758aec++;
        p function_38a72e402dc87ace();
      }
    }
  }

  wait 2;

  if(progress >= 3) {
    foreach(p in level.players) {
      if(p.ztron.ArmorVest && !p.var_94365ca571140795.var_52409666fc5dbe6c) {
        if(p.ztron.var_6fe8ea86c8758aec > 0) {
          p.ztron.var_6fe8ea86c8758aec--;
          p function_38a72e402dc87ace();
        }
      }
    }
  }

  wait 2;

  if(progress >= 4) {
    foreach(p in level.players) {
      p function_3cd1e7679d332da7(1);
    }

    wait 2;

    foreach(p in level.players) {
      p function_3cd1e7679d332da7(0);
    }
  }
}

function private function_6066b12431f616e3(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x1d20>");
    return;
  }

  var_2f2e8cf6f666d618 = int(tokens[0]);
  shouldshow = int(tokens[1]) == 1;

  foreach(player in level.players) {
    if(player.sessionuimemberindex == var_2f2e8cf6f666d618) {
      player function_f7e6c4641e827bf8(shouldshow);
      break;
    }
  }
}

function private function_a4292c6b8749e1e9(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x1da6>");
    return;
  }

  var_2f2e8cf6f666d618 = int(tokens[0]);
  var_5207e3416cc4640d = int(tokens[1]);

  foreach(player in level.players) {
    if(player.sessionuimemberindex == var_2f2e8cf6f666d618) {
      player namespace_5dacfe5e65973b06::function_8e1155bcebb3b7b3(var_5207e3416cc4640d);
      break;
    }
  }
}

function private function_64a738ae2941bdc9(tokens) {
  if(tokens.size != 1) {
    iprintln("<dev string:x1e1a>");
    return;
  }

  var_2a21da1507e111ba = int(tokens[0]);
  actiontype = var_2a21da1507e111ba == 0 ? 0 : 1;

  foreach(player in level.players) {
    for(i = 0; i < 4; i++) {
      player thread function_ecddb0816040db5c(i, actiontype, var_2a21da1507e111ba);
    }
  }
}

function private function_e09be485c4451c68(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x1ea2>");
    return;
  }

  var_2a21da1507e111ba = int(tokens[0]);
  var_9875a4a4c841bb48 = int(tokens[1]);
  shouldshow = var_2a21da1507e111ba == 1 ? 1 : 0;

  if(shouldshow) {
    function_1f8c50793b1b92a7();
    setomnvar("<dev string:x1f10>", var_9875a4a4c841bb48);
    return;
  }

  function_b459bf478e9a18c0();
}

function private function_933d72bddeaa6392(tokens) {
  if(tokens.size != 1) {
    iprintln("<dev string:x1f26>");
    return;
  }

  duration = int(tokens[0]);
  function_e871c2190f0db007("<dev string:x1f84>");
  wait duration;
  function_bddb5fe817c432f1();
}

function private function_2bea788d87639d5e(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x1fa5>");
    return;
  }

  index = int(tokens[0]);
  duration = int(tokens[1]);
  shouldshow = index > 0 ? 1 : 0;

  foreach(player in level.players) {
    player function_8243fa1809b7d3e3(shouldshow, index, duration, 1);
  }
}

function private function_df6f550bc728414f(tokens) {
  if(tokens.size != 2) {
    iprintln("<dev string:x2016>");
    return;
  }

  var_2a21da1507e111ba = int(tokens[0]);
  var_eca526b720756ee7 = tokens[1];
  shouldshow = var_2a21da1507e111ba == 1 ? 1 : 0;
  function_b459bf478e9a18c0();

  if(shouldshow) {
    setDvar(@ "hash_5f1035b22c47683c", 1);
    waitframe();
    var_78ea4c5a1a749c94 = strtok(var_eca526b720756ee7, "<dev string:x20aa>");
    var_9ebbe2be14c670e9 = [];

    foreach(var_8a3079a53ebf06e8 in var_78ea4c5a1a749c94) {
      var_9ebbe2be14c670e9[var_9ebbe2be14c670e9.size] = clamp(int(var_8a3079a53ebf06e8), 0, 4);
    }

    level.ztron.var_a58d52a0faa75a57 = var_9ebbe2be14c670e9;
    function_1f8c50793b1b92a7();
    thread function_464c14312837a513();
    return;
  }

  if(!level.ztron.var_371903e5801e0e08) {
    setDvar(@ "hash_5f1035b22c47683c", 0);
  }
}

# /