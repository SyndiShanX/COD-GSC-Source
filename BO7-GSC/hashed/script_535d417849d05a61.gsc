/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_535d417849d05a61.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_util;

#namespace ob_gametype_pvp;

function main() {
  function_c76292b98034f1dd();
  ob::main();
  level.bypassclasschoicefunc = &function_9d1fc01f6242519d;
  level.var_449c32a0f392eed7 = &function_612ddc9e20a01eb0;
  utility::registersharedfunc(#"hash_7fb2e1e120e72d78", #"hash_24ed85b21a923519", &function_ff81dbfe025d78af);

  function_f343859e1d8b79b9();
}

function private function_c76292b98034f1dd() {
  level.ob_pvp = {};
  var_5b920f5d9bbde460 = getDvar(@ "hash_a105ac54d795ebf2", "default_ob_pvp_settings");
  var_361d912f47630fbb = hashcat(%"hash_539e71f5a70253bc", var_5b920f5d9bbde460);
  level.ob_pvp.settings = getscriptbundle(var_361d912f47630fbb);
  level.ob_pvp.var_39208820800a20cf = 0;
}

function private function_f343859e1d8b79b9() {
  level.ob_pvp.currentphase = 0;
  level.ob_pvp.var_102e702a3087b0f = [];
}

function function_4087ee0a6beccaf8() {
  level notify(#"hash_531b496dd30be728");
  currentphase = level.ob_pvp.settings.phases[level.ob_pvp.currentphase].variant_object;

  if(currentphase.splash) {
    hud_util::showsplashtoall(currentphase.splash);
  }

  setomnvar("ui_ob_phase_num", level.ob_pvp.currentphase + 1);
  timer = currentphase.countdown * 1000;
  setomnvar("ui_ob_match_timer", gettime() + int(timer));
  function_13442994db163924();
  var_b85f62da077a6365 = level.ob_pvp.var_102e702a3087b0f[currentphase.type];
  var_e717d9c6a337ebb3 = [[var_b85f62da077a6365]](level.ob_pvp.settings.phases[level.ob_pvp.currentphase].variant_object);
  level utility::function_61754ffd8e0a4959(level.ob_pvp.settings.phases[level.ob_pvp.currentphase].variant_object.countdown, "ob_pvp_phase_advance_forced", var_e717d9c6a337ebb3);

  while(level.ob_pvp.var_39208820800a20cf) {
    waitframe();
  }

  level.ob_pvp.currentphase++;

  if(level.ob_pvp.currentphase < level.ob_pvp.settings.phases.size) {
    thread function_4087ee0a6beccaf8();
  }
}

function private function_13442994db163924() {}

function private function_ff81dbfe025d78af(player) {
  return true;
}

function private function_9d1fc01f6242519d() {
  if(isbot(self)) {
    return "callback";
  }

  return ob::function_302d3d999a2ab368();
}

function private function_612ddc9e20a01eb0() {
  return level.gametypebundle.laststandweapon;
}

function function_62568ecbd0c0fa74() {
  level notify(#"ob_pvp_phase_advance_forced");
}

function function_a38b3feb988de286() {
  level.ob_pvp.var_39208820800a20cf = !level.ob_pvp.var_39208820800a20cf;
}

# /