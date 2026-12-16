/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e5c18deca6a717f.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;

#namespace namespace_4b9b6c5a5daa32b4;

function function_e843548d6ce02b75(var_45a0fbe6db07f1db) {
  devgui::function_9082edeb5db93280(var_45a0fbe6db07f1db + "<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2e>", "<dev string:x58>", &function_43cf8da33bc7ec9);
  devgui::function_cd4e263c1f3018ae("<dev string:x88>", "<dev string:xb5>", &function_43cf8da33bc7ec9);
  devgui::add_devgui_command("<dev string:xe2>", "<dev string:xfa>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x152>", "<dev string:x16e>", &function_4035991e7e4ef997);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18a>", "<dev string:x1a9>", &function_90f6bbe828495247);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(var_45a0fbe6db07f1db + "<dev string:x1c8>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1e1>", "<dev string:x1fe>", &function_46e85a4289eafbec);
  devgui::function_cd4e263c1f3018ae("<dev string:x21c>", "<dev string:x239>", &function_46e85a4289eafbec);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(var_45a0fbe6db07f1db + "<dev string:x257>");
  devgui::function_cd4e263c1f3018ae("<dev string:x26f>", "<dev string:x28c>", &function_4f77b8f54aa38957);
  devgui::function_cd4e263c1f3018ae("<dev string:x2c8>", "<dev string:x2da>", &function_4f77b8f54aa38957);
  devgui::function_cd4e263c1f3018ae("<dev string:x311>", "<dev string:x322>", &function_4f77b8f54aa38957);
  devgui::function_cd4e263c1f3018ae("<dev string:x358>", "<dev string:x368>", &function_4f77b8f54aa38957);
  devgui::function_77df7fe7dd273e10();
}

function private function_3f29066b74115e37() {
  foreach(activity_instance in activity_common::function_394486cf35d84dc8()) {
    if(activity_instance_common::getactivitytype(activity_instance) != "<dev string:x39d>") {
      continue;
    }

    return activity_instance;
  }

  return;
}

function private function_e76a511f0dcc6962() {
  activity_instance = function_3f29066b74115e37();
  var_b9c3a8b328b84723 = level.elite_ironclad.var_f4ace6bce7ae354f;

  if(var_b9c3a8b328b84723) {
    return var_b9c3a8b328b84723;
  }

  if(!activity_instance) {
    return;
  }

  return activity_instance.var_1a77745498fc23c;
}

function private function_e7443a1036fb17dd() {
  host = gamelogic_mp::gethostplayer(1);

  if(!isDefined(host)) {
    return;
  }

  if(!utility::flag("<dev string:x3b8>")) {
    adddebugcommand("<dev string:x3c9>");
    wait 2;
  }

  return host;
}

function private function_494b72046cef7335(owner) {
  foreach(player in level.players) {
    if(!isDefined(player) || player == owner || player.team == owner.team) {
      continue;
    }

    return player;
  }

  return;
}

function private function_959113eed82edffc(owner, params) {
  var_12594e43021a367d = params[0];

  if(var_12594e43021a367d == "<dev string:x3dc>") {
    var_cda59cc8b5ebd6c2 = function_494b72046cef7335(owner);

    if(var_cda59cc8b5ebd6c2) {
      return var_cda59cc8b5ebd6c2.team;
    }

    return;
  }

  return owner.team;
}

function private function_ad242ced9fad8aca(var_dde1be76c8097627) {
  var_b9c3a8b328b84723 = function_e76a511f0dcc6962();

  if(!var_b9c3a8b328b84723) {
    return;
  }

  var_5174ac76a44dc2ab = var_b9c3a8b328b84723.var_332f929de1894b2b.var_1031868a166f4d60;

  if(!var_5174ac76a44dc2ab) {
    return;
  }

  return var_5174ac76a44dc2ab + "<dev string:x3e2>" + var_dde1be76c8097627;
}

function function_4f77b8f54aa38957(params) {
  var_f9e4b4b0e9f9b7c9 = params[0];

  if(!var_f9e4b4b0e9f9b7c9) {
    return;
  }

  host = function_e7443a1036fb17dd();

  if(!isDefined(host)) {
    return;
  }

  var_9955f93e8f3e6b37 = strtok(var_f9e4b4b0e9f9b7c9, "<dev string:x3e4>");

  if(var_9955f93e8f3e6b37.size == 1) {
    var_f9e4b4b0e9f9b7c9 = "<dev string:x3e6>" + var_f9e4b4b0e9f9b7c9;
  }

  var_bd2ab1112cfdd196 = getscriptbundle(var_f9e4b4b0e9f9b7c9);

  if(!isDefined(var_bd2ab1112cfdd196)) {
    return;
  }

  var_cc047a9e97e24168 = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_bd2ab1112cfdd196);
  var_b9c3a8b328b84723 = {
    #var_332f929de1894b2b: var_cc047a9e97e24168
  };
  level.elite_ironclad.var_de1da14fc2af6da3 = host.team;
  level.elite_ironclad.var_f4ace6bce7ae354f = var_b9c3a8b328b84723;
}

function function_43cf8da33bc7ec9(params) {
  owner = function_e7443a1036fb17dd();

  if(!isDefined(owner)) {
    return;
  }

  var_992d3fb873786f08 = function_959113eed82edffc(owner, params);
  var_dd682273ab8c4a44 = owner;
  splash_ref = "<dev string:x3fa>";

  if(var_992d3fb873786f08 != owner.team) {
    var_dd682273ab8c4a44 = function_494b72046cef7335(owner);
    splash_ref = "<dev string:x411>";
  }

  owner hud_message::showsplash(splash_ref, undefined, var_dd682273ab8c4a44, undefined, undefined, "<dev string:x42f>");
}

function function_4035991e7e4ef997() {
  owner = function_e7443a1036fb17dd();

  if(!isDefined(owner)) {
    return;
  }

  var_b9c3a8b328b84723 = function_e76a511f0dcc6962();

  if(!var_b9c3a8b328b84723) {
    return;
  }

  var_cec20e07a3886bc8 = var_b9c3a8b328b84723.var_332f929de1894b2b.var_8aa44f37c2b20275;

  if(!var_cec20e07a3886bc8) {
    return;
  }

  owner hud_message::showsplash(var_cec20e07a3886bc8, undefined, owner, undefined, undefined, "<dev string:x42f>");
}

function function_90f6bbe828495247() {
  owner = function_e7443a1036fb17dd();

  if(!isDefined(owner)) {
    return;
  }

  var_b9c3a8b328b84723 = function_e76a511f0dcc6962();

  if(!var_b9c3a8b328b84723) {
    return;
  }

  var_cec20e07a3886bc8 = var_b9c3a8b328b84723.var_332f929de1894b2b.var_1ff3ac3b7136a04d;

  if(!var_cec20e07a3886bc8) {
    return;
  }

  owner hud_message::showsplash(var_cec20e07a3886bc8, undefined, owner, undefined, undefined, "<dev string:x42f>");
}

function function_46e85a4289eafbec(params) {
  owner = function_e7443a1036fb17dd();

  if(!isDefined(owner)) {
    return;
  }

  Saboteur = function_494b72046cef7335(owner);

  if(!Saboteur) {
    return;
  }

  var_dde1be76c8097627 = params[0];

  if(!var_dde1be76c8097627) {
    return;
  }

  var_3d5b45f716852725 = function_ad242ced9fad8aca(var_dde1be76c8097627);

  if(!var_3d5b45f716852725) {
    return;
  }

  owner hud_message::showsplash(var_3d5b45f716852725, undefined, Saboteur, undefined, undefined, "<dev string:x42f>");
}

# /