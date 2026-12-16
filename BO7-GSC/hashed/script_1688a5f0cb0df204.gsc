/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1688a5f0cb0df204.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\utility\stats;

#namespace namespace_c0b0d8882c98e10a;

function function_1ac9944c8a67692b() {
  level callback::add(#"player_connect", &function_46a9ec86cafe7fb3);
}

function function_46a9ec86cafe7fb3(params) {
  callback::add("currency_add", &function_f15ba904df264c50);
  callback::add("currency_sub", &function_f15ba904df264c50);
  callback::add("currency_set", &function_f15ba904df264c50);
  setomnvar("ui_hide_nameplates_for_zero_health", 0);
}

function function_f15ba904df264c50(sparams) {
  if(isDefined(sparams.currencytype)) {
    switch (sparams.currencytype) {
      case #"salvage":
        self setclientomnvar("zm_salvage", int(self.currency[#"salvage"]));
        break;
      case #"rare_salvage":
        self setclientomnvar("zm_rare_salvage", int(self.currency[#"rare_salvage"]));
        break;
    }
  }
}

function function_b814b25c8d99fd02() {
  if(level.var_a7b38b9723de06b8) {
    return;
  }

  if(!isDefined(self.revivecount)) {
    self.revivecount = 0;
  }

  if(!isDefined(self.var_dca93285457bf509)) {
    self.var_dca93285457bf509 = 0;
  }

  packedvalue = self.revivecount;

  if(packedvalue > 1023) {
    packedvalue = 1024;
  }

  if(self.var_dca93285457bf509 > 63) {
    self.var_dca93285457bf509 = 64;
  }

  packedvalue += self.var_dca93285457bf509 << 10;
  stats::setextrascore3(packedvalue);
}