/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\snapshot.gsc
***************************************/

#using scripts\common\utility;

#namespace snapshot;

function function_23f4614f16363579() {
  self endon(#"disconnect");

  if(utility::isusingremote()) {
    return;
  }

  if(isDefined(level.gamemodebundle.var_f04f6e34c603f552)) {
    pbgpostfxbundlestart(self, level.gamemodebundle.var_f04f6e34c603f552);
    return;
  }

  visionset = "recon_drone_flash";

  if(self.pers["useNVG"]) {
    visionset = "recon_drone_flash_nvg";
  }

  self visionsetfadetoblackforplayer(visionset, 0.05);
  wait 0.08;
  self visionsetfadetoblackforplayer("", 1.2);
}

function function_c802f1ac50040a2c() {
  if(!isDefined(self.markedomnvar)) {
    self.markedomnvar = 1;
    self setclientomnvar("ui_rcd_target_notify", self.markedomnvar);
    thread function_41179923bd856516();
    return;
  }

  if(self.markedomnvar == 1) {
    self.markedomnvar = 2;
  } else {
    self.markedomnvar = 1;
  }

  self setclientomnvar("ui_rcd_target_notify", self.markedomnvar);
}

function function_41179923bd856516() {
  self endon(#"disconnect");
  self notify(#"hash_4f6c70212967e71e");
  self endon(#"hash_4f6c70212967e71e");

  if(utility::issharedfuncdefined(#"helper_drone", #"hash_6d6d7607c322a1b1")) {
    wait self[[utility::getsharedfunc(#"helper_drone", #"hash_6d6d7607c322a1b1")]]();
  } else {
    wait 3;
  }

  thread function_9f8f232c138a6f15();
}

function function_9f8f232c138a6f15() {
  self notify(#"hash_4f6c70212967e71e");
  self.markedomnvar = undefined;
  self setclientomnvar("ui_rcd_target_notify", 0);
}