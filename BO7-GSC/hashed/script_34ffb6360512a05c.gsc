/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34ffb6360512a05c.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\weapons;

#namespace specialty_reload_on_melee;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reload_on_melee", &function_f2ea879dd5c2e9e, &function_ae2b9db844ee1b89);
  }
}

function function_f2ea879dd5c2e9e() {
  level callback::add(#"on_ai_damaged", &function_8500b60c0046ecf2);
}

function function_ae2b9db844ee1b89() {
  level callback::remove(#"on_ai_damaged", &function_8500b60c0046ecf2);
}

function function_8500b60c0046ecf2(params) {
  if(params.smeansofdeath == "MOD_MELEE") {
    params.eattacker weapons::function_937faff615744271(params.eattacker getcurrentprimaryweapon());
  }
}