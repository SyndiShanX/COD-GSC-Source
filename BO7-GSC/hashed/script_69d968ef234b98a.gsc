/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69d968ef234b98a.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\mp\perks\perks;

#namespace specialty_hard_shell;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hard_shell", &sethardshell, &unsethardshell, []);
  }
}

function sethardshell() {
  perks::function_70e4256c5fb41ada("specialty_hard_shell");
  self.shellshockreduction = self.var_9842326056fd7207.shellshockreduction ?? 0.25;
}

function unsethardshell() {
  self.shellshockreduction = undefined;
}