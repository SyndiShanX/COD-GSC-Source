/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39f6939cbc29d3f5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_alertness;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_alertness", &function_7bee363403056eff, &function_5fa79c132a9f9fdc, []);
  }
}

function function_7bee363403056eff() {
  self.var_813e4174cae72151 = self.var_9842326056fd7207.var_813e4174cae72151 ?? "alertness";
  self.var_e5b7242ae94cb06e = self.var_9842326056fd7207.var_e5b7242ae94cb06e ?? 1;

  if(function_779f1002427d5440()) {
    thread function_49876658d523d0f4();
  }

  thread function_cd61fb894f98a35e();
}

function function_49876658d523d0f4() {
  self notify(#"hash_56670dff2c55482e");
  self endon(#"hash_56670dff2c55482e");
  self endon(#"disconnect");
  self endon(#"hash_a569052aac89c2b4");
  level endon(#"game_ended");
  rumbleon = 0;
  var_20dc6de3780d4b13 = function_51fc7bb4ac70e7e();

  while(true) {
    if(!function_779f1002427d5440()) {
      break;
    }

    shouldrumble = self.var_a092fe8c52d848ba || self.var_84860fb3139916f9;

    if(shouldrumble) {
      self playRumbleOnEntity(self.var_813e4174cae72151);
    }

    wait var_20dc6de3780d4b13;
  }
}

function function_5fa79c132a9f9fdc() {
  self notify(#"hash_a569052aac89c2b4");

  if(function_779f1002427d5440()) {
    self stoprumble(self.var_813e4174cae72151);
  }

  self.var_813e4174cae72151 = undefined;
  self.var_e5b7242ae94cb06e = undefined;
}

function function_51fc7bb4ac70e7e() {
  return self.var_e5b7242ae94cb06e;
}

function function_779f1002427d5440() {
  return self.var_813e4174cae72151 && getdvarint(@ "hash_a61cdd8ae638c4da", 1) != 1;
}

function private function_cd61fb894f98a35e() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_a569052aac89c2b4");
  var_6f8af7e8aec7fc46 = 0;

  while(true) {
    var_233b4cd3a6ac8d90 = istrue(self.var_84860fb3139916f9);

    if(var_233b4cd3a6ac8d90) {
      if(!var_6f8af7e8aec7fc46) {
        self playlocalsound("perk_wz2_alertness_on");
        var_6f8af7e8aec7fc46 = 1;
        wait 5;
      }
    } else {
      var_6f8af7e8aec7fc46 = 0;
    }

    waitframe();
  }
}