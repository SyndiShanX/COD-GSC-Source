/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\br_upgrade_splash.gsc
***********************************************/

#using scripts\common\devgui;
#using scripts\common\scripted_widgets;

#namespace br_upgrade_splash;

function function_4661d3ddb069dbf5() {
  return scripted_widgets::is_active("br_upgrade_splash");
}

function function_4f501682b5c95216() {
  assert(!function_4661d3ddb069dbf5(), "<dev string:x24>");

  if(function_4661d3ddb069dbf5()) {
    return;
  }

  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_36716d3cc3f4f09f");
  self notify(#"hash_288392c0bc4561c8");
  scripted_widgets::create("br_upgrade_splash", scripted_widgets::function_652736891a41e948("scripted_widget_br_upgrade_splash"), {}, 1);
  scripted_widgets::set_position("br_upgrade_splash", 0, 0, 3, 3);
  return 1;
}

function function_b8b49406f1fb3f12(val) {
  if(!function_4661d3ddb069dbf5()) {
    return;
  }

  scripted_widgets::destroy("br_upgrade_splash");
  self disablephysicaldepthoffieldscripting();
}

function function_165f93397391941b() {
  devgui::function_9082edeb5db93280("<dev string:x4e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72>", "<dev string:x86>", &function_8bc8541b0dca558e);
  devgui::function_77df7fe7dd273e10();
}

function function_8bc8541b0dca558e() {
  foreach(player in level.players) {
    player function_4f501682b5c95216();
    player waittill(#"upgradesplashhide");
    player function_b8b49406f1fb3f12();
  }
}

# /