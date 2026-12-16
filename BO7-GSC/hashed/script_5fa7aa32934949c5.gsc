/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fa7aa32934949c5.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace specialty_armor_regen;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_armor_regen", &function_8de50785457213ba, &function_eec932d6a477d4af, []);
  }
}

function function_8de50785457213ba() {
  bundle = self.var_9842326056fd7207;
  thread function_7fd14fe74b7ef105(bundle.armorregendelay, bundle.armorregenrate, bundle.var_84574b96eb657842, bundle.var_855998db3002fca8, bundle.var_45b7c6d0545de9cd);
}

function function_eec932d6a477d4af() {
  self notify(#"hash_f8345098bcbe5580");
  self.var_ee47b71476db6956 = undefined;
}

function private function_7fd14fe74b7ef105(regendelay, regenrate, regenamount, var_9f5c938f7361ed26, var_7fae8a899f88c437) {
  self endon(#"death_or_disconnect");
  self endon(#"game_ended");
  self endon(#"hash_f8345098bcbe5580");

  if(isDefined(self.armorhealth) && isDefined(self.maxarmorhealth)) {
    childthread function_7cc6ec1dd8529f82(regendelay, regenrate, regenamount, var_9f5c938f7361ed26, var_7fae8a899f88c437);
  }

  while(true) {
    utility::waittill_any("damage", "damage_armor", "last_stand_finished");

    if(!(isDefined(self.armorhealth) && isDefined(self.maxarmorhealth)) || self.inlaststand) {
      continue;
    }

    function_5ea6aa63c8f38ded(var_9f5c938f7361ed26, var_7fae8a899f88c437);

    if(self.armorhealth >= self.var_ee47b71476db6956) {
      continue;
    }

    childthread function_7cc6ec1dd8529f82(regendelay, regenrate, regenamount, var_9f5c938f7361ed26, var_7fae8a899f88c437);
    waitframe();
  }
}

function private function_7cc6ec1dd8529f82(regendelay, regenrate, regenamount, var_9f5c938f7361ed26, var_7fae8a899f88c437) {
  self notify(#"hash_8c50de43726f5d54");
  self endon(#"hash_8c50de43726f5d54");
  self endon(#"hash_ae01917dc36c65d0");

  if(!isDefined(regendelay)) {
    regendelay = getdvarfloat(@ "hash_7d19a2300db06d4c", 2.3);
  }

  if(!isDefined(regenrate)) {
    regenrate = getdvarfloat(@ "hash_3c4bba658371e89b", 0.175);
  }

  if(!isDefined(regenamount)) {
    regenamount = getdvarint(@ "hash_d2eb87a7c2ed24e5", 1);
  }

  function_5ea6aa63c8f38ded(var_9f5c938f7361ed26, var_7fae8a899f88c437);
  wait regendelay;
  self notify(#"hash_e1b41a93c3d69fb8");

  while(true) {
    if(self.armorhealth >= self.var_ee47b71476db6956 || self.inlaststand) {
      self notify(#"hash_ae01917dc36c65d0");
    }

    armor::setarmorhealth(self.armorhealth + regenamount);
    wait regenrate;
  }
}

function private function_5ea6aa63c8f38ded(var_9f5c938f7361ed26, var_7fae8a899f88c437) {
  if(var_9f5c938f7361ed26 && isDefined(var_7fae8a899f88c437)) {
    switch (var_9f5c938f7361ed26) {
      case #"hash_f764e81c86d1a274":
        cap = min(var_7fae8a899f88c437, self.maxarmorhealth);
        break;
      case #"hash_7c7c0cdffe207815":
        cap = min(var_7fae8a899f88c437 / 100 * self.maxarmorhealth, self.maxarmorhealth);
        break;
      case #"hash_9662a5dbe1fadf4":
        if(level.var_1bfbe247e8d32b1b && level.var_1bfbe247e8d32b1b >= 0) {
          cap = min(level.var_1bfbe247e8d32b1b * var_7fae8a899f88c437, self.maxarmorhealth);
        }

        break;
    }
  }

  self.var_ee47b71476db6956 = isDefined(cap) ? int(clamp(cap, 0, self.maxarmorhealth)) : self.maxarmorhealth;
}