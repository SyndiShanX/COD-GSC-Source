/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a667976c580ca8c.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\mp\hud_message;

#namespace namespace_4e066437f254875b;

function init() {
  splashlist = function_359ed87eadfb6858(level.gamemodebundle.splashlist);

  if(isDefined(splashlist)) {
    devgui::function_9082edeb5db93280("<dev string:x24>");
    var_3e40408104a8e270 = getxhashsourcename(level.gamemodebundle.splashlist);

    foreach(splash in splashlist.splash_list) {
      splashname = getxhashsourcename(splash.ref);
      devgui::function_cd4e263c1f3018ae(splashname, "<dev string:x31>" + splashname + "<dev string:x39>" + var_3e40408104a8e270, &function_154dae3432f1d2ca);
    }

    devgui::function_77df7fe7dd273e10();
  }
}

function private function_359ed87eadfb6858(var_80756932878fc697) {
  if(!isxhashasset(var_80756932878fc697)) {
    return;
  }

  splashlist = getscriptbundle(var_80756932878fc697);
  return splashlist;
}

function private function_154dae3432f1d2ca(params) {
  splashref = params[0];
  splashlist = params[1];

  if(!(isDefined(splashref) && isDefined(splashlist))) {
    return;
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      player hud_message::function_78fedf6f526825f4(splashref, splashlist);
    }
  }
}

# /