/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5adb43ebdedd87f0.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace specialty_dexterity;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_3e3a98bb3e45e7cf);
}

function function_3e3a98bb3e45e7cf(params) {
  bundle = level.perkbundles["specialty_dexterity"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_dexterity", &function_11213c85dd4d6876, &function_8cde6881dedcce69, []);
  }
}

function function_11213c85dd4d6876() {
  self.var_6c90b007e13f1832 = self.var_9842326056fd7207.var_ffd905a8f24b4ed1 ?? 0;
  thread function_995606bc92f99f1d();
}

function function_8cde6881dedcce69() {
  self.var_6c90b007e13f1832 = undefined;
  self notify(#"hash_eaecda0d49ca22c1");
}

function function_995606bc92f99f1d() {
  self endon(#"disconnect");
  self endon(#"hash_eaecda0d49ca22c1");

  while(true) {
    self waittill(#"hash_aa0116f50da1642f");
    namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_dexterity");
  }
}