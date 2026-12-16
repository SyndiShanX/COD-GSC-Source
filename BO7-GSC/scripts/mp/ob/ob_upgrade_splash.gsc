/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\ob_upgrade_splash.gsc
***********************************************/

#using scripts\common\devgui;
#using scripts\common\scripted_widgets;

#namespace ob_upgrade_splash;

function function_cd6e81ef1d26d86a(var_7197385f9266378) {
  return scripted_widgets::is_active("ob_upgrade_splash");
}

function function_53a940c51aeaf9ad() {
  assert(!function_cd6e81ef1d26d86a(), "<dev string:x24>");

  if(function_cd6e81ef1d26d86a()) {
    return;
  }

  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_bf90f0205bccc228");
  self notify(#"hash_d501ae1c44bac1bf");
  scripted_widgets::create("ob_upgrade_splash", scripted_widgets::function_652736891a41e948("scripted_widget_ob_upgrade_splash"), {}, 1);
  scripted_widgets::set_position("ob_upgrade_splash", 0, 0, 3, 3);
  return 1;
}

function function_e6f0b39659b32a01(val) {
  if(!function_cd6e81ef1d26d86a()) {
    return;
  }

  scripted_widgets::destroy("ob_upgrade_splash");
  self disablephysicaldepthoffieldscripting();
}

function function_e85f4fc58f417516() {
  devgui::function_9082edeb5db93280("<dev string:x4e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72>", "<dev string:x86>", &function_7ab61d75c4b01095);
  devgui::function_77df7fe7dd273e10();
}

function function_7ab61d75c4b01095() {
  foreach(player in level.players) {
    player function_53a940c51aeaf9ad();
    player waittill(#"upgradesplashhide");
    player function_e6f0b39659b32a01();
  }
}

# /