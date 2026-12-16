/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33e4643f03176b8e.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;

#namespace specialty_reduce_explosion_damage;

function autoexec preinit() {
  level callback::add(#"register_perk", &register);
}

function register(params) {
  bundle = level.perkbundles["specialty_reduce_explosion_damage"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reduce_explosion_damage", &set, &unset, [], &init);
  }
}

function init() {}

function set() {
  bundle = self.var_9842326056fd7207;

  if(!isDefined(bundle) && isDefined(self.perks["specialty_reduce_explosion_damage"])) {
    perks::_unsetperk("specialty_reduce_explosion_damage");
    return;
  }

  self.var_e2e9f6fc2bcc1652 = bundle.var_82b891f6e1a2562d ?? 1;
  self.var_7d000e422856102b = bundle.var_cb07a1ed931ba440 ?? 1;
}

function unset() {
  self.var_82b891f6e1a2562d = undefined;
}