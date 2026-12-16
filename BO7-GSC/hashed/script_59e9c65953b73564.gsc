/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59e9c65953b73564.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_dae454506d8db4e;

function function_bcd56458b237e607() {
  level callback::add(#"player_connect", &function_7f6612612e4a3dc7);
}

function function_7f6612612e4a3dc7(params) {
  callback::add("currency_add", &function_f15ba904df264c50);
  callback::add("currency_sub", &function_f15ba904df264c50);
  callback::add("currency_set", &function_f15ba904df264c50);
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