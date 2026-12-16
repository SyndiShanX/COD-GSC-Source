/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ec1ba545eb47163.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_c7e1f143cd8e975a;

function event_handler[testautomation] main() {
  var_1e9cdd9c40f70f04 = [];
  var_1e9cdd9c40f70f04["super_tac_cover"] = #"tactical_cover";
  var_1e9cdd9c40f70f04["sentry_gun"] = #"sentry_gun";
  var_1e9cdd9c40f70f04["intel_scrambler"] = #"intel_scrambler";
  level.autotests.var_d83422d4f965577b = var_1e9cdd9c40f70f04;
}

function function_9902d3be8a6f6a01(player, radius = 250) {
  scriptables = getscriptablearrayinradius(undefined, undefined, player.origin, radius);

  foreach(scriptable in scriptables) {
    if(ischaracter(scriptable)) {
      continue;
    }

    var_5a301662d34d6faf = function_54ccde962402e403(scriptable);

    if(var_5a301662d34d6faf && level.autotests.var_d83422d4f965577b[var_5a301662d34d6faf]) {
      scriptable utility::callsharedfunc(level.autotests.var_d83422d4f965577b[var_5a301662d34d6faf], #"destroy");
      wait 2;
      continue;
    }

    scriptable delete();
  }
}

function private function_54ccde962402e403(scriptable) {
  return scriptable.superref ?? scriptable.streakname;
}