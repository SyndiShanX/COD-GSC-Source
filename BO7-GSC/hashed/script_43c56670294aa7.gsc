/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43c56670294aa7.gsc
********************************************/

#using scripts\common\callbacks;

#namespace specialty_combat_medic;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_combat_medic"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_combat_medic", &setcombatmedic, &unsetcombatmedic, ["specialty_reduce_regen_delay_on_objective"], &initcombatmedic);
  }
}

function initcombatmedic() {}

function setcombatmedic() {
  self.var_769791b1979771c8 = self.var_9842326056fd7207.var_6189f9d557ce572e ?? 1;
}

function unsetcombatmedic() {
  self.var_769791b1979771c8 = 1;
}