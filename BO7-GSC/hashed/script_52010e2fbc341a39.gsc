/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52010e2fbc341a39.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace wildcard_perkstreak;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_9bd727d93a1d40af);
}

function function_9bd727d93a1d40af(params) {
  bundle = level.wildcardbundles["wildcard_perkstreak"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("wildcard_perkstreak", undefined, undefined, ["specialty_perkstreaks", "specialty_no_killstreaks"], undefined);
  }
}