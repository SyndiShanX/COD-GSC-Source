/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ce55cfc81c444ad.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using scripts\anim\dialogue;
#using scripts\common\linked_list;
#using scripts\common\utility;

#namespace namespace_2dd658552b1714b4;

function function_7e3f6329d9afcdc1(var_a2c05fda49042ea7, var_93c482a62804ce3e = 0, var_b8e0344ea474d895 = 1, var_581de4f4991f612e = undefined) {
  assert(isDefined(var_a2c05fda49042ea7), "<dev string:x24>");
  params = function_d9a24392dff52881(var_a2c05fda49042ea7, 0, var_93c482a62804ce3e, var_b8e0344ea474d895, var_581de4f4991f612e);
  function_e6affa10849b8c4c(params);
}

function function_927bb94feca983e8(var_be48a7aade39eff0, var_93c482a62804ce3e = 0, var_b8e0344ea474d895 = 1, var_47951a26435d742f = 0) {
  assert(isDefined(var_be48a7aade39eff0), "<dev string:x5f>");
  params = function_d9a24392dff52881(var_be48a7aade39eff0, 1, var_93c482a62804ce3e, var_b8e0344ea474d895, undefined, var_47951a26435d742f);
  function_e6affa10849b8c4c(params);
}

function function_296352cc506eecef() {
  if(!function_db9e7cc7d5158a7f()) {
    return;
  }

  function_76083a00596e3d1e();
  function_603bfc74d718c010();
  namespace_b1af77fe7f803de7::function_833f4a6ea426b5fb();
  level thread function_f6d7ff8d93b5527e();
  level thread function_b55363345742a7d2();
}

function private function_db9e7cc7d5158a7f() {
  return true;
}

function function_76083a00596e3d1e() {
  level.ztron.var_3d5bda968ae9a0f1 = [];
  level.ztron.var_3d5bda968ae9a0f1["papaback"][#"badass"] = "dx_ztron_gibberish_papaback_badass";
  level.ztron.var_3d5bda968ae9a0f1["papaback"][#"angry"] = "dx_ztron_gibberish_papaback_angry";
  level.ztron.var_3d5bda968ae9a0f1["papaback"][#"roar"] = "dx_ztron_gibberish_papaback_roar";

  for(i = 0; i < 4; i++) {
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"angry"] = "dx_ztron_gibberish_angry_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"badass"] = "dx_ztron_gibberish_badass_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"cheering"] = "dx_ztron_gibberish_cheering_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"excited"] = "dx_ztron_gibberish_excited_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"happy"] = "dx_ztron_gibberish_happy_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"sad"] = "dx_ztron_gibberish_sad_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"scared"] = "dx_ztron_gibberish_scared_player_" + i;
    level.ztron.var_3d5bda968ae9a0f1["player" + i][#"sexy"] = "dx_ztron_gibberish_sexy_player_" + i;
  }
}

function private function_f6d7ff8d93b5527e() {
  self notify(#"hash_31960aae22aef5fa");
  self endon(#"hash_31960aae22aef5fa");
  level endon(#"ztron_game_is_over");
  level.ztron.var_2f80297343a70a56 = [];

  while(true) {
    level utility::waittill_any("arena_completed", "ztron_exit_taken", "bonus_room_completed", "start_game_ended");
    level function_afe4d4047083053a();
    level notify(#"hash_5763d316a84acc41");
  }
}

function private function_b55363345742a7d2() {
  self notify(#"hash_2fab58bb030888fa");
  self endon(#"hash_2fab58bb030888fa");
  level endon(#"ztron_game_is_over");

  while(true) {
    level waittill(#"hash_5763d316a84acc41");
    level namespace_b1af77fe7f803de7::function_9d21db100d2cacd(0, "force_clean");
  }
}

function private function_d9a24392dff52881(entryref, var_9f8d10b8a1f9d323, var_93c482a62804ce3e, var_b8e0344ea474d895, var_581de4f4991f612e, var_47951a26435d742f) {
  entryref = isxhash(entryref) ? entryref : getxhash(entryref);
  params = spawnStruct();
  params.var_24f7b0881d1278af = entryref;
  params.var_9f8d10b8a1f9d323 = var_9f8d10b8a1f9d323;
  params.var_93c482a62804ce3e = var_93c482a62804ce3e;
  params.var_b8e0344ea474d895 = var_b8e0344ea474d895;
  params.var_581de4f4991f612e = var_581de4f4991f612e;
  params.var_47951a26435d742f = var_47951a26435d742f;
  return params;
}

function function_d55c1ff8b9d0c2a5() {
  return self.var_d55c1ff8b9d0c2a5;
}

function isfemale() {
  return isDefined(self.operatorcustomization) && self.operatorcustomization.gender == "female";
}

function private function_e6affa10849b8c4c(sparams) {
  assert(sparams, "<dev string:x99>");
  var_24f7b0881d1278af = sparams.var_24f7b0881d1278af;
  var_9f8d10b8a1f9d323 = sparams.var_9f8d10b8a1f9d323 ?? 0;
  var_93c482a62804ce3e = sparams.var_93c482a62804ce3e ?? 0;
  var_b8e0344ea474d895 = sparams.var_b8e0344ea474d895 ?? 0;
  var_581de4f4991f612e = sparams.var_581de4f4991f612e;
  var_47951a26435d742f = sparams.var_47951a26435d742f;

  if(!function_ce393f2584273bce(var_24f7b0881d1278af, var_9f8d10b8a1f9d323, var_b8e0344ea474d895)) {
    return false;
  }

  if(function_188736db3c58c06b(var_93c482a62804ce3e)) {
    function_bf8d1d20b24fe451(sparams);
    return false;
  }

  if(var_93c482a62804ce3e) {
    function_527dcbd33d507d22();
  }

  var_5f14402a2e931ff1 = function_51c8a1c4bba55ed2(var_24f7b0881d1278af, var_9f8d10b8a1f9d323, var_47951a26435d742f);
  thread function_37e9d11846abae5(var_5f14402a2e931ff1, var_581de4f4991f612e);
  return true;
}

function function_9ca700a54013c5a8(var_5f14402a2e931ff1) {
  profilestart();

  if(function_d55c1ff8b9d0c2a5()) {
    base = "papaback";
    emote = #"angry";
  } else if(isPlayer(self)) {
    base = "player";
    emote = #"happy";
    base += self getentitynumber();
  }

  if(isDefined(base)) {
    if(isDefined(var_5f14402a2e931ff1.alias)) {
      emote = var_5f14402a2e931ff1.alias;
    }

    function_96a3d84c152cc60e(base, emote);
    profilestop();
    return true;
  }

  profilestop();
  return false;
}

function function_96a3d84c152cc60e(base, emote) {
  profilestart();
  alias = level.ztron.var_3d5bda968ae9a0f1[base][emote];

  if(isDefined(alias)) {
    foreach(player in level.players) {
      if(player.ztron.var_a388563989f94084) {
        self playsoundtoplayer(alias, player);
      }
    }
  }

  profilestop();
}

function private function_208eccbc5eb93ada(sparams) {
  assert(sparams, "<dev string:xce>");
  var_24f7b0881d1278af = sparams.var_24f7b0881d1278af;
  var_9f8d10b8a1f9d323 = sparams.var_9f8d10b8a1f9d323 ?? 0;
  var_b8e0344ea474d895 = sparams.var_b8e0344ea474d895 ?? 0;
  var_581de4f4991f612e = sparams.var_581de4f4991f612e;
  var_47951a26435d742f = sparams.var_47951a26435d742f;

  if(!function_ce393f2584273bce(var_24f7b0881d1278af, var_9f8d10b8a1f9d323, var_b8e0344ea474d895)) {
    return false;
  }

  var_5f14402a2e931ff1 = function_51c8a1c4bba55ed2(var_24f7b0881d1278af, var_9f8d10b8a1f9d323, var_47951a26435d742f);
  thread function_37e9d11846abae5(var_5f14402a2e931ff1, var_581de4f4991f612e);
  return true;
}

function private function_ce393f2584273bce(var_24f7b0881d1278af, var_9f8d10b8a1f9d323, var_b8e0344ea474d895) {
  assert(isxhash(var_24f7b0881d1278af), "<dev string:x10a>");

  if(isPlayer(self)) {
    if(self.sessionstate != "playing") {
      return 0;
    }

    if(var_b8e0344ea474d895 && !isalive(self)) {
      return;
    }
  }

  if(!function_3c4a32f62549ea23(var_24f7b0881d1278af, var_9f8d10b8a1f9d323)) {
    assertmsg("<dev string:x14a>" + getxhashsourcename(var_24f7b0881d1278af) + "<dev string:x18b>");
    return 0;
  }

  function_f757b675a1a83178();
  return 1;
}

function private function_f757b675a1a83178() {
  if(self.var_2dc2b57535e42267) {
    return;
  }

  self.var_2dc2b57535e42267 = spawnStruct();
  self.var_2dc2b57535e42267.var_9375b591ac6dc396 = 0;
}

function private function_69dd3b512da6233f() {
  if(!self.var_2dc2b57535e42267) {
    return;
  }

  self.var_2dc2b57535e42267.var_9375b591ac6dc396 = 0;
}

function private function_188736db3c58c06b(var_93c482a62804ce3e) {
  if(var_93c482a62804ce3e) {
    return false;
  }

  var_9375b591ac6dc396 = self.var_2dc2b57535e42267.var_9375b591ac6dc396 ?? 0;
  isplaying = gettime() <= var_9375b591ac6dc396;
  return isplaying || function_ec146f61efd74f5b();
}

function private function_37e9d11846abae5(var_5f14402a2e931ff1, var_581de4f4991f612e) {
  self notify(#"hash_c0e1ab5cee128c1b");
  self endon(#"hash_c0e1ab5cee128c1b");
  level endon(#"ztron_game_is_over", #"hash_5763d316a84acc41");
  self endon(#"death_or_disconnect");
  waittimes = var_5f14402a2e931ff1.textduration;

  if(!isDefined(waittimes)) {
    waittimes = 4;
  }

  durationms = waittimes * 1000;
  entnum = self getentitynumber();
  omnvar = undefined;

  while(true) {
    omnvar = level namespace_b1af77fe7f803de7::function_79152a31b30e1e62(entnum);
    self.var_2dc2b57535e42267.var_9375b591ac6dc396 = gettime() + durationms;

    if(omnvar) {
      break;
    }

    waitframe();
  }

  if(!function_9ca700a54013c5a8(var_5f14402a2e931ff1)) {
    thread function_b3c840cf3998d4c(var_5f14402a2e931ff1.alias);
  }

  level thread function_7a3a5fa44ae1d185(omnvar, entnum, var_5f14402a2e931ff1, var_581de4f4991f612e);
  function_b0928ce57663583f(var_5f14402a2e931ff1);
}

function private function_7a3a5fa44ae1d185(omnvar, entnum, var_5f14402a2e931ff1, var_581de4f4991f612e) {
  level endon(#"ztron_game_is_over", #"hash_7dd4681806f8bc0a");
  omnvarvalue = function_8a410eb6172e5584(entnum, var_5f14402a2e931ff1, var_581de4f4991f612e, omnvar);
  setomnvar(omnvar, omnvarvalue);
  waitframe();
  level namespace_b1af77fe7f803de7::function_8555b559e115d833(omnvar, entnum);
}

function private function_8a410eb6172e5584(entitynum, var_5f14402a2e931ff1, var_581de4f4991f612e, omnvar) {
  omnvarvalue = 0;
  omnvarvalue += entitynum << 0;
  omnvarvalue += var_5f14402a2e931ff1.var_c0430db0e766e6d5 << 16;

  if(var_581de4f4991f612e && var_581de4f4991f612e.size > 0) {
    if(var_5f14402a2e931ff1.var_c2108016fbbd237f.size > 0) {
      shift = 25;

      foreach(paramindex, var_403ddf5b12a241d4 in var_5f14402a2e931ff1.var_c2108016fbbd237f) {
        if(paramindex >= var_581de4f4991f612e.size) {
          break;
        }

        bits = var_403ddf5b12a241d4.bits ?? 0;
        mask = (1 << bits) - 1;
        value = var_581de4f4991f612e[paramindex];
        assert(value <= mask, "<dev string:x18d>" + getxhashsourcename(var_5f14402a2e931ff1.entryref.ref) + "<dev string:x1c3>" + paramindex + "<dev string:x1d1>" + value + "<dev string:x1da>" + mask + "<dev string:x1e2>" + bits);
        value &= mask;
        omnvarvalue += value << shift;
        shift += bits;
      }
    }
  }

  var_b879f6b52ae815ea = namespace_b1af77fe7f803de7::function_7a0f0d0ef897e6e8(omnvar);
  omnvarvalue += var_b879f6b52ae815ea << 31;
  return omnvarvalue;
}

function private function_b3c840cf3998d4c(soundalias) {
  if(!isDefined(soundalias)) {
    return;
  }

  self.var_324f47f53056948 = [];

  foreach(player in level.players) {
    if(player.ztron.var_a388563989f94084) {
      if(!isDefined(self.var_324f47f53056948)) {
        self.var_324f47f53056948 = [];
      }

      self.var_324f47f53056948[self.var_324f47f53056948.size] = player;
    }
  }

  dialogue::say(soundalias);
  self.var_324f47f53056948 = undefined;
}

function private function_bf8d1d20b24fe451(sparams) {
  var_deb8bcb863ab37e9 = function_e6d9cc46f83202b0();

  if(var_deb8bcb863ab37e9 linked_list::getsize() >= 512) {
    var_24f7b0881d1278af = sparams.var_24f7b0881d1278af;
    assertmsg("<dev string:x1ea>" + getxhashsourcename(var_24f7b0881d1278af) + "<dev string:x216>");
    return;
  }

  function_9e0cce3f764d0699(sparams);
  thread function_b37bd73bc88b3401();
}

function private function_b37bd73bc88b3401() {
  self notify(#"hash_57c574a7881d477a");
  self endon(#"hash_57c574a7881d477a");
  level endon(#"ztron_game_is_over", #"hash_5763d316a84acc41");
  self endon(#"death_or_disconnect", #"hash_3bfe8194e575fe4b");

  while(true) {
    waitframe();

    if(gettime() <= self.var_2dc2b57535e42267.var_9375b591ac6dc396) {
      continue;
    }

    if(!function_ec146f61efd74f5b()) {
      return;
    }

    sparams = function_9fa9f126f8f660c4();

    if(!isDefined(sparams)) {
      assertmsg("<dev string:x228>" + (self.name ?? "<dev string:x289>"));
      continue;
    }

    function_208eccbc5eb93ada(sparams);
  }
}

function private function_b0928ce57663583f(var_5f14402a2e931ff1) {
  level.ztron.var_2f80297343a70a56[self getentitynumber()] = 1;

  if(getdvarint(@ "hash_5624655ac83baf4e", 0) == 1) {
    if(!isDefined(level.ztron.var_1510ee92983742e3)) {
      level.ztron.var_1510ee92983742e3 = [];
    }

    if(!isDefined(level.ztron.var_6d1901e6ada3e712)) {
      level.ztron.var_6d1901e6ada3e712 = 0;
    }

    if(level.ztron.var_1510ee92983742e3.size >= 4095) {
      function_d83c9c101bdeb1a0("<dev string:x293>");
      level.ztron.var_1510ee92983742e3 = [];
    }

    level.ztron.var_1510ee92983742e3[level.ztron.var_1510ee92983742e3.size] = "<dev string:x29d>" + level.ztron.var_6d1901e6ada3e712 + "<dev string:x29f>" + (self.name ?? self.model) + "<dev string:x2a7>" + self getentitynumber() + "<dev string:x2b1>" + var_5f14402a2e931ff1.var_c0430db0e766e6d5;
    level.ztron.var_6d1901e6ada3e712++;
  }
}

function private function_afe4d4047083053a() {
  foreach(entnumber, unused in level.ztron.var_2f80297343a70a56) {
    ent = getentbynum(entnumber);

    if(!ent) {
      continue;
    }

    ent function_69dd3b512da6233f();
    ent function_527dcbd33d507d22();
  }

  level.ztron.var_2f80297343a70a56 = [];

  if(getdvarint(@ "hash_5624655ac83baf4e", 0) == 1) {
    function_d83c9c101bdeb1a0("<dev string:x2c0>");
    level.ztron.var_1510ee92983742e3 = [];
    level.ztron.var_6d1901e6ada3e712 = 0;
  }
}

function private function_d83c9c101bdeb1a0(reason) {
  iprintln("<dev string:x2c9>" + reason + "<dev string:x2da>");

  foreach(info in level.ztron.var_1510ee92983742e3) {
    iprintln(info);
  }

  iprintln("<dev string:x2dc>");
}

function private function_e6d9cc46f83202b0() {
  assert(isent(self), "<dev string:x2ef>");

  if(!isDefined(self.var_2dc2b57535e42267)) {
    assertmsg("<dev string:x320>");
    return;
  }

  if(!isDefined(self.var_2dc2b57535e42267.var_deb8bcb863ab37e9)) {
    self.var_2dc2b57535e42267.var_deb8bcb863ab37e9 = linked_list::createstruct_linkedlist();
  }

  return self.var_2dc2b57535e42267.var_deb8bcb863ab37e9;
}

function private function_9e0cce3f764d0699(var_d8e339a43400060d) {
  assert(isent(self), "<dev string:x353>");

  if(!isDefined(self.var_2dc2b57535e42267)) {
    assertmsg("<dev string:x381>");
    return;
  }

  if(!isDefined(self.var_2dc2b57535e42267.var_deb8bcb863ab37e9)) {
    assertmsg("<dev string:x3b1>");
    return;
  }

  self.var_2dc2b57535e42267.var_deb8bcb863ab37e9 linked_list::addnode(var_d8e339a43400060d);
}

function private function_9fa9f126f8f660c4() {
  assert(isent(self), "<dev string:x3e1>");

  if(!isDefined(self.var_2dc2b57535e42267)) {
    assertmsg("<dev string:x40e>");
    return;
  }

  if(!isDefined(self.var_2dc2b57535e42267.var_deb8bcb863ab37e9)) {
    assertmsg("<dev string:x43d>");
    return;
  }

  head = self.var_2dc2b57535e42267.var_deb8bcb863ab37e9 linked_list::getstartnode();
  self.var_2dc2b57535e42267.var_deb8bcb863ab37e9 linked_list::removestartnode();
  return head;
}

function private function_ec146f61efd74f5b() {
  assert(isent(self), "<dev string:x46c>");

  if(!isDefined(self.var_2dc2b57535e42267)) {
    assertmsg("<dev string:x49a>");
    return false;
  }

  if(!isDefined(self.var_2dc2b57535e42267.var_deb8bcb863ab37e9)) {
    return false;
  }

  return self.var_2dc2b57535e42267.var_deb8bcb863ab37e9 linked_list::getsize() > 0;
}

function private function_527dcbd33d507d22() {
  assert(isent(self), "<dev string:x4ca>");

  if(!isDefined(self.var_2dc2b57535e42267)) {
    return;
  }

  if(!self.var_2dc2b57535e42267.var_deb8bcb863ab37e9) {
    return;
  }

  self.var_2dc2b57535e42267.var_deb8bcb863ab37e9 linked_list::function_5ec5bf0e96ca6f2e();
  self notify(#"hash_3bfe8194e575fe4b");
}

function private function_603bfc74d718c010() {
  level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222 = [];
  level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca = [];
  var_f9454fb0f8bd0670 = getscriptbundle(%"hash_4f37322f291b8500");
  assert(var_f9454fb0f8bd0670, "<dev string:x4f9>");
  var_8f64ecd8b9cb29a4 = var_f9454fb0f8bd0670.dialogentries;
  var_bdf3ad88269c9116 = var_8f64ecd8b9cb29a4.size;
  assert(var_bdf3ad88269c9116 <= 511, "<dev string:x527>");

  for(i = 0; i < var_bdf3ad88269c9116; i++) {
    var_211795a90064bd57 = var_8f64ecd8b9cb29a4[i];
    assert(!isDefined(level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222[var_211795a90064bd57.entryref.ref]), "<dev string:x540>" + getxhashsourcename(var_211795a90064bd57.entryref.ref) + "<dev string:x561>" + getxhashsourcename(%"hash_4f37322f291b8500"));
    level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222[var_211795a90064bd57.entryref.ref] = var_211795a90064bd57;

    function_fb184fcf50f46052(i, var_211795a90064bd57);

    var_211795a90064bd57.var_c0430db0e766e6d5 = i + 1;
  }

  var_dadc3e6a53d645ae = var_f9454fb0f8bd0670.var_3b8371df0d3ee7bd;
  var_d4381dcac0330720 = var_dadc3e6a53d645ae.size;

  for(i = 0; i < var_d4381dcac0330720; i++) {
    var_7e0296f6bd145232 = var_dadc3e6a53d645ae[i];
    assert(!isDefined(level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca[var_7e0296f6bd145232.var_e10ccaf63b1cd856]), "<dev string:x540>" + getxhashsourcename(var_7e0296f6bd145232.var_e10ccaf63b1cd856) + "<dev string:x561>" + getxhashsourcename(%"hash_4f37322f291b8500"));
    level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca[var_7e0296f6bd145232.var_e10ccaf63b1cd856] = var_7e0296f6bd145232;
  }

  function_a815bad1eb87c09d(var_dadc3e6a53d645ae, level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222);

  utility::flag_set("ztron_dialog_ready");
  assert(-1, "<dev string:x572>");
}

function private function_fb184fcf50f46052(entryindex, var_a989f69b0da3379d) {
  if(!isDefined(var_a989f69b0da3379d.var_c2108016fbbd237f) || var_a989f69b0da3379d.var_c2108016fbbd237f.size <= 0) {
    return;
  }

  var_ee18ef677c2bc908 = 0;

  foreach(index, var_403ddf5b12a241d4 in var_a989f69b0da3379d.var_c2108016fbbd237f) {
    assert(isDefined(var_403ddf5b12a241d4.paramtype), "<dev string:x595>" + entryindex + "<dev string:x18b>" + getxhashsourcename(var_a989f69b0da3379d.entryref.ref));
    assert(isDefined(var_403ddf5b12a241d4.bits), "<dev string:x5de>" + entryindex + "<dev string:x18b>" + getxhashsourcename(var_a989f69b0da3379d.entryref.ref));
    assert(var_403ddf5b12a241d4.bits > 0, "<dev string:x627>" + entryindex + "<dev string:x18b>" + getxhashsourcename(var_a989f69b0da3379d.entryref.ref));
    var_ee18ef677c2bc908 += var_403ddf5b12a241d4.bits ?? 0;
    assert(var_ee18ef677c2bc908 <= 6, "<dev string:x66f>" + entryindex + "<dev string:x18b>" + getxhashsourcename(var_a989f69b0da3379d.entryref.ref) + "<dev string:x6c7>" + index + "<dev string:x6d6>" + var_ee18ef677c2bc908 + "<dev string:x6e8>" + 6);
  }
}

function private function_a815bad1eb87c09d(var_7030573b297cf90f, var_1e972b3b005f4f0e) {
  for(groupindex = 0; groupindex < var_7030573b297cf90f.size; groupindex++) {
    groupref = var_7030573b297cf90f[groupindex].var_e10ccaf63b1cd856;
    var_8f64ecd8b9cb29a4 = var_7030573b297cf90f[groupindex].var_c8b5177ece248ceb;

    if(!isDefined(var_8f64ecd8b9cb29a4)) {
      continue;
    }

    foreach(sentry in var_8f64ecd8b9cb29a4) {
      assert(isDefined(var_1e972b3b005f4f0e[sentry.ref]), "<dev string:x6ef>" + getxhashsourcename(sentry.ref) + "<dev string:x713>" + getxhashsourcename(groupref) + "<dev string:x720>" + getxhashsourcename(%"hash_4f37322f291b8500"));
    }
  }
}

function private function_51c8a1c4bba55ed2(var_82a6135e65e724da, var_9f8d10b8a1f9d323, var_47951a26435d742f) {
  assert(isxhash(var_82a6135e65e724da), "<dev string:x74a>");

  if(!isDefined(level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222)) {
    assertmsg("<dev string:x785>");
    return;
  }

  if(!var_9f8d10b8a1f9d323) {
    entry = level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222[var_82a6135e65e724da];

    if(!isDefined(entry)) {
      assertmsg("<dev string:x7b9>" + getxhashsourcename(var_82a6135e65e724da) + "<dev string:x18b>");
      return;
    }

    return entry;
  }

  if(!isDefined(level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca)) {
    assertmsg("<dev string:x7f5>");
    return;
  }

  var_4f8e48f73fba98ce = level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca[var_82a6135e65e724da];

  if(!isDefined(var_4f8e48f73fba98ce)) {
    assertmsg("<dev string:x828>" + getxhashsourcename(var_82a6135e65e724da) + "<dev string:x18b>");
    return;
  }

  if(!isDefined(var_4f8e48f73fba98ce.var_c8b5177ece248ceb) || var_4f8e48f73fba98ce.var_c8b5177ece248ceb.size <= 0) {
    return;
  }

  var_4f8e48f73fba98ce.var_9a08f5d06515821b = var_47951a26435d742f ? [] : var_4f8e48f73fba98ce.var_9a08f5d06515821b;

  if(!isDefined(var_4f8e48f73fba98ce.var_9a08f5d06515821b)) {
    var_4f8e48f73fba98ce.var_9a08f5d06515821b = [];
  }

  if(var_4f8e48f73fba98ce.var_9a08f5d06515821b.size <= 0) {
    var_e57c294434c270f3 = var_4f8e48f73fba98ce.var_c8b5177ece248ceb.size;

    for(var_46813b089673099f = var_e57c294434c270f3; var_46813b089673099f >= 0; var_46813b089673099f--) {
      var_4f8e48f73fba98ce.var_9a08f5d06515821b[var_4f8e48f73fba98ce.var_9a08f5d06515821b.size] = var_4f8e48f73fba98ce.var_c8b5177ece248ceb[var_46813b089673099f].ref;
    }

    if(!var_4f8e48f73fba98ce.sequential) {
      var_4f8e48f73fba98ce.var_9a08f5d06515821b = arrayrandomize(var_4f8e48f73fba98ce.var_9a08f5d06515821b);
    }
  }

  entryref = var_4f8e48f73fba98ce.var_9a08f5d06515821b[var_4f8e48f73fba98ce.var_9a08f5d06515821b.size - 1];
  var_4f8e48f73fba98ce.var_9a08f5d06515821b[var_4f8e48f73fba98ce.var_9a08f5d06515821b.size - 1] = undefined;

  if(!isDefined(entryref)) {
    assertmsg("<dev string:x85d>" + getxhashsourcename(entryref.ref) + "<dev string:x87d>" + getxhashsourcename(var_82a6135e65e724da) + "<dev string:x561>" + getxhashsourcename(%"hash_4f37322f291b8500"));
    return;
  }

  if(!isDefined(level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222[entryref])) {
    assertmsg("<dev string:x88a>" + getxhashsourcename(entryref) + "<dev string:x18b>");
    return;
  }

  return level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222[entryref];
}

function private function_3c4a32f62549ea23(var_b721dad0e8a7243e, var_9f8d10b8a1f9d323) {
  if(!isxhash(var_b721dad0e8a7243e)) {
    assertmsg("<dev string:x8be>");
    return false;
  }

  if(!var_9f8d10b8a1f9d323) {
    if(!isDefined(level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222)) {
      assertmsg("<dev string:x8fd>");
      return false;
    }

    if(!isDefined(level.ztron.var_17ef28c21a544a65.var_578a1f7578baa222[var_b721dad0e8a7243e])) {
      assertmsg("<dev string:x935>" + getxhashsourcename(var_b721dad0e8a7243e) + "<dev string:x18b>");
      return false;
    }

    return true;
  }

  if(!isDefined(level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca)) {
    assertmsg("<dev string:x975>");
    return false;
  }

  var_4f8e48f73fba98ce = level.ztron.var_17ef28c21a544a65.var_29e23ba720709fca[var_b721dad0e8a7243e];

  if(!isDefined(var_4f8e48f73fba98ce)) {
    assertmsg("<dev string:x9ac>" + getxhashsourcename(var_b721dad0e8a7243e) + "<dev string:x18b>");
    return false;
  }

  if(!isDefined(var_4f8e48f73fba98ce.var_c8b5177ece248ceb) || var_4f8e48f73fba98ce.var_c8b5177ece248ceb.size <= 0) {
    return false;
  }

  return true;
}

function private function_d45ef94f56b43275(var_690f39632b7a07c2) {
  self notify(#"hash_ce34411df254df08");
  self endon(#"hash_ce34411df254df08");

  if(!(getdvarint(@ "hash_5624655ac83baf4e", 0) == 1)) {
    return;
  }

  level endon(#"ztron_game_is_over");
  endtimems = gettime() + var_690f39632b7a07c2 * 1000;

  while(gettime() <= endtimems) {
    if(!self || !isent(self)) {
      return;
    }

    print3d(self.origin + (0, 0, 50), "<dev string:x9e5>" + int((endtimems - gettime()) / 1000));
    print3d(self.origin + (0, 0, 20), "<dev string:x9e6>" + self getentitynumber());
    waitframe();
  }
}

#namespace namespace_b1af77fe7f803de7;

function function_833f4a6ea426b5fb() {
  level.ztron.var_f89269b18eddaa2d = [];
  level.ztron.var_bc1312e5d472dcb1 = [];
  var_39acde85864978bc = getdvarint(@ "hash_65d3f6af268a42cf", 4);

  for(i = 0; i < var_39acde85864978bc; i++) {
    omnvar = "ui_ztron_dialog_channel_" + i;
    level.ztron.var_f89269b18eddaa2d[omnvar] = 1;
    level.ztron.var_bc1312e5d472dcb1[omnvar] = 0;
  }

  level.ztron.var_eef8df312c1aec2d = [];
  level thread function_fbdcbee1eef90769();
}

function function_79152a31b30e1e62(debuginfo) {
  foreach(omnvar, isfree in level.ztron.var_f89269b18eddaa2d) {
    if(isfree) {
      level.ztron.var_f89269b18eddaa2d[omnvar] = 0;

      level.ztron.var_eef8df312c1aec2d[omnvar] = debuginfo;

      return omnvar;
    }
  }
}

function function_8555b559e115d833(omnvar, debuginfo) {
  assert(level.ztron.var_eef8df312c1aec2d[omnvar] == debuginfo, "<dev string:x9ee>" + omnvar + "<dev string:xa2f>" + debuginfo + "<dev string:xa43>" + level.ztron.var_eef8df312c1aec2d[omnvar]);

  foreach(var_f0286f3760c62464, isfree in level.ztron.var_f89269b18eddaa2d) {
    if(var_f0286f3760c62464 == omnvar && isfree) {
      var_566591abe15ab4fa = level.ztron.var_eef8df312c1aec2d[omnvar];
      assertmsg("<dev string:xa55>" + omnvar + "<dev string:xa80>" + debuginfo + "<dev string:xa8f>" + var_566591abe15ab4fa);
      break;
    }
  }

  level.ztron.var_f89269b18eddaa2d[omnvar] = 1;
}

function function_9d21db100d2cacd(bits, debuginfo) {
  foreach(var_8fe8c5e12ad3dd62, isfree in level.ztron.var_f89269b18eddaa2d) {
    setomnvar(var_8fe8c5e12ad3dd62, bits);
    level.ztron.var_f89269b18eddaa2d[var_8fe8c5e12ad3dd62] = 1;

    level.ztron.var_eef8df312c1aec2d[var_8fe8c5e12ad3dd62] = debuginfo;
  }

  level notify(#"hash_7dd4681806f8bc0a");
}

function function_7a0f0d0ef897e6e8(omnvar) {
  level.ztron.var_bc1312e5d472dcb1[omnvar] += 1;
  level.ztron.var_bc1312e5d472dcb1[omnvar] &= 1;
  return level.ztron.var_bc1312e5d472dcb1[omnvar];
}

function private function_fbdcbee1eef90769() {
  self notify(#"hash_8f866f1878e12963");
  self endon(#"hash_8f866f1878e12963");

  if(!(getdvarint(@ "hash_5624655ac83baf4e", 0) == 1)) {
    return;
  }

  lineheight = 20;
  color = (1, 1, 1);
  duration = 0.1;
  scale = 2;

  while(true) {
    if(!level.ztron) {
      waitframe();
      continue;
    }

    var_c9b357acffc660f7 = 200;

    if(level.ztron.var_f89269b18eddaa2d) {
      var_a4b2642a55e872f8 = "<dev string:xaa6>" + level.ztron.var_f89269b18eddaa2d.size + "<dev string:xab5>" + getdvarint(@ "hash_65d3f6af268a42cf", 4) + "<dev string:x18b>";
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(0, var_c9b357acffc660f7, var_a4b2642a55e872f8, color, duration, scale);
      var_c9b357acffc660f7 += lineheight;
    }

    wait 0.1;
  }
}

# /