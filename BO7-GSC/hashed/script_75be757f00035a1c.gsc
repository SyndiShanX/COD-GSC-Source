/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75be757f00035a1c.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_82d6b192a5808a3e;

function autoexec preinit() {
  if(!utility::issharedfuncdefined(#"nuke", #"hash_537b97bb9d2acfc2", 0)) {
    utility::registersharedfunc(#"nuke", #"hash_537b97bb9d2acfc2", &function_8c378cd9ab1ed79f);
  }
}

function function_8c378cd9ab1ed79f() {
  if(!self getscriptablehaspart(#"nuke_walkie_screen") || !self getscriptablehaspart(#"nuke_walkie_screen_base")) {
    return;
  }

  thread function_f0f99fac2c417552();
  thread function_77f0ca4fcc9bb247();
}

function function_77f0ca4fcc9bb247() {
  self endon(#"disconnect");
  utility::waittill_any("death", "nuke_sequence_finished");
  self setscriptablepartstate(#"nuke_walkie_screen", #"neutral");
  self setscriptablepartstate(#"nuke_walkie_screen_base", #"neutral");
}

function function_f0f99fac2c417552() {
  self endon(#"death_or_disconnect");
  wait 0.15;
  self setscriptablepartstate(#"nuke_walkie_screen", #"neutral");
  self setscriptablepartstate(#"nuke_walkie_screen_base", #"neutral");
  wait 0.15;
  self setscriptablepartstate(#"nuke_walkie_screen", #"setup");
  self setscriptablepartstate(#"nuke_walkie_screen_base", #"setup");
  wait 0.45;
  self setscriptablepartstate(#"nuke_walkie_screen", #"press_1");
  wait 0.33;
  self setscriptablepartstate(#"nuke_walkie_screen", #"press_2");
  wait 0.33;
  self setscriptablepartstate(#"nuke_walkie_screen", #"press_3");
  wait 0.33;
  self setscriptablepartstate(#"nuke_walkie_screen", #"press_4");
  wait 0.8;
  self setscriptablepartstate(#"nuke_walkie_screen", #"nuke_incoming");
  self setscriptablepartstate(#"nuke_walkie_screen_base", #"nuke_incoming");
  wait 1;
  self notify(#"nuke_sequence_finished");
}