/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6603f74ddbafc735.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\killstreaks\killstreaks;

#namespace namespace_6a17fbe3fabd8f27;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"minj_random", &init);
}

function init() {
  initkillstreak();

  function_90254e330acee834();
}

function private function_da30defaa0ef3896(streakitem) {
  bundle = level.streakglobals.streakbundles[streakitem.streakname];

  foreach(table in bundle.var_a86adb3b47a628c7) {
    setupinfo = killstreaks::getkillstreaksetupinfo(table.ref);

    if(isfunction(setupinfo.availablefunc)) {
      self[[setupinfo.availablefunc]](streakitem);
    }
  }
}

function private function_17bbdbb7710eaac6(streakinfo) {
  bundle = level.streakglobals.streakbundles[streakinfo.streakname];
  self.var_9d3e2d06ce7e8383 = function_6f91d1479434c703(bundle);

  if(!self.var_9d3e2d06ce7e8383) {
    return 0;
  }

  streaksetupinfo = killstreaks::getkillstreaksetupinfo(self.var_9d3e2d06ce7e8383);

  if(isfunction(streaksetupinfo.triggeredfunc)) {
    result = self[[streaksetupinfo.triggeredfunc]](streakinfo);
  }

  if(result) {
    function_99341c73d1493873();
  }

  return result;
}

function private initkillstreak() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    self[[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("minj_random", &function_17bbdbb7710eaac6, &function_da30defaa0ef3896);
  }

  level callback::add(#"hash_d558db2dac47d5f7", &function_43c2582abd661f1f);
}

function private function_6f91d1479434c703(bundle) {
  var_b00652d4f1f97dc8 = undefined;

  if(getDvar(@ "hash_2597c208520a5900", "") != "" && getDvar(@ "hash_2597c208520a5900", "") != "minj_random") {
    return getDvar(@ "hash_2597c208520a5900", "");
  }

  totalweight = 0;
  var_7d24635d8883a0cf = [];

  foreach(entry in bundle.var_a86adb3b47a628c7) {
    if(!isDefined(level.var_61e84e901b717a43[entry.ref]) || level.var_61e84e901b717a43[entry.ref] < entry.limit) {
      totalweight += entry.weight;
      pair = {
        #weight: totalweight, #ref: entry.ref
      };
      var_7d24635d8883a0cf[var_7d24635d8883a0cf.size] = pair;
    }
  }

  randfloat = randomfloatrange(0, totalweight);

  foreach(pair in var_7d24635d8883a0cf) {
    if(pair.weight >= randfloat) {
      var_b00652d4f1f97dc8 = pair.ref;
      break;
    }
  }

  return var_b00652d4f1f97dc8;
}

function private function_99341c73d1493873(params) {
  if(self.var_601e02a7a3cf108f.streakinfo.streakname != "minj_random") {
    return;
  }

  var_63ff98549218294d = self.var_9d3e2d06ce7e8383;

  if(!isDefined(level.var_61e84e901b717a43[var_63ff98549218294d])) {
    level.var_61e84e901b717a43[var_63ff98549218294d] = 0;
  }

  level.var_61e84e901b717a43[var_63ff98549218294d]++;
}

function private function_43c2582abd661f1f(params) {
  if(self.var_601e02a7a3cf108f.streakinfo.streakname != "minj_random") {
    return;
  }

  var_63ff98549218294d = self.var_9d3e2d06ce7e8383;

  if(level.var_61e84e901b717a43[var_63ff98549218294d]) {
    level.var_61e84e901b717a43[var_63ff98549218294d]--;
  }
}

function private function_90254e330acee834() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x39>", "<dev string:x50>", &function_c3348da953340ca0);
  devgui::function_cd4e263c1f3018ae("<dev string:x74>", "<dev string:x94>", &function_19ce108ef499a55a);
  devgui::function_cd4e263c1f3018ae("<dev string:xba>", "<dev string:xdb>", &function_19ce108ef499a55a);
  devgui::function_cd4e263c1f3018ae("<dev string:x101>", "<dev string:x120>", &function_19ce108ef499a55a);
  devgui::function_77df7fe7dd273e10();
}

function private function_19ce108ef499a55a(params) {
  if(params[0]) {
    setDvar(@ "hash_2597c208520a5900", params[0]);
    return;
  }

  setDvar(@ "hash_2597c208520a5900", "<dev string:x13f>");
}

function function_c3348da953340ca0() {
  var_f225a6c1d4f132f4 = undefined;

  foreach(player in level.players) {
    if(player ishost()) {
      var_f225a6c1d4f132f4 = player;
    }
  }

  if(isDefined(var_f225a6c1d4f132f4) && !var_f225a6c1d4f132f4.var_e39ecdb6e8092826) {
    var_f225a6c1d4f132f4 namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc("<dev string:x140>", "<dev string:x14c>", undefined, undefined, undefined, 1);
  }
}

# /