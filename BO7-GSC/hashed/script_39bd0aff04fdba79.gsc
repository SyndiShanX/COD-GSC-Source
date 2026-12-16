/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39bd0aff04fdba79.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace specialty_athletics;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_c33a4d5d657845b8);
}

function function_c33a4d5d657845b8(params) {
  bundle = level.perkbundles["specialty_athletics"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_athletics", &function_d8c118c8946f818b, &function_533a10530aeb9ae8, []);
  }
}

function function_d8c118c8946f818b() {
  thread function_78a973e75f15cafa();
}

function function_533a10530aeb9ae8() {
  self notify(#"hash_c7fca7609424f988");
}

function function_78a973e75f15cafa() {
  self endon(#"disconnect");
  self endon(#"hash_c7fca7609424f988");
  var_cbe6ebfc72eed6f8 = 0;

  while(true) {
    if(self issupersprinting()) {
      if(!var_cbe6ebfc72eed6f8) {
        namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_athletics");
        var_cbe6ebfc72eed6f8 = 1;
      }
    } else {
      var_cbe6ebfc72eed6f8 = 0;
    }

    wait 0.5;
  }
}