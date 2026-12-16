/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51614cce4110d181.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace gearhead;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_5e4e73751deeae4a);
}

function function_5e4e73751deeae4a(params) {
  bundle = level.perkbundles["specialty_gearhead"];

  if(!isDefined(bundle)) {
    return;
  }

  subperks = [];

  if(!bundle.var_75c23be56964e043) {
    subperks[subperks.size] = "specialty_hack";
  }

  if(!bundle.var_fc68b2c2c344da0d) {
    subperks[subperks.size] = "specialty_overcharge_field_upgrade";
  }

  if(!bundle.var_382b98f8acdb9e69) {
    subperks[subperks.size] = "specialty_carepackage_boobytrap";
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_gearhead", &function_38698deab82ad4ce, &function_86c33e3cf11b2f71, subperks);
  }
}

function function_38698deab82ad4ce() {
  if(!isDefined(level.perkbundles)) {
    return;
  }

  var_aff2a7ad5978e82f = level.perkbundles["specialty_gearhead"];

  if(!isstruct(var_aff2a7ad5978e82f)) {
    return;
  }

  perk_faster_field_upgrade_rate = var_aff2a7ad5978e82f.perk_faster_field_upgrade_rate;

  if(isnumber(perk_faster_field_upgrade_rate)) {
    if(!isDefined(self.perktunables)) {
      self.perktunables = spawnStruct();
    }

    self.perktunables.perk_faster_field_upgrade_rate = perk_faster_field_upgrade_rate;
  }

  if(hasomnvar(o "hash_e553c2afa7a59b4e")) {
    self setclientomnvar(o "hash_e553c2afa7a59b4e", 1);
  }

  callback::callback(#"hash_39a9a72113bceee6", {
    #var_73170ac9d3839351: var_aff2a7ad5978e82f.var_75c23be56964e043
  });
}

function function_86c33e3cf11b2f71() {
  if(!isDefined(self.perktunables)) {
    return;
  }

  if(isDefined(self.perktunables.perk_faster_field_upgrade_rate)) {
    self.perktunables.perk_faster_field_upgrade_rate = undefined;
  }

  if(hasomnvar(o "hash_e553c2afa7a59b4e")) {
    self setclientomnvar(o "hash_e553c2afa7a59b4e", 0);
  }
}