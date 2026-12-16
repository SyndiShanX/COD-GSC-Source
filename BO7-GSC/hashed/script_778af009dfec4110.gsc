/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_778af009dfec4110.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_82d6b192a5808a3e;

function autoexec preinit() {
  if(!utility::issharedfuncdefined(#"nuke", #"hash_537b97bb9d2acfc2", 0)) {
    utility::registersharedfunc(#"nuke", #"hash_537b97bb9d2acfc2", &function_8c378cd9ab1ed79f);
  }
}

function function_8c378cd9ab1ed79f() {
  if(!self getscriptablehaspart(#"hash_38a545d7f67dcd9b") || !self getscriptablehaspart(#"hash_68719436cc01afd9")) {
    return;
  }

  thread function_f0f99fac2c417552();
  thread function_77f0ca4fcc9bb247();
}

function function_77f0ca4fcc9bb247() {
  self endon(#"disconnect");
  utility::waittill_any("death", "nuke_sequence_finished");
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"neutral");
  self setscriptablepartstate(#"hash_68719436cc01afd9", #"neutral");
}

function function_f0f99fac2c417552() {
  self endon(#"death_or_disconnect");
  wait 0.15;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"neutral");
  self setscriptablepartstate(#"hash_68719436cc01afd9", #"neutral");
  wait 0.15;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"setup");
  self setscriptablepartstate(#"hash_68719436cc01afd9", #"setup");
  wait 0.45;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"press_1");
  wait 0.33;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"press_2");
  wait 0.33;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"press_3");
  wait 0.33;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"press_4");
  wait 0.8;
  self setscriptablepartstate(#"hash_38a545d7f67dcd9b", #"nuke_incoming");
  self setscriptablepartstate(#"hash_68719436cc01afd9", #"nuke_incoming");
  wait 1;
  self notify(#"nuke_sequence_finished");
}