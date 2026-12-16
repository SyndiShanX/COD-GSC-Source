/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ec45660ba50ef16.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\challenges;

#namespace slayer;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_3610ed5e20015d0d);
}

function function_3610ed5e20015d0d(params) {
  bundle = level.perkbundles["specialty_slayer"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_slayer", &setslayer, &unsetslayer);
  }

  if(isDefined(params.var_5109b530c69d18a1)) {
    level[[params.var_5109b530c69d18a1]]("specialty_slayer", &slayer_onkill);
  }

  callback::add(#"hash_6a8a551945faab9", &function_930290e469b15dee);
}

function setslayer() {
  self.var_63490a14ef1618a3 = 0;
}

function unsetslayer() {
  function_fb60303c4964c516(0);
  slayer_resetfov(0);
}

function slayer_onkill(params) {
  smeansofdeath = params.smeansofdeath ?? "";

  if(smeansofdeath == "MOD_MELEE") {
    return;
  }

  if(smeansofdeath == "MOD_MELEE_TAKEDOWN") {
    return;
  }

  if(smeansofdeath == "MOD_EXECUTION") {
    return;
  }

  self notify(#"hash_e27fd9f9bb6925de");
  function_6e31d9bc7fd20582();
  function_e2513a6ee2a0c07a();
  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_2c124e2ccc1e8842)) {
    bundle = level.perkbundles["specialty_slayer"];

    foreach(perkbuff in bundle.var_ee1c92198ad66b2f) {
      self[[var_2c124e2ccc1e8842]](bundle, perkbuff.var_fbd59bd982c1fe7c);
    }
  }
}

function private function_4fcca85696da9c8c(buffduration) {
  self notify(#"hash_20e5d8b7424a1f7e");
  self endon(#"hash_20e5d8b7424a1f7e");
  self endon(#"disconnect");

  if(!isDefined(self.var_f05d2dfb2652889f)) {
    self.var_f05d2dfb2652889f = 0;
  }

  self.var_f05d2dfb2652889f++;
  challenges::function_8118ace38657d9b1();
  wait buffduration;
  self.var_f05d2dfb2652889f = undefined;
}

function function_6e31d9bc7fd20582() {
  bundle = level.perkbundles["specialty_slayer"];
  buffduration = bundle.slayerbuffduration ?? 0;
  thread function_4fcca85696da9c8c(buffduration);

  if(!isDefined(self.cranked)) {
    self.var_63490a14ef1618a3 = 1;
    thread function_fb60303c4964c516(buffduration);
    var_f427dd18ac2fe135 = level.sharedfuncs[#"playerhealth"][#"hash_edc16c12ca11400"];

    if(isDefined(var_f427dd18ac2fe135)) {
      self[[var_f427dd18ac2fe135]](#"hash_d00fd8ba30a6f44e", bundle.var_8dd8d1fb73e2f4e4 ?? 0.5);
    }
  }
}

function function_fb60303c4964c516(delaytime) {
  if(delaytime) {
    self endon(#"hash_e27fd9f9bb6925de");
    self endon(#"death_or_disconnect");
    wait delaytime;
  }

  self.var_63490a14ef1618a3 = 0;
  var_1c2fdadc1c73aca8 = level.sharedfuncs[#"playerhealth"][#"hash_325a50f0cddc1ff"];

  if(isDefined(var_1c2fdadc1c73aca8)) {
    self[[var_1c2fdadc1c73aca8]](#"hash_d00fd8ba30a6f44e");
  }
}

function function_e2513a6ee2a0c07a() {
  bundle = level.perkbundles["specialty_slayer"];
  buffduration = bundle.slayerbuffduration ?? 0;
  self setclientomnvar("ui_slayerBuff", 1);
  self function_a508a08653df6bcc(1);
  thread slayer_resetfov(buffduration);
}

function slayer_resetfov(delaytime) {
  if(delaytime) {
    self endon(#"hash_e27fd9f9bb6925de");
    self endon(#"death_or_disconnect");
    wait delaytime;
  }

  self setclientomnvar("ui_slayerBuff", 0);
  self function_a508a08653df6bcc(0);
  self lerpfovbypreset("slayer_zoom_out");
  self playlocalsound("mpl_slayer_end");
}

function function_930290e469b15dee(params) {
  if(self.var_63490a14ef1618a3) {
    bundle = level.perkbundles["specialty_slayer"];
    var_4646a7e478dea931 = bundle.var_c7220e6a9cc42223 ?? 1;
    params.var_2b32a8de075bfd54 *= var_4646a7e478dea931;
  }
}