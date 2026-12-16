/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\player_broadcasting.gsc
**************************************************/

#using scripts\common\conditional_container;
#using scripts\common\utility;

#namespace player_broadcasting;

function function_7fc000126b792810() {
  if(!isDefined(level.var_f8e918ef76c136a9)) {
    level.var_f8e918ef76c136a9 = [];
  }
}

function function_f5e10214f3edd9df(broadcasttype, handofffunction) {
  if(!isDefined(level.var_f8e918ef76c136a9)) {
    level.var_f8e918ef76c136a9 = [];
  }

  level.var_f8e918ef76c136a9[broadcasttype] = handofffunction;
}

function broadcasttoplayer(player, broadcastinstance) {
  if(utility::issharedfuncdefined(#"player", #"hash_d4410b0e9a24e367") && utility::callsharedfunc(#"player", #"hash_d4410b0e9a24e367", player)) {
    function_87e2cc6f2f74da48(player, broadcastinstance, 0, "<dev string:x24>");

    return;
  }

  var_bdb4012cb2da2dc3 = function_4ece54fb7c7912f(player, broadcastinstance);

  if(!var_bdb4012cb2da2dc3) {
    var_46c713cae9b1e8a0 = spawnStruct();
    var_46c713cae9b1e8a0.player = player;
    var_46c713cae9b1e8a0.broadcastinstance = broadcastinstance;
    var_367fbf2bb993acaa = broadcastinstance function_b68aa0e52a945be2();
    playermetbroadcastconditionsfunc = utility::getsharedfunc(#"player_broadcasting", #"playermetbroadcastconditions");

    if(!isDefined(playermetbroadcastconditionsfunc)) {
      playermetbroadcastconditionsfunc = &function_eff64a64542bd3a1;
    }

    if(var_367fbf2bb993acaa > 0) {
      conditional_container::function_d3aa02b26606173a(broadcastinstance, player, playermetbroadcastconditionsfunc, var_46c713cae9b1e8a0, var_367fbf2bb993acaa);
    } else {
      var_da379b72cb25f425 = conditional_container::function_33051347e9187361(broadcastinstance, player);

      if(var_da379b72cb25f425) {
        [[playermetbroadcastconditionsfunc]](var_46c713cae9b1e8a0);
      } else {
        function_87e2cc6f2f74da48(player, broadcastinstance, 0, "<dev string:x6d>");
      }
    }

    return;
  }

  function_87e2cc6f2f74da48(player, broadcastinstance, 0, "<dev string:xac>");
}

function broadcasttoplayers(playerlist, broadcastinstance) {
  foreach(player in playerlist) {
    broadcasttoplayer(player, broadcastinstance);
  }
}

function function_5e1c0f6552045c72(player, broadcastinstancearray) {
  foreach(broadcastinstance in broadcastinstancearray) {
    broadcasttoplayer(player, broadcastinstance);
  }
}

function updatebroadcast(broadcastinstance) {
  foreach(player in level.players) {
    if(function_4ece54fb7c7912f(player, broadcastinstance)) {
      handoffbroadcast(player, broadcastinstance, 1);
    }
  }
}

function updatebroadcastarray(broadcastinstancearray) {
  foreach(broadcastinstance in broadcastinstancearray) {
    updatebroadcast(broadcastinstance);
  }
}

function function_222166eb4fa67ba9(player, broadcastinstance) {
  if(!function_4ece54fb7c7912f(player, broadcastinstance)) {
    function_87e2cc6f2f74da48(player, broadcastinstance, 2, "<dev string:xd4>");

    return;
  }

  function_2e666f244552bcb4(player, broadcastinstance);
  handoffbroadcast(player, broadcastinstance, 2);
}

function function_c2b475946583f034(player, broadcastinstancearray) {
  foreach(broadcastinstance in broadcastinstancearray) {
    function_222166eb4fa67ba9(player, broadcastinstance);
  }
}

function function_d5e0cfa5ea5a12f(broadcastinstance) {
  foreach(player in level.players) {
    if(function_4ece54fb7c7912f(player, broadcastinstance)) {
      handoffbroadcast(player, broadcastinstance, 2);
    }
  }
}

function function_b5f131802b22606e(playerlist, broadcastinstance) {
  foreach(player in playerlist) {
    function_222166eb4fa67ba9(player, broadcastinstance);
  }
}

function function_da6c88178b7cb6af(broadcastinstance) {
  broadcasttoplayers(level.players, broadcastinstance);
}

function function_93dff9a4c6e9c3a(broadcastorigin, maxdistancefromorigin, broadcastinstance) {
  foreach(player in level.players) {
    if(utility::playerwithindistance(player, broadcastorigin, maxdistancefromorigin)) {
      broadcasttoplayer(player, broadcastinstance);
    }
  }
}

function function_f13a82c402b6308f(broadcasttype) {
  broadcastinstance = spawnStruct();
  broadcastinstance.var_7dfc6ab3a8ad954d = 0;
  broadcastinstance.broadcasttype = broadcasttype;
  broadcastinstance.broadcastdataobjects = [];
  broadcastinstance.associateddatatracker = undefined;
  broadcastinstance.var_5e8f325f1ff3f73 = 1;
  broadcastinstance.var_d09022230b7f1900 = 0;

  if(!isDefined(level.broadcastuniqueid)) {
    level.broadcastuniqueid = 0;
  }

  broadcastinstance.uniqueid = level.broadcastuniqueid;
  broadcastinstance.groupid = broadcastinstance.uniqueid;
  level.broadcastuniqueid++;
  broadcastinstance.var_1c8fa902eda73226 = [];
  broadcastinstance conditional_container::function_3c3be461141746c0();
  return broadcastinstance;
}

function function_d3eceea51dcf4ad6(messagetext) {
  broadcastinstance = function_f13a82c402b6308f("<dev string:x123>");
  broadcastinstance.text = messagetext;
  return broadcastinstance;
}

function function_674ee71664c02724(broadcastinstance) {
  return istrue(broadcastinstance.var_5e8f325f1ff3f73);
}

function function_5deff0a365af6523() {
  return istrue(self.var_7dfc6ab3a8ad954d);
}

function function_d95fdf9867bbbdc3() {
  return self.broadcastdataobjects;
}

function getbroadcasttype() {
  assert(isDefined(self.broadcasttype), "<dev string:x129>");
  return self.broadcasttype;
}

function getbroadcastuniqueid() {
  return self.uniqueid;
}

function function_4aba6bea906de8b9() {
  return self.groupid;
}

function function_b68aa0e52a945be2() {
  return self.var_d09022230b7f1900;
}

function function_a716cbac4f23f938() {
  return self.associateddatatracker;
}

function function_e4c57927206b93fc(datatracker) {
  self.associateddatatracker = datatracker;
}

function function_2f5e3169b01237e8(var_367fbf2bb993acaa) {
  self.var_d09022230b7f1900 = var_367fbf2bb993acaa;
}

function function_4ece54fb7c7912f(player, broadcastinstance) {
  playerguid = utility::callsharedfunc(#"player", #"getplayerguid", player);
  playerseen = broadcastinstance.var_1c8fa902eda73226[playerguid];
  return istrue(playerseen);
}

function handoffbroadcast(player, broadcastinstance, broadcastcommand) {
  if(!isDefined(player)) {
    assertmsg("<dev string:x194>" + broadcastinstance getbroadcastuniqueid() + "<dev string:x1f6>" + broadcastcommand);
    return;
  }

  broadcasttype = broadcastinstance getbroadcasttype();

  if(isDefined(broadcasttype)) {
    assert(isDefined(level.var_f8e918ef76c136a9[broadcasttype]), "<dev string:x207>");
    [[level.var_f8e918ef76c136a9[broadcasttype]]](player, broadcastinstance, broadcastcommand);

    function_b645e83b85464724(player, broadcastinstance, broadcastcommand);
  }
}

function function_b4619f9972ef2377(player, broadcastinstance) {
  playerguid = utility::callsharedfunc(#"player", #"getplayerguid", player);
  broadcastinstance.var_1c8fa902eda73226[playerguid] = 1;
}

function private function_eff64a64542bd3a1(var_46c713cae9b1e8a0) {
  player = var_46c713cae9b1e8a0.player;
  broadcastinstance = var_46c713cae9b1e8a0.broadcastinstance;
  function_b4619f9972ef2377(player, broadcastinstance);
  handoffbroadcast(player, broadcastinstance, 0);
}

function private function_2e666f244552bcb4(player, broadcastinstance) {
  playerguid = utility::callsharedfunc(#"player", #"getplayerguid", player);
  broadcastinstance.var_1c8fa902eda73226[playerguid] = 0;
}

function private function_1f5f8cd87c51e2dc(player, params) {
  return true;
}

function function_65c80123b8a2c99a(broadcastinstance) {
  generalbroadcastinstance = "<dev string:x25b>" + broadcastinstance getbroadcasttype() + "<dev string:x26e>" + broadcastinstance getbroadcastuniqueid();
  return generalbroadcastinstance;
}

function private function_c12ad90fba760849() {
  enableddvar = getdvarint(@ "hash_26b7e4a2ecc0df79", 0);
  return enableddvar != 0;
}

function private function_b645e83b85464724(player, broadcastinstance, broadcastcommand) {
  if(!function_c12ad90fba760849()) {
    return;
  }

  playerguid = utility::callsharedfunc(#"player", #"getplayerguid", player);
  iprintln(function_2614d431a8f72fa7() + "<dev string:x27b>" + "<dev string:x290>" + playerguid + function_65c80123b8a2c99a(broadcastinstance) + function_5e690b595c8692f3(broadcastcommand));
}

function private function_87e2cc6f2f74da48(player, broadcastinstance, broadcastcommand, details) {
  if(!function_c12ad90fba760849()) {
    return;
  }

  playerguid = utility::callsharedfunc(#"player", #"getplayerguid", player);
  iprintln(function_2614d431a8f72fa7() + "<dev string:x29a>" + "<dev string:x290>" + playerguid + function_65c80123b8a2c99a(broadcastinstance) + function_5e690b595c8692f3(broadcastcommand) + "<dev string:x2b6>" + details);
}

function private function_5e690b595c8692f3(broadcastcommand) {
  commandstring = "<dev string:x2c1>";

  if(broadcastcommand == 1) {
    commandstring = "<dev string:x2c5>";
  } else if(broadcastcommand == 2) {
    commandstring = "<dev string:x2cc>";
  }

  return "<dev string:x2d3>" + commandstring;
}

function private function_2614d431a8f72fa7() {
  return "<dev string:x2e3>";
}

# /