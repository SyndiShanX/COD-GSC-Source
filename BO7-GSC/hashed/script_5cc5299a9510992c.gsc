/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cc5299a9510992c.gsc
**********************************************/

#using script_1ade2fa7cae9593d;
#using script_76a9469bdb2c8bb1;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\values;

#namespace emote;

function private function_b4ed2fe24e3ab836() {
  if(!isDefined(level.enableemotes)) {
    gametypeenabled = isDefined(level.gametypebundle) && level.gametypebundle.enableemotes;
    dvarenabled = getdvarint(@ "emote_enabled", 0);
    var_859c71bff84e3e41 = level.var_2365b8b3e3338fa1.size > 0;
    level.enableemotes = gametypeenabled && dvarenabled && var_859c71bff84e3e41;
  }

  return level.enableemotes;
}

function function_f881ff5e4bf78f33() {
  if(isbot(self)) {
    return false;
  }

  if(istestclient(self)) {
    return false;
  }

  if(!function_b4ed2fe24e3ab836()) {
    return false;
  }

  return true;
}

function function_192b5b9454e6e45d() {
  var_a6e8d9ee257ef399 = level.var_2365b8b3e3338fa1.size;
  var_36c05ae8eab26280 = [];

  for(i = 0; i < 5 && i < 50; i++) {
    randomnum = randomint(var_a6e8d9ee257ef399);

    if(!arraycontains(var_36c05ae8eab26280, randomnum)) {
      var_36c05ae8eab26280[i] = randomnum;
    }
  }

  return var_36c05ae8eab26280;
}

function function_e2ecf094f8c263c8() {
  if(getdvarint(@ "hash_5a9af98eef0e266c", 0) == 0) {
    return 0;
  }

  self function_205a64f1accda4f7();
  var_36c05ae8eab26280 = function_192b5b9454e6e45d();
  emotereflist = [];
  count = 0;

  foreach(key, value in level.var_2365b8b3e3338fa1) {
    if(arraycontains(var_36c05ae8eab26280, count)) {
      emotereflist[emotereflist.size] = level.var_2365b8b3e3338fa1[key];
    }

    count++;
  }

  self.var_3418ca1423e0fc6d = emotereflist;

  for(i = 0; i < emotereflist.size; i++) {
    self giveloadoutemote(emotereflist[i].emote);
  }

  return 1;
}

function function_3abfe2dea26d0fc5() {
  if(getdvarint(@ "hash_19c43a6af325f2a9", 0) == 0) {
    return 0;
  }

  self function_205a64f1accda4f7();

  if(!isDefined(level.var_d12ac7a598605bf9)) {
    level.var_d12ac7a598605bf9 = function_192b5b9454e6e45d();
  }

  emotereflist = [];
  count = 0;

  foreach(key, value in level.var_2365b8b3e3338fa1) {
    if(arraycontains(level.var_d12ac7a598605bf9, count)) {
      emotereflist[emotereflist.size] = level.var_2365b8b3e3338fa1[key];
    }

    count++;
  }

  self.var_3418ca1423e0fc6d = emotereflist;

  for(i = 0; i < emotereflist.size; i++) {
    self giveloadoutemote(emotereflist[i].emote);
  }

  return 1;
}

function function_8352e283a18190a1() {
  if(getdvarint(@ "hash_3167ff41b7e15145", 0) == 0) {
    return 0;
  }

  self function_205a64f1accda4f7();
  return 1;
}

function function_28e5f0e36bbfc160() {
  if(!function_b4ed2fe24e3ab836()) {
    return 0;
  }

  if(getdvarint(@ "hash_ff07a78ec4f2b7f9", -1) == self getentitynumber()) {
    return 1;
  } else if(function_8352e283a18190a1()) {
    return 1;
  } else if(function_3abfe2dea26d0fc5()) {
    return 1;
  } else if(function_e2ecf094f8c263c8()) {
    return 1;
  }

  return 0;
}

function function_c00aba39da172062(emotereflist) {
  if(function_28e5f0e36bbfc160()) {
    return;
  }

  if(!function_f881ff5e4bf78f33()) {
    return;
  }

  self function_205a64f1accda4f7();
  assert(emotereflist.size == 5, "<dev string:x24>" + emotereflist.size + "<dev string:x4c>" + 5 + "<dev string:x59>");
  self.var_3418ca1423e0fc6d = emotereflist;

  for(i = 0; i < emotereflist.size; i++) {
    self giveloadoutemote(emotereflist[i].emote);
  }
}

function create_customization() {
  if(!function_f881ff5e4bf78f33()) {
    return;
  }

  emoteloadout = [];

  for(i = 0; i < 5; i++) {
    emotelootid = 0;

    if(!isagent(self)) {
      if(level.gamemodebundle.var_38512d10cd15416d) {
        emotelootid = self getplayerdata(level.loadoutsgroup, "customizations", "emotes", i);
      } else {
        emotelootid = self getplayerdata(level.loadoutsgroup, "customizationSetup", "emoteCustomization", "emotes", i);
      }
    }

    emoteref = "defaultemote";

    if(isDefined(emotelootid) && emotelootid != 0) {
      var_b3d4cf0a44bdf443 = loot::function_f54ecb89dfab8e8c(emotelootid);

      if(isDefined(level.var_ef0ca6f8b69428d5[var_b3d4cf0a44bdf443])) {
        emoteref = level.var_ef0ca6f8b69428d5[var_b3d4cf0a44bdf443];
      }
    }

    emote = level.var_2365b8b3e3338fa1[emoteref];

    if(isDefined(emote)) {
      emoteloadout[i] = emote;
    }
  }

  return emoteloadout;
}

function function_9ad8e0320f92c37a() {
  var_41628100cd5f62e7 = self getclientomnvar("post_game_state") == 6;

  if(!var_41628100cd5f62e7) {
    return (self getclientomnvar("ui_open_menu_from_script") == 5);
  }

  return var_41628100cd5f62e7;
}

function emote_monitor(notification, slotindex) {
  thread function_75e117453e1ddaa9(notification, slotindex);
}

function private function_75e117453e1ddaa9(notification, slotindex) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(notification == "try_emote3p") {
    if(!val::get("allow_emote") || self isonascender() || self function_41360f0bcfc012aa()) {
      return;
    }

    emote = undefined;

    if(slotindex != 99) {
      emote = function_d97161a916a220af(slotindex);

      if(!isDefined(emote)) {
        return;
      }

      self playemote(emote);
      callback::callback(#"hash_61bdb5dfdbcf747f");
    }

    wait 1;
    var_d72bfdb16ce63d9d = 1;

    while(self isemoteactive() || self function_985124b0e1e74f2e()) {
      if(var_d72bfdb16ce63d9d) {
        var_d72bfdb16ce63d9d = 0;
        self setclientomnvar("can_emote", 0);
      }

      waitframe();
    }

    if(!function_9ad8e0320f92c37a()) {
      self setclientomnvar("can_emote", 1);
    }
  }
}

function function_d97161a916a220af(slotindex) {
  assert(slotindex < 5, "<dev string:x63>" + slotindex + "<dev string:x83>" + 5);
  return self.var_3418ca1423e0fc6d[slotindex].emote;
}

function function_29633c8e381fcedc(emoteref) {
  return level.var_2365b8b3e3338fa1[emoteref];
}

function emote_init() {
  level lui_game_event_aggregator::registeronluieventcallback(&emote_monitor);

  thread function_9d432ce233175405();

  function_8cdb7620217d8a50();
}

function function_8cdb7620217d8a50() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0) == 1) {
    return;
  }

  if(getdvarint(@ "hash_742caa13b3c2e685") == 1) {
    return;
  }

  if(isDefined(level.var_34ac945848b5f9da)) {
    return;
  }

  level.var_2365b8b3e3338fa1 = [];
  level.var_34ac945848b5f9da = [];
  level.var_cc9cc8c2c246b01d = [];
  level.var_ef0ca6f8b69428d5 = [];
  gamemodebundle = level.gamemodebundle;

  if(!isDefined(gamemodebundle.emote_list)) {
    return;
  }

  var_897a73128ee1f2ee = getscriptbundle(gamemodebundle.emote_list);

  if(!isDefined(var_897a73128ee1f2ee)) {
    println("<dev string:xa4>" + gamemodebundle.emote_list);
    return;
  }

  emotelist = var_897a73128ee1f2ee.var_414c5ef2f3fb4926;

  for(i = 0; i < emotelist.size; i++) {
    if(!isDefined(emotelist[i].emotebundle)) {
      continue;
    }

    emotebundle = getscriptbundlefieldvalues(emotelist[i].emotebundle, [#"emote", #"lootid", #"emoteanims", #"hash_efaab7528daa6d27"]);

    if(!isDefined(emotebundle.emote)) {
      continue;
    }

    emoteref = emotebundle.emote;
    lootidref = loot::function_f54ecb89dfab8e8c(emotebundle.lootid);
    level.var_2365b8b3e3338fa1[emoteref] = emotebundle;
    level.var_34ac945848b5f9da[i] = emoteref;
    level.var_cc9cc8c2c246b01d[emoteref] = i;

    if(isDefined(lootidref)) {
      level.var_ef0ca6f8b69428d5[lootidref] = emoteref;
    }

    devgui::add_devgui_command("<dev string:xcd>" + getxhashsourcename(emotebundle.emote), "<dev string:xe0>" + i, i + 2);
  }
}

function function_8aae11cc20c2103f(emoteindex) {
  emoteref = function_6cbf78a9ccc07ff3(emoteindex);
  emotebundle = function_29633c8e381fcedc(emoteref);

  if(!isDefined(emotebundle.emoteanims)) {
    return false;
  }

  foreach(var_28527e593c2cef13 in emotebundle.emoteanims) {
    if(!isDefined(var_28527e593c2cef13.emoteanim)) {
      return false;
    }
  }

  return !emotebundle.isinspect;
}

function function_e517ecb74bbd6b77(players, playerindex, emoteindex) {
  if(!function_8aae11cc20c2103f(emoteindex)) {
    assertmsg("<dev string:xfa>" + emoteindex + "<dev string:x11d>");
    return;
  }

  if(isbrgamemode()) {
    var_c50f813ce9b45e44 = "ui_br_winners_circle_emote_" + playerindex;
  } else {
    var_c50f813ce9b45e44 = "ui_winners_circle_emote_" + playerindex;
  }

  foreach(player in players) {
    player setclientomnvar(var_c50f813ce9b45e44, -1);
  }

  wait 0.1;

  foreach(player in players) {
    if(isDefined(player)) {
      player setclientomnvar(var_c50f813ce9b45e44, emoteindex);

      player function_562fae91c91ceb0e(level.var_34ac945848b5f9da[emoteindex]);
    }
  }
}

function function_6cbf78a9ccc07ff3(emoteid) {
  function_8cdb7620217d8a50();

  if(isDefined(level.var_34ac945848b5f9da[emoteid])) {
    return level.var_34ac945848b5f9da[emoteid];
  }

  println("<dev string:x152>" + emoteid);
}

function function_205b1d52b38d3b0e(emoteref) {
  function_8cdb7620217d8a50();

  if(isDefined(level.var_cc9cc8c2c246b01d[emoteref])) {
    return level.var_cc9cc8c2c246b01d[emoteref];
  }

  println("<dev string:x176>" + emoteref);
}

function function_9d432ce233175405() {
  setdevdvarifuninitialized(@ "hash_d409fce76dc4f7d0", -1);
  setdevdvarifuninitialized(@ "hash_704b8ef083391bdf", -1);

  while(true) {
    emoteentnum = getdvarint(@ "hash_7aa9e293ab799b62", 0);
    debugplay = getdvarint(@ "hash_d409fce76dc4f7d0", -1);

    if(debugplay != -1) {
      emoteent = getentbynum(emoteentnum);
      emote = emoteent function_d97161a916a220af(0);
      emoteent playemote(emote);
      setdevdvar(@ "hash_d409fce76dc4f7d0", -1);
    }

    var_59d24730c2e1b92d = getdvarint(@ "hash_704b8ef083391bdf", -1);

    if(var_59d24730c2e1b92d != -1) {
      emoteent = getentbynum(emoteentnum);
      emoteent function_562fae91c91ceb0e(level.var_34ac945848b5f9da[var_59d24730c2e1b92d]);
      emoteent.var_3418ca1423e0fc6d[0].emote = level.var_34ac945848b5f9da[var_59d24730c2e1b92d];
      setdevdvar(@ "hash_704b8ef083391bdf", -1);
    }

    wait 1;
  }
}

# /