/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e61bde7b7486819.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace specialty_reactive_armor;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reactive_armor", &function_f24c08d254d02594, &function_3d3edcd90f2c9b9f, []);
  }
}

function function_f24c08d254d02594() {
  armor = self.armorhealth ?? 0;
  maxarmor = self.maxarmorhealth ?? 150;
  self setclientomnvar("ui_perk_reactive_armor_state", armor == maxarmor ? 0 : 1);
  thread function_36839b0834cde89();
}

function function_3d3edcd90f2c9b9f() {
  self notify(#"hash_314c9253573ec2fd");
  self setclientomnvar("ui_perk_reactive_armor_state", -1);
}

function function_36839b0834cde89() {
  self endon(#"disconnect");
  self endon(#"hash_314c9253573ec2fd");
  level endon(#"game_ended");

  while(true) {
    notifytype = utility::waittill_any_return("armor_regen_started", "armor_regen_complete", "damage", "damage_armor");
    omnvarvalue = 0;

    if(isDefined(notifytype)) {
      switch (notifytype) {
        case #"hash_346a583c12946f8":
          omnvarvalue = 2;
          namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_reactive_armor");
          break;
        case #"hash_80b69a12d4ac5bd0":
          omnvarvalue = 0;
          break;
        case #"hash_1cc8a923a608c2a0":
        case #"hash_a7fb70c7609a558c":
          var_24b912b48d3526b4 = self.var_ee47b71476db6956 ?? self.maxarmorhealth;

          if(!(isDefined(self.armorhealth) && isDefined(var_24b912b48d3526b4)) || self.armorhealth >= var_24b912b48d3526b4) {
            continue;
          }

          omnvarvalue = 1;
          break;
      }
    }

    self setclientomnvar("ui_perk_reactive_armor_state", omnvarvalue);
  }
}