/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_526546c2a2b21d91.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace pbgpostfx;

function autoexec preinit() {
  level callback::add(#"register_fullscreenfx", &function_5c26de82747d5f67);

  if(!isDefined(level.fullscreenfx)) {
    level.fullscreenfx = {};
  }
}

function function_5c26de82747d5f67(params) {
  fullscreenfxtechnique = level.gamemodebundle.fullscreenfxtechnique ?? #"visionset";

  if(fullscreenfxtechnique != #"pbgpostfxbundle") {
    return;
  }

  utility::registersharedfunc(#"fullscreenfx", #"setpain", &setpain);
  utility::registersharedfunc(#"fullscreenfx", #"setdeath", &setdeath);
  utility::registersharedfunc(#"fullscreenfx", #"setdamagecolor", &setdamagecolor);
  utility::registersharedfunc(#"fullscreenfx", #"setdamagedistortion", &setdamagedistortion);
  utility::registersharedfunc(#"fullscreenfx", #"hash_967b2afe3d37405", &function_211a3eda70958666);
  utility::registersharedfunc(#"fullscreenfx", #"senddamageevent", &senddamageevent);
  utility::registersharedfunc(#"fullscreenfx", #"hash_d6d2b1e7868b8f30", &function_66ecfca4f507c47d);
  utility::registersharedfunc(#"fullscreenfx", #"hash_fd9af8d6ec7cc6fb", &function_50b3e738efd3cd3e);
  utility::registersharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", &function_c97c4fe96f152b72);
  utility::registersharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", &function_99148d585b97499c);
  level.var_e074450cda2222d1 = fullscreenfxtechnique;
}

function setpain(params) {
  if(isDefined(params.postfxbundlename)) {
    pbgpostfxbundlesetpain(params.postfxbundlename);
  }
}

function setdeath(params) {
  if(isDefined(params.postfxbundlename)) {
    pbgpostfxbundlesetdeath(params.postfxbundlename);
  }
}

function setdamagecolor(params) {
  if(isDefined(params.postfxbundlename)) {
    pbgpostfxbundlesetdamagecolor(params.postfxbundlename);
    level.fullscreenfx.var_1d15dad00c480ae6 = params.postfxbundlename;
  }
}

function setdamagedistortion(params) {
  if(isDefined(params.postfxbundlename)) {
    pbgpostfxbundlesetdamagedistortion(params.postfxbundlename);
    level.fullscreenfx.var_abfe459802da78a0 = params.postfxbundlename;
  }
}

function function_211a3eda70958666() {
  setpain({
    #postfxbundlename: level.gamemodebundle.pbgpostfxbundle_pain
  });
  setdeath({
    #postfxbundlename: level.gamemodebundle.pbgpostfxbundle_death
  });
  setdamagecolor({
    #postfxbundlename: level.gamemodebundle.var_1d15dad00c480ae6
  });
  setdamagedistortion({
    #postfxbundlename: level.gamemodebundle.var_abfe459802da78a0
  });
}

function senddamageevent(damageevent) {
  if(isDefined(level.fullscreenfx.var_1d15dad00c480ae6)) {
    pbgpostfxbundlestart(damageevent.player, level.fullscreenfx.var_1d15dad00c480ae6);
  }

  if(isDefined(level.fullscreenfx.var_abfe459802da78a0)) {
    pbgpostfxbundlestart(damageevent.player, level.fullscreenfx.var_abfe459802da78a0);
  }
}

function function_66ecfca4f507c47d(params) {
  if(isDefined(params.postfxbundlename)) {
    pbgpostfxbundlestart(self, params.postfxbundlename, params.timelinescale, params.mix);
    self.var_566e878784e5fa64 = params.postfxbundlename;
  }
}

function function_50b3e738efd3cd3e(params) {
  pbgpostfxbundlename = params.postfxbundlename ?? self.var_566e878784e5fa64;

  if(isDefined(pbgpostfxbundlename)) {
    pbgpostfxbundleend(self, pbgpostfxbundlename, params.timelinescale);
    self.var_566e878784e5fa64 = undefined;
  }
}

function function_c97c4fe96f152b72(params, var_31697b9ee9d1716a, candelaystart) {
  endstring = "_" + getxhashhexname(params.postfxbundlename) + "_end";
  thread function_567fc5b3df22e11b(params, var_31697b9ee9d1716a, candelaystart, endstring);
}

function function_99148d585b97499c(params) {
  self notify("_" + getxhashhexname(params.postfxbundlename) + "_end", params);
}

function private function_567fc5b3df22e11b(params, var_31697b9ee9d1716a, candelaystart, endstring) {
  self endon(#"game_ended");
  self endon(#"disconnect");
  self endon(endstring);

  while(true) {
    if(var_31697b9ee9d1716a && utility::isusingremote()) {
      if(candelaystart) {
        self waittill(#"stopped_using_remote");
      } else {
        return;
      }
    }

    pbgpostfxbundlestart(self, params.postfxbundlename, params.timelinescale, params.mix);
    thread function_3a8bbf37d69ef7e8(endstring);
    thread function_15172970497aa733(params, endstring);
    self waittill(#"using_remote");
    pbgpostfxbundlekill(self, params.postfxbundlename);
  }
}

function private function_3a8bbf37d69ef7e8(endstring) {
  self endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"using_remote");
  self waittill(endstring, params);
  pbgpostfxbundleend(self, params.postfxbundlename, params.timelinescale);
}

function private function_15172970497aa733(params, endstring) {
  self endon(#"disconnect");
  self endon(#"using_remote");
  self endon(endstring);
  level waittill(#"hash_f0290833d43669e3");
  pbgpostfxbundlekill(self, params.postfxbundlename);
}