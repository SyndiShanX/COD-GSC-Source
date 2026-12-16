/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ab410c0ed8f2f8c.gsc
**********************************************/

#using script_15cfcb3ef3b9c20b;
#using script_16ea1b94f0f381b3;
#using script_57da0aefc6aa9587;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\playerachievements;

#namespace namespace_6987d5d0d8fb28af;

function private autoexec __init__system__() {
  system::register(#"hash_7d1dc27f492e495e", undefined, &function_552428f5ac9f6827, undefined);
}

function private function_552428f5ac9f6827() {
  if(isofflinetoolrun(31)) {
    return;
  }

  if(!ob::function_8e85a31e9afefe86().var_f5fa39823e8b379c) {
    return;
  }

  setdvarifuninitialized(@ "hash_606e7f8744abc602", 1);

  setdvarifuninitialized(@ "hash_c420c8db5e4992a4", 0);
  setdvarifuninitialized(@ "hash_8579cf9aec96403b", 0);
  setdvarifuninitialized(@ "hash_2bf6d08872eac6ce", 0);

  if(!function_c7f8a419b17924ab()) {
    return;
  }

  level function_7c49cc858bf9c346();
  utility::registersharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", &function_4c47d17592ca6d84);
  utility::registersharedfunc(#"hash_4f93ce53dc44f659", #"hash_2c6cc8022e3d4192", &function_b9ed51e3796b977d);
  utility::registersharedfunc(#"hash_4f93ce53dc44f659", #"hash_e98cb49910a093f9", &function_95e92b616270f44);
  utility::registersharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", &function_7d94995331621e0d);
  level ui::lui_registercallback("scoreboard_open", &function_1da22972ba25bc1f);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_e54f6a1b89af4846", &function_8b2e5839b9793117);

  level thread function_fa6ff7b4bee6ad06();

  callback::add(#"hash_cc06eb1d45f33a0c", &function_a96ed90a51781e04);
  callback::add(#"hash_22fdd0c3eb081084", &function_35c8829a652c7bee);
  callback::add(#"hash_1c25ef6c3ca298", &function_3a0d054fd55e24b8);
}

function function_c7f8a419b17924ab() {
  if(isofflinetoolrun(31)) {
    return false;
  }

  if(!ob::function_8e85a31e9afefe86().var_f5fa39823e8b379c) {
    return false;
  }

  if(!getdvarint(@ "hash_606e7f8744abc602", 1)) {
    return false;
  }

  return true;
}

function private function_7c49cc858bf9c346() {
  gamemodebundle = getgamemodescriptbundle();

  if(!gamemodebundle.factionmissiontable) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_61e616bad0b72a8 = getscriptbundle(gamemodebundle.factionmissiontable);

  if(!var_61e616bad0b72a8) {
    assertmsg("<dev string:x67>");
    return;
  }

  var_a9236f789910bfc8 = var_61e616bad0b72a8.var_ed62d22a8f52d519;

  if(!tableexists(var_a9236f789910bfc8)) {
    assertmsg("<dev string:xa9>");
    return;
  }

  level.var_d8b12a81b34d92f = [];
  level.var_8e8450103b4f5ede = [];
  level.var_44a7bb8d4ccc1ade = [];
  level.var_c4d57d774e5f2d68 = 0;
  var_8321b1d803f5e1a1 = -1;
  var_f428fa81c0d3bfc = undefined;

  foreach(entry in var_61e616bad0b72a8.factionmissiontable) {
    if(!entry.factionmission) {
      continue;
    }

    var_b2fed3a5b121cb14 = getscriptbundlefieldvalue(entry.factionmission, #"ref");

    if(!var_b2fed3a5b121cb14) {
      continue;
    }

    var_b2fed3a5b121cb14 = getxhash(var_b2fed3a5b121cb14);
    var_b2d2c4a5b0f143b1 = tablelookuprownum(var_a9236f789910bfc8, 1, var_b2fed3a5b121cb14);

    if(!isDefined(var_b2d2c4a5b0f143b1) || var_b2d2c4a5b0f143b1 == -1) {
      logstring("[OB_QUESTS] Unable to find act ref [" + var_b2fed3a5b121cb14 + "] in the quests csv.");
      continue;
    }

    var_eacdda776d026fe6 = tablelookupbyrow(var_a9236f789910bfc8, var_b2d2c4a5b0f143b1, 0);

    if(!var_eacdda776d026fe6 || var_eacdda776d026fe6 == "") {
      assertmsg("<dev string:xdf>" + var_b2d2c4a5b0f143b1 + "<dev string:xf0>");
      continue;
    }

    var_eacdda776d026fe6 = int(var_eacdda776d026fe6);
    var_8321b1d803f5e1a1 += 1;
    var_a7c57d2dda7f34f8 = [];
    var_9e2d35cdf35d1890 = strtok(tablelookupbyrow(var_a9236f789910bfc8, var_b2d2c4a5b0f143b1, 8), "|");

    foreach(var_30a060fa72384848, var_45704952f2a94cd in var_9e2d35cdf35d1890) {
      var_61f2a0f9a8de6641 = int(var_45704952f2a94cd);
      var_b1b84c0f6b0191e8 = tablelookuprownum(var_a9236f789910bfc8, 0, var_61f2a0f9a8de6641);

      if(!isDefined(var_b1b84c0f6b0191e8)) {
        assertmsg("<dev string:x115>" + var_61f2a0f9a8de6641 + "<dev string:x13b>");
        continue;
      }

      var_5795cf1bf8da9e5a = [];
      var_28db6f91ef54f5a6 = strtok(tablelookupbyrow(var_a9236f789910bfc8, var_b1b84c0f6b0191e8, 8), "|");

      foreach(var_6737609a708cf45a, var_bda5b96995f59bfb in var_28db6f91ef54f5a6) {
        var_966fdaea42c2c8ab = int(var_bda5b96995f59bfb);
        var_11d4fa2fb1e1b96a = tablelookuprownum(var_a9236f789910bfc8, 0, var_966fdaea42c2c8ab);

        if(!isDefined(var_11d4fa2fb1e1b96a)) {
          assertmsg("<dev string:x115>" + var_966fdaea42c2c8ab + "<dev string:x13b>");
          continue;
        }

        level.var_d8b12a81b34d92f[var_966fdaea42c2c8ab] = {
          #var_b5fc66c6d4a92f4c: int(tablelookupbyrow(var_a9236f789910bfc8, var_11d4fa2fb1e1b96a, 5)), #ref: tablelookupbyrow(var_a9236f789910bfc8, var_11d4fa2fb1e1b96a, 1), #id: var_966fdaea42c2c8ab
        };
        level.var_8e8450103b4f5ede[level.var_d8b12a81b34d92f[var_966fdaea42c2c8ab].ref] = var_966fdaea42c2c8ab;
        var_5795cf1bf8da9e5a[var_6737609a708cf45a] = level.var_d8b12a81b34d92f[var_966fdaea42c2c8ab];
      }

      var_c11ba6478516ca12 = tablelookupbyrow(var_a9236f789910bfc8, var_b1b84c0f6b0191e8, 4);

      if(var_c11ba6478516ca12) {
        splash_ref = getscriptbundlefieldvalue(var_c11ba6478516ca12, #"splashref");
      }

      level.var_d8b12a81b34d92f[var_61f2a0f9a8de6641] = {
        #var_8321b1d803f5e1a1: var_8321b1d803f5e1a1, #var_eacdda776d026fe6: var_eacdda776d026fe6, #challenges: var_5795cf1bf8da9e5a, #var_b5fc66c6d4a92f4c: 1, #splash_ref: splash_ref, #ref: tablelookupbyrow(var_a9236f789910bfc8, var_b1b84c0f6b0191e8, 1), #id: var_61f2a0f9a8de6641
      };
      level.var_8e8450103b4f5ede[level.var_d8b12a81b34d92f[var_61f2a0f9a8de6641].ref] = var_61f2a0f9a8de6641;

      if(var_f428fa81c0d3bfc) {
        var_f428fa81c0d3bfc.next = level.var_d8b12a81b34d92f[var_61f2a0f9a8de6641];
      }

      var_a7c57d2dda7f34f8[var_30a060fa72384848] = level.var_d8b12a81b34d92f[var_61f2a0f9a8de6641];
      var_f428fa81c0d3bfc = level.var_d8b12a81b34d92f[var_61f2a0f9a8de6641];
    }

    level.var_d8b12a81b34d92f[var_eacdda776d026fe6] = {
      #var_8321b1d803f5e1a1: var_8321b1d803f5e1a1, #quests: var_a7c57d2dda7f34f8, #var_b5fc66c6d4a92f4c: 1, #ref: var_b2fed3a5b121cb14, #id: var_eacdda776d026fe6
    };
    level.var_8e8450103b4f5ede[var_b2fed3a5b121cb14] = var_eacdda776d026fe6;
    level.var_44a7bb8d4ccc1ade[var_eacdda776d026fe6] = level.var_d8b12a81b34d92f[var_eacdda776d026fe6];
  }
}

function function_4c47d17592ca6d84(player) {
  return player.var_a1bb7e25335e7165.ref ?? #"";
}

function function_b9ed51e3796b977d(player, quest_ref) {
  var_7df69d66d51f7524 = level.var_8e8450103b4f5ede[quest_ref];

  if(!var_7df69d66d51f7524) {
    assertmsg("<dev string:x150>" + getxhashsourcename(quest_ref) + "<dev string:x19c>");
    return;
  }

  var_bfd8c8ebd4981224 = level.var_d8b12a81b34d92f[var_7df69d66d51f7524].var_8321b1d803f5e1a1;
  var_b9870f8832b55167 = player.var_a1bb7e25335e7165.var_8321b1d803f5e1a1 ?? 0;

  if(var_bfd8c8ebd4981224 != var_b9870f8832b55167) {
    return player getplayerdata(level.var_6f9b00680ed002d8, "actComplete", var_bfd8c8ebd4981224);
  }

  return player.var_1c777cb22064fec7[var_7df69d66d51f7524];
}

function function_95e92b616270f44(player, var_56166ecf5910fc08) {
  var_56166ecf5910fc08 = getxhash(var_56166ecf5910fc08);
  var_c6012831057b07aa = level.var_8e8450103b4f5ede[var_56166ecf5910fc08];

  if(!var_c6012831057b07aa) {
    assertmsg("<dev string:x19f>" + getxhashsourcename(var_56166ecf5910fc08) + "<dev string:x19c>");
    return false;
  }

  if(!isDefined(player.var_d089f78526dfff01[var_c6012831057b07aa])) {
    assertmsg("<dev string:x1dc>" + getxhashsourcename(var_56166ecf5910fc08) + "<dev string:x19c>");
    return false;
  }

  return player.var_d089f78526dfff01[var_c6012831057b07aa] >= level.var_d8b12a81b34d92f[var_c6012831057b07aa].var_b5fc66c6d4a92f4c;
}

function private function_3a0d054fd55e24b8(params) {
  assert(isPlayer(self));
  player = self;
  var_c6012831057b07aa = params.id;

  if(var_c6012831057b07aa) {
    logstring("[OB_QUESTS] Player " + (player.name ?? "<" + player.guid + ">") + " AE pushback complete " + var_c6012831057b07aa);
    player utility::ent_flag_set("ae_quest_complete_" + var_c6012831057b07aa);

    if(isDefined(player.var_d089f78526dfff01[var_c6012831057b07aa])) {
      player setclientomnvar("ui_ob_quest_complete", var_c6012831057b07aa);
      player setclientomnvar("ui_ob_quest_complete_next", 0);
      player.var_d089f78526dfff01[var_c6012831057b07aa] = int(level.var_d8b12a81b34d92f[var_c6012831057b07aa].var_b5fc66c6d4a92f4c);
      utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, level.var_d8b12a81b34d92f[var_c6012831057b07aa].ref, 0);
    }
  }
}

function private function_7d94995331621e0d(player, var_56166ecf5910fc08, increase = 1) {
  var_56166ecf5910fc08 = getxhash(var_56166ecf5910fc08);
  var_c6012831057b07aa = level.var_8e8450103b4f5ede[var_56166ecf5910fc08];

  if(!var_c6012831057b07aa) {
    assertmsg("<dev string:x215>" + getxhashsourcename(var_56166ecf5910fc08) + "<dev string:x19c>");
    return;
  }

  if(!isDefined(player.var_d089f78526dfff01[var_c6012831057b07aa])) {
    return;
  }

  prevvalue = player.var_d089f78526dfff01[var_c6012831057b07aa];
  player.var_d089f78526dfff01[var_c6012831057b07aa] += increase;

  if(player.var_d089f78526dfff01[var_c6012831057b07aa] >= level.var_d8b12a81b34d92f[var_c6012831057b07aa].var_b5fc66c6d4a92f4c && prevvalue < player.var_d089f78526dfff01[var_c6012831057b07aa]) {
    logstring("[OB_QUESTS] Player " + (player.name ?? "<" + player.guid + ">") + " progress challenge complete " + var_c6012831057b07aa);

    if(player utility::ent_flag("active_ob_quest_progress_fetched_initial")) {
      player setclientomnvar("ui_ob_quest_complete", var_c6012831057b07aa);
      player setclientomnvar("ui_ob_quest_complete_next", 0);
    }
  }

  var_fafa244baf7f8c5e = 1;

  foreach(challenge in player.var_a1bb7e25335e7165.challenges) {
    if(player.var_d089f78526dfff01[challenge.id] < challenge.var_b5fc66c6d4a92f4c) {
      var_fafa244baf7f8c5e = 0;
      break;
    }
  }

  if(var_fafa244baf7f8c5e) {
    logstring("[OB_QUESTS] Player ", player.name ?? "<" + player.guid + ">", " completed quest ", player.var_a1bb7e25335e7165.id);

    if(player.var_a1bb7e25335e7165.splash_ref) {
      player thread hud_message::showsplash(player.var_a1bb7e25335e7165.splash_ref, undefined, undefined, undefined, 1);
    }

    var_4d0c7ecb1ed568e2 = player.var_a1bb7e25335e7165.challenges;

    if(!isDefined(player.var_1c777cb22064fec7)) {
      player.var_1c777cb22064fec7 = [];
    }

    player.var_1c777cb22064fec7[player.var_a1bb7e25335e7165.id] = 1;
    var_893263b2a5c86a3f = player function_99f7966697c31b41(player.var_a1bb7e25335e7165.id);

    if(!isDefined(var_893263b2a5c86a3f)) {
      logstring("[OB_QUESTS] Player ", player.name ?? "<" + player.guid + ">", " completed available acts");
      player thread function_cd8f0b0a0d949296();
      player.var_7cdaffa8a540311b = 1;
      player setclientomnvar("ui_ob_quest_complete", var_c6012831057b07aa);
      player setclientomnvar("ui_ob_quest_complete_next", -1);

      if(player.var_a1bb7e25335e7165) {
        player thread callback::callback(#"hash_f50f3f6010364e5f", {
          #questid: player.var_a1bb7e25335e7165.id, #quest: player.var_a1bb7e25335e7165
        });
      }

      return;
    }

    player setclientomnvar("ui_ob_quest_complete", var_c6012831057b07aa);
    player setclientomnvar("ui_ob_quest_complete_next", var_893263b2a5c86a3f.id);
    player.var_a1bb7e25335e7165 = var_893263b2a5c86a3f;
    player.var_d089f78526dfff01 = [];

    foreach(challenge in player.var_a1bb7e25335e7165.challenges) {
      player.var_d089f78526dfff01[challenge.id] = 0;
    }

    player thread function_b2b4f660634c8712(player.var_a1bb7e25335e7165.id, 0, var_4d0c7ecb1ed568e2);
    return;
  }

  player thread function_cd8f0b0a0d949296();
}

function private function_99f7966697c31b41(questid) {
  quest = level.var_d8b12a81b34d92f[questid];
  assert(isPlayer(self));
  assert(quest);
  player = self;
  var_9785d7c5178d44bf = function_f6363c71d98347da();
  var_2aea4d53bf553af2 = quest.next.id ?? 0;
  var_d9a3cc2116a65543 = quest.next.var_8321b1d803f5e1a1 ?? -1;

  if(var_d9a3cc2116a65543 > level.var_c4d57d774e5f2d68) {
    var_d9a3cc2116a65543 = -1;
  }

  if(var_d9a3cc2116a65543 != quest.var_8321b1d803f5e1a1) {
    logstring("[OB_QUESTS] Player ", player.name ?? "<" + player.guid + ">", " completed act ", quest.var_8321b1d803f5e1a1);
    player setplayerdata(level.var_6f9b00680ed002d8, "actComplete", quest.var_8321b1d803f5e1a1, 1);
    player function_432458e83a394206(4);
    var_2aea4d53bf553af2 = 0;
    var_d9a3cc2116a65543 = int(max(0, var_d9a3cc2116a65543));
    var_33ddbb7494c3706e = var_d9a3cc2116a65543;

    while(player getplayerdata(level.var_6f9b00680ed002d8, "actComplete", var_d9a3cc2116a65543)) {
      logstring("[OB_QUESTS] Player ", player.name ?? "<" + player.guid + ">", " skipping completed act ", var_d9a3cc2116a65543);

      if(var_d9a3cc2116a65543 < level.var_c4d57d774e5f2d68) {
        var_d9a3cc2116a65543++;
      } else {
        var_d9a3cc2116a65543 = 0;
      }

      if(var_d9a3cc2116a65543 == var_33ddbb7494c3706e) {
        player setplayerdata(level.var_6f9b00680ed002d8, "activeQuestAct", level.var_c4d57d774e5f2d68);
        player function_432458e83a394206(4);
        var_d9a3cc2116a65543 = -1;
        break;
      }
    }

    foreach(act in var_9785d7c5178d44bf) {
      if(act.var_8321b1d803f5e1a1 == var_d9a3cc2116a65543) {
        logstring("[OB_QUESTS] Player ", player.name ?? "<" + player.guid + ">", " resuming act ", var_d9a3cc2116a65543);
        var_2aea4d53bf553af2 = player getplayerdata(level.var_6f9b00680ed002d8, "activeQuestId", var_d9a3cc2116a65543);

        if(var_2aea4d53bf553af2 == 0) {
          var_2aea4d53bf553af2 = act.quests[0].id;
        }

        break;
      }
    }
  }

  var_893263b2a5c86a3f = level.var_d8b12a81b34d92f[var_2aea4d53bf553af2];
  return var_893263b2a5c86a3f;
}

function private function_a96ed90a51781e04(params) {
  if(self iscodcaster() || isai(self)) {
    return;
  }

  if(self.sessionuimemberindex < 0) {
    return;
  }

  thread function_c5683108972c9102();

  thread function_b2b4f660634c8712(undefined);
}

function private player_ae_completion_wait(var_4d0c7ecb1ed568e2) {
  self notify(#"hash_7c9bfebf29da6e12");
  self endon(#"hash_7c9bfebf29da6e12");
  assert(isPlayer(self));
  self endon(#"disconnect");
  self endon(#"player_ae_completion_wait");
  var_3bcc78fbcac94025 = "";

  foreach(challenge in var_4d0c7ecb1ed568e2) {
    var_3bcc78fbcac94025 = var_3bcc78fbcac94025 + challenge.id + " ";
  }

  logstring("[OB_QUESTS] " + (self.name ?? "<player>") + " wait AE complete " + var_3bcc78fbcac94025);

  foreach(challenge in var_4d0c7ecb1ed568e2) {
    utility::ent_flag_wait("ae_quest_complete_" + challenge.id);
    utility::ent_flag_clear("ae_quest_complete_" + challenge.id, 1);
  }

  self notify(#"player_ae_completion_wait");
}

function private function_b2b4f660634c8712(var_7df69d66d51f7524 = undefined, var_c31a8c5421cfc900 = 0, var_4d0c7ecb1ed568e2 = undefined) {
  self notify(#"hash_93bb2f3545ec69f0");
  self endon(#"hash_93bb2f3545ec69f0");
  assert(isPlayer(self));
  self endon(#"disconnect");
  var_a4b51f9f2ed33013 = !isDefined(var_7df69d66d51f7524);
  var_75efe7f13a643785 = 0;
  var_7023e45bc277bbc6 = 0;

  var_7023e45bc277bbc6 = function_81908bbb175c5e60();

  var_af656a031fe40ffb = function_16fc6320b8721acf() || var_7023e45bc277bbc6;

  if(var_4d0c7ecb1ed568e2) {
    if(function_16fc6320b8721acf()) {
      thread player_ae_completion_wait(var_4d0c7ecb1ed568e2);
      result = utility::waittill_any_timeout(10, "player_ae_completion_wait");
      self notify(#"player_ae_completion_wait");

      if(result && result == "timeout") {
        logstring("[OB_QUESTS] " + (self.name ?? "<player>") + " wait AE TIMEOUT");
      }
    } else {
      wait 1;
    }
  }

  var_bfd8c8ebd4981224 = self getplayerdata(level.var_6f9b00680ed002d8, "activeQuestAct");

  if(var_7df69d66d51f7524 && isDefined(level.var_d8b12a81b34d92f[var_7df69d66d51f7524].var_8321b1d803f5e1a1)) {
    var_21013a4d982d402c = level.var_d8b12a81b34d92f[var_7df69d66d51f7524].var_8321b1d803f5e1a1;

    if(var_21013a4d982d402c != var_bfd8c8ebd4981224) {
      logstring("[OB_QUESTS] " + (self.name ?? "<player>") + " switched active act from " + var_bfd8c8ebd4981224 + " to " + var_21013a4d982d402c);
      self setplayerdata(level.var_6f9b00680ed002d8, "activeQuestAct", var_21013a4d982d402c);
      var_bfd8c8ebd4981224 = self getplayerdata(level.var_6f9b00680ed002d8, "activeQuestAct");
      var_a4b51f9f2ed33013 = 1;
    }
  }

  if(!var_7df69d66d51f7524) {
    var_7df69d66d51f7524 = self getplayerdata(level.var_6f9b00680ed002d8, "activeQuestId", var_bfd8c8ebd4981224);
    logstring("[OB_QUESTS] " + (self.name ?? "<player>") + " connected with active quest " + var_7df69d66d51f7524);
    var_7df69d66d51f7524 = getdvarint(@ "hash_a0abc52b28d7ceb6", var_7df69d66d51f7524);

    if(var_7df69d66d51f7524 == 0) {
      var_7df69d66d51f7524 = getdvarint(@ "hash_8d5fce1bf41dd15f", 67152);
    }
  }

  var_43943766151a09b3 = self getplayerdata(level.var_6f9b00680ed002d8, "actIntroVoPlayed", var_bfd8c8ebd4981224);

  if(!var_43943766151a09b3) {
    thread function_221f229b0d1df1e(var_bfd8c8ebd4981224);
    self setplayerdata(level.var_6f9b00680ed002d8, "actIntroVoPlayed", var_bfd8c8ebd4981224, 1);
  }

  var_bc8be23dac8200f7 = var_7df69d66d51f7524;
  var_35f66cb2f6796707 = self getplayerdata(level.var_6f9b00680ed002d8, "activeQuestId", var_bfd8c8ebd4981224);
  self setplayerdata(level.var_6f9b00680ed002d8, "activeQuestId", var_bfd8c8ebd4981224, var_bc8be23dac8200f7);
  self setplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", self.sessionuimemberindex, "missions", 0, "challengeID", var_bc8be23dac8200f7);

  if(var_35f66cb2f6796707 != var_bc8be23dac8200f7 || var_c31a8c5421cfc900) {
    logstring("[OB_QUESTS] " + (self.name ?? "<player>") + " switched active quest from " + var_35f66cb2f6796707 + " to " + var_bc8be23dac8200f7);
    self function_432458e83a394206(4);

    if(var_af656a031fe40ffb && (var_c31a8c5421cfc900 || var_7023e45bc277bbc6)) {
      function_52d6a5c1fa775669(var_bc8be23dac8200f7, var_35f66cb2f6796707 ? var_35f66cb2f6796707 : self.var_a1bb7e25335e7165.id ?? 0);
      var_75efe7f13a643785 = 1;
    }
  }

  if(var_af656a031fe40ffb && var_a4b51f9f2ed33013 && !var_75efe7f13a643785) {
    function_52d6a5c1fa775669(var_bc8be23dac8200f7);
    var_75efe7f13a643785 = 1;
  }

  if(self.var_a1bb7e25335e7165 && var_bc8be23dac8200f7 && self.var_a1bb7e25335e7165.id != var_bc8be23dac8200f7) {
    thread callback::callback(#"hash_f50f3f6010364e5f", {
      #questid: self.var_a1bb7e25335e7165.id, #quest: self.var_a1bb7e25335e7165
    });
  }

  self.var_a1bb7e25335e7165 = level.var_d8b12a81b34d92f[var_bc8be23dac8200f7];

  if(!self.var_a1bb7e25335e7165) {
    if(var_bc8be23dac8200f7 != 0) {
      logstring("[OB_QUESTS] " + (self.name ?? "<player>") + " invalid quest ID:" + var_bc8be23dac8200f7);

      iprintlnbold("<dev string:x25b>" + (self.name ?? "<dev string:x268>") + "<dev string:x271>" + var_bc8be23dac8200f7);
    }

    return;
  }

  logstring("[OB_QUESTS] Player ", self.name ?? "<player>", " started quest ", self.var_a1bb7e25335e7165.id);
  self.var_1c777cb22064fec7 = [];
  act = level.var_d8b12a81b34d92f[self.var_a1bb7e25335e7165.var_eacdda776d026fe6];

  for(var_9c3b47fc1d714f47 = 0; var_9c3b47fc1d714f47 < act.quests.size; var_9c3b47fc1d714f47++) {
    quest = act.quests[var_9c3b47fc1d714f47];

    if(quest.id == var_bc8be23dac8200f7) {
      break;
    }

    self.var_1c777cb22064fec7[quest.id] = 1;
  }

  self.var_d089f78526dfff01 = [];

  foreach(challenge in self.var_a1bb7e25335e7165.challenges) {
    self.var_d089f78526dfff01[challenge.id] = 0;
  }

  var_538c0694c880e740 = utility::callsharedfunc(#"squad_utility", #"getsquadmembers");

  if(var_538c0694c880e740.size == 0) {
    var_538c0694c880e740[0] = self;
  }

  foreach(var_87ce84f7491cc3ff in var_538c0694c880e740) {
    for(var_a141a22594165517 = 0; var_a141a22594165517 < 8; var_a141a22594165517++) {
      var_87ce84f7491cc3ff setplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", self.sessionuimemberindex, "missions", 0, "challengeProgress", var_a141a22594165517, 0);
    }
  }

  thread callback::callback(#"hash_2689c7dba834e42a", {
    #questid: var_bc8be23dac8200f7, #quest: self.var_a1bb7e25335e7165
  });
  function_a93373a710abb4fe(1, 1, 1);
}

function private function_221f229b0d1df1e(var_9d43bbc843ca317a) {
  self endon(#"disconnect");
  utility::ent_flag_wait("ob_infil_boots_on_ground");
  wait 10;
  var_2d96658ceae70e42 = var_9d43bbc843ca317a + 1;
  level overlord::playconversation("vo_wlin_intro_act" + var_2d96658ceae70e42, [self]);
}

function private function_16fc6320b8721acf() {
  if(isdedicatedserver() && level.onlinegame) {
    return true;
  }

  return false;
}

function private function_a93373a710abb4fe(force = 0, var_18f6a3cff686bd70 = 1, var_124773ac9e982c89 = 0) {
  assert(isPlayer(self));
  self endon(#"disconnect");

  if(function_16fc6320b8721acf()) {
    if(force || (self.var_2bd608a223f1eb17 ?? 0) == 0 || gettime() - self.var_2bd608a223f1eb17 >= 60000) {
      if(!isDefined(self.active_ob_quest_progress_fetched)) {
        self.active_ob_quest_progress_fetched = [];
      }

      self.var_2bd608a223f1eb17 = gettime();
      utility::ent_flag_clear("active_ob_quest_progress_fetched");

      foreach(challenge in self.var_a1bb7e25335e7165.challenges) {
        self function_fdf029c4be6546a3(challenge.id);

        if(!isDefined(self.active_ob_quest_progress_fetched[challenge.id])) {
          self.active_ob_quest_progress_fetched[challenge.id] = {};
        }

        self.active_ob_quest_progress_fetched[challenge.id].var_321c7f76571b5eb1 = 1;

        if(var_18f6a3cff686bd70) {
          self.active_ob_quest_progress_fetched[challenge.id].var_18f6a3cff686bd70 = 1;
        }

        if(var_124773ac9e982c89) {
          self.active_ob_quest_progress_fetched[challenge.id].var_124773ac9e982c89 = 1;
        }
      }

      utility::ent_flag_wait("active_ob_quest_progress_fetched");
    }
  } else {
    utility::ent_flag_set("active_ob_quest_progress_fetched");
  }

  utility::ent_flag_set("active_ob_quest_progress_fetched_initial");
  thread function_cd8f0b0a0d949296();
}

function private function_35c8829a652c7bee(params) {
  if(isDefined(self.var_d089f78526dfff01[params.achievementid])) {
    var_bae25120f542fd79 = playerachievements::function_a550b9c75bcbee5e("progress");

    foreach(progress_value in params.progressdata.progress_values) {
      if(progress_value.progress_id == var_bae25120f542fd79) {
        if(self.active_ob_quest_progress_fetched[params.achievementid].var_321c7f76571b5eb1) {
          self.active_ob_quest_progress_fetched[params.achievementid].var_b8739f85c673c81b = progress_value.progress;

          if(self.active_ob_quest_progress_fetched[params.achievementid].var_18f6a3cff686bd70) {
            self.var_d089f78526dfff01[params.achievementid] = progress_value.progress;
            target = int(level.var_d8b12a81b34d92f[params.achievementid].var_b5fc66c6d4a92f4c ?? 0);

            if(target && progress_value.progress && int(progress_value.progress) >= target) {
              utility::ent_flag_set("ae_quest_complete_" + params.achievementid);
            }

            self.active_ob_quest_progress_fetched[params.achievementid].var_18f6a3cff686bd70 = undefined;
          }

          if(self.active_ob_quest_progress_fetched[params.achievementid].var_124773ac9e982c89) {
            utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", self, level.var_d8b12a81b34d92f[params.achievementid].ref, 0);
            self.active_ob_quest_progress_fetched[params.achievementid].var_124773ac9e982c89 = undefined;
          }

          self.active_ob_quest_progress_fetched[params.achievementid].var_321c7f76571b5eb1 = undefined;
        }
      }
    }
  }

  complete = 1;

  foreach(Fetch in self.active_ob_quest_progress_fetched) {
    if(Fetch.var_321c7f76571b5eb1) {
      complete = 0;
      break;
    }
  }

  if(complete) {
    utility::ent_flag_set("active_ob_quest_progress_fetched");

    var_2c712ed15e30744d = self.active_ob_quest_progress_fetched;

    self.active_ob_quest_progress_fetched = undefined;

    self.active_ob_quest_progress_fetched = var_2c712ed15e30744d;
  }
}

function private function_cd8f0b0a0d949296(var_b33e5936ca4997fa = 1) {
  assert(isPlayer(self));
  var_538c0694c880e740 = utility::callsharedfunc(#"squad_utility", #"getsquadmembers");

  if(var_538c0694c880e740.size == 0) {
    var_538c0694c880e740[0] = self;
  }

  foreach(var_87ce84f7491cc3ff in var_538c0694c880e740) {
    if(!var_87ce84f7491cc3ff isconnected()) {
      continue;
    }

    if(var_b33e5936ca4997fa && var_87ce84f7491cc3ff != self) {
      continue;
    }

    dirty = 0;

    foreach(member in var_538c0694c880e740) {
      if(member.sessionuimemberindex < 0) {
        return;
      }

      if(!member.var_a1bb7e25335e7165) {
        continue;
      }

      entnum = member getentitynumber();
      questid = member.var_a1bb7e25335e7165.id;

      if(var_87ce84f7491cc3ff getplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", member.sessionuimemberindex, "clientNum") != entnum) {
        dirty = 1;
        var_87ce84f7491cc3ff setplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", member.sessionuimemberindex, "clientNum", entnum);
      }

      if(var_87ce84f7491cc3ff getplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", member.sessionuimemberindex, "missions", 0, "challengeID") != questid) {
        dirty = 1;
        var_87ce84f7491cc3ff setplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", member.sessionuimemberindex, "missions", 0, "challengeID", questid);
      }

      foreach(var_36535aba8d3128e4, challenge in member.var_a1bb7e25335e7165.challenges) {
        progress = member.var_d089f78526dfff01[challenge.id];

        if(var_87ce84f7491cc3ff getplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", member.sessionuimemberindex, "missions", 0, "challengeProgress", var_36535aba8d3128e4) != progress) {
          dirty = 1;
          var_87ce84f7491cc3ff setplayerdata(level.var_6f9b00680ed002d8, "squadPMCMissionGroups", member.sessionuimemberindex, "missions", 0, "challengeProgress", var_36535aba8d3128e4, progress);
        }
      }
    }

    if(dirty) {
      var_87ce84f7491cc3ff function_432458e83a394206(4);
    }
  }
}

function private function_1da22972ba25bc1f(param) {
  self notify(#"hash_3d4eb6de2a51e35f");
  self endon(#"hash_3d4eb6de2a51e35f");
  self endon(#"disconnect");
  var_538c0694c880e740 = utility::callsharedfunc(#"squad_utility", #"getsquadmembers");

  foreach(member in var_538c0694c880e740) {
    member thread function_a93373a710abb4fe();
  }

  foreach(member in var_538c0694c880e740) {
    member utility::ent_flag_wait("active_ob_quest_progress_fetched");
  }

  thread function_cd8f0b0a0d949296();
}

function private function_8b2e5839b9793117(params) {
  players = [];

  if(self == level) {
    players = level.players;
  } else if(isPlayer(self)) {
    players = [self];
  }

  foreach(player in players) {
    iprintlnbold("[OB_QUESTS] Debug: Forcing quest ID " + params[0] + " for player " + (player.name ?? "<player>"));
    player thread function_b2b4f660634c8712(int(params[0]), 1);
  }
}

function private function_f6363c71d98347da() {
  return level.var_44a7bb8d4ccc1ade ?? [];
}

function private function_264b961ee4c83a04(var_a6dd379410a724e8, var_da0ef21a9707348f) {
  challenges = [];

  if(!isarray(var_da0ef21a9707348f)) {
    var_da0ef21a9707348f = [var_da0ef21a9707348f];
  }

  if(level.var_d8b12a81b34d92f[var_a6dd379410a724e8].quests) {
    foreach(quest in level.var_d8b12a81b34d92f[var_a6dd379410a724e8].quests) {
      if(quest.id && arraycontains(var_da0ef21a9707348f, quest.id)) {
        continue;
      }

      foreach(challenge in quest.challenges) {
        challenges[challenges.size] = int(challenge.id);
      }
    }
  }

  return challenges;
}

function private function_52d6a5c1fa775669(var_df4780164b035ff3, var_36ca03c2f20c1b56) {
  self notify(#"hash_f862fd210caa0e69");
  self endon(#"hash_f862fd210caa0e69");
  assert(isPlayer(self));
  player = self;
  activate = [];
  deactivate = [];

  if(var_36ca03c2f20c1b56) {
    var_9785d7c5178d44bf = function_f6363c71d98347da();

    foreach(id, act in var_9785d7c5178d44bf) {
      foreach(quest in act.quests) {
        if(quest.id == var_36ca03c2f20c1b56) {
          deactivate = function_264b961ee4c83a04(id, var_df4780164b035ff3);
          break;
        }
      }

      if(deactivate.size > 0) {
        break;
      }
    }
  }

  if(var_df4780164b035ff3) {
    newquest = level.var_d8b12a81b34d92f[var_df4780164b035ff3];

    if(newquest) {
      foreach(challenge in newquest.challenges) {
        activate[activate.size] = int(challenge.id);
      }
    }
  }

  assert(activate.size <= 50, "<dev string:x284>");
  assert(deactivate.size <= 50, "<dev string:x2e5>");
  player function_bde34fdb433f6ece(undefined, deactivate);
  player function_bde34fdb433f6ece(activate, undefined);
}

function private function_c5683108972c9102() {
  self notify(#"hash_8167495a7aa6c118");
  self endon(#"hash_8167495a7aa6c118");
  assert(isPlayer(self));
  player = self;
  player endon(#"disconnect");
  var_8da18f8e75efa196 = gettime();

  while(true) {
    wait 1;

    if(getdvarint(@ "hash_c420c8db5e4992a4", 0) == 0) {
      if(player.var_21809754521d8530) {
        player.var_21809754521d8530 destroy();
        player.var_21809754521d8530 = undefined;
      }

      continue;
    }

    if(!player.var_21809754521d8530) {
      hudelem = newclienthudelem(player);
      hudelem.alignx = "<dev string:x348>";
      hudelem.aligny = "<dev string:x34d>";
      hudelem.x = 50;
      hudelem.y = 50;
      hudelem.foreground = 1;
      hudelem.color = (1, 1, 1);
      hudelem.fontscale = 1.25;
      hudelem.scramblerdisabled = 1;
      player.var_21809754521d8530 = hudelem;
    }

    msg = "<dev string:x351>";
    var_538c0694c880e740 = player utility::callsharedfunc(#"squad_utility", #"getsquadmembers");

    foreach(member in var_538c0694c880e740) {
      if(member.sessionuimemberindex < 0) {
        continue;
      }

      locationname = namespace_70be3ee5d94921c2::function_5879d8d77ddcbe6e(member.origin) ?? "<dev string:x35e>";
      questid = player getplayerdata(level.var_6f9b00680ed002d8, "<dev string:x35f>", member.sessionuimemberindex, "<dev string:x375>", 0, "<dev string:x37e>");

      if(questid) {
        questname = getxhashsourcename(level.var_d8b12a81b34d92f[questid].ref);
        msg += "<dev string:x38a>" + questname + "<dev string:x38d>" + member.name + "<dev string:x392>" + locationname + "<dev string:x397>";
      } else {
        msg += "<dev string:x399>" + member.name + "<dev string:x392>" + locationname + "<dev string:x397>";
      }

      foreach(var_36535aba8d3128e4, challenge in member.var_a1bb7e25335e7165.challenges) {
        if(!challenge.id) {
          continue;
        }

        if(member != player && getdvarint(@ "hash_c420c8db5e4992a4", 0) < 2) {
          continue;
        }

        challengename = getxhashsourcename(level.var_d8b12a81b34d92f[challenge.id].ref);
        progress = player getplayerdata(level.var_6f9b00680ed002d8, "<dev string:x35f>", member.sessionuimemberindex, "<dev string:x375>", 0, "<dev string:x3b1>", var_36535aba8d3128e4);
        var_1978737d6a97a3e7 = player.active_ob_quest_progress_fetched[challenge.id].var_b8739f85c673c81b;
        target = int(level.var_d8b12a81b34d92f[challenge.id].var_b5fc66c6d4a92f4c);
        var_3248137ad495505f = progress >= target ? "<dev string:x3c3>" : "<dev string:x3c7>";
        msg += "<dev string:x3cc>" + var_3248137ad495505f + "<dev string:x3d1>" + progress + "<dev string:x3d5>" + target + "<dev string:x3d7>";

        if(isDefined(var_1978737d6a97a3e7)) {
          msg += "<dev string:x3db>" + var_1978737d6a97a3e7 + "<dev string:x3d5>" + target + "<dev string:x3d7>";
        }

        msg += challengename + "<dev string:x397>";
      }
    }

    msg = getsubstr(msg, 0, 1023);
    player.var_21809754521d8530 setdevtext(msg);

    if(var_8da18f8e75efa196 + 5000 <= gettime() && !player.var_7cdaffa8a540311b) {
      var_8da18f8e75efa196 = gettime();
      player thread function_a93373a710abb4fe(1, 1, 1);
    }
  }
}

function private function_fa6ff7b4bee6ad06() {
  level waittill(#"player_spawned");
  var_f44958fe12ff1ea4 = getdvarint(@ "hash_8579cf9aec96403b", 0) != 0;
  var_675dbda2a595e563 = getdvarint(@ "hash_2bf6d08872eac6ce", 0) != 0;

  if(!var_f44958fe12ff1ea4 && !var_675dbda2a595e563) {
    return;
  }

  var_9785d7c5178d44bf = function_f6363c71d98347da();
  var_9d43bbc843ca317a = 0;
  var_fb1b17cf70885602 = 0;

  if(var_675dbda2a595e563) {
    logstring("<dev string:x3e0>");
  }

  foreach(act in var_9785d7c5178d44bf) {
    var_9d43bbc843ca317a++;
    questindex = 0;

    foreach(quest in act.quests) {
      questindex++;
      var_74ccd9655781ce23 = questindex < 10 ? "<dev string:x3fa>" + questindex : "<dev string:x35e>" + questindex;

      if(var_f44958fe12ff1ea4) {
        devgui::add_devgui_command("<dev string:x3fc>" + var_9d43bbc843ca317a + "<dev string:x40a>" + var_74ccd9655781ce23, "<dev string:x412>" + quest.id, var_fb1b17cf70885602);
      }

      if(var_675dbda2a595e563) {
        logstring("<dev string:x436>" + var_9d43bbc843ca317a + "<dev string:x40a>" + var_74ccd9655781ce23 + "<dev string:x450>" + quest.id + "<dev string:x477>");
      }

      var_fb1b17cf70885602++;
    }
  }

  if(var_675dbda2a595e563) {
    logstring("<dev string:x47d>");
  }
}

function private function_81908bbb175c5e60() {
  if(getdvarint(@ "force_ranking", 0) && getdvarint(@ "force_challenges", 0)) {
    return 1;
  }

  return 0;
}

# /