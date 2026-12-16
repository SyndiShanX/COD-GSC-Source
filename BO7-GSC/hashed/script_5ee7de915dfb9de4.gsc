/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ee7de915dfb9de4.gsc
**********************************************/

#using scripts\common\ai;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;

#namespace namespace_c522e27d9c6b70c9;

function function_e875f085e6e6363b(guy, useinplace, var_352241c1dec9c073) {
  if(!isalive(guy)) {
    printerror("Armor plate guy passed in undefined or dead!?");
    return;
  }

  id = undefined;

  if(useinplace) {
    id = guy function_82c4f276db9917d();
  } else {
    guy endon(#"death");
    guy ai_behavior::function_52624f664c165308(guy);

    if(!isDefined(var_352241c1dec9c073)) {
      var_352241c1dec9c073 = 5;
    }

    guy thread function_1c45d7ae620bd971(self, var_352241c1dec9c073);
    self waittill(#"hash_6845994ba4ea8a79");
    id = guy function_82c4f276db9917d();
  }

  return id;
}

function function_a4e32abcc0e367d4(dyingguy, helper) {
  if(!isalive(dyingguy)) {
    printerror("Dying guy passed in undefined or dead!?");
    return;
  }

  if(dyingguy utility::doinglongdeath()) {
    return dyingguy getinteractionid();
  }

  var_759c7a2961dbeb3a = dyingguy.var_38a06ee92c60ee9e;
  skippingcrawl = 0;
  skippingintro = 0;

  if(isDefined(helper)) {
    var_cd049ee24cdd37fb = function_91a3f1d0865308eb();

    if(!isDefined(var_cd049ee24cdd37fb)) {
      printerror("AI Code Bhvr bundle not found!");
      return;
    }

    interactionname = var_cd049ee24cdd37fb.airevival;
    interactionid = spawninteraction(interactionname, dyingguy.origin, dyingguy.angles);

    if(isDefined(interactionid)) {
      function_6af2641d7a4923c6(dyingguy);
      dyingguy.var_38a06ee92c60ee9e = 0;
      dyingguy ai::function_f87586c8c1aaa78d(skippingcrawl, skippingintro);
      timeout = gettime() + 1000;

      while(dyingguy.longdeathstarting && timeout > gettime()) {
        waitframe();
      }

      dyingguy.var_38a06ee92c60ee9e = 1;
      dyingguy function_895b16b8fcd857ba(interactionid, "dying_guy");
      helper function_895b16b8fcd857ba(interactionid);
      dyingguy thread function_56893e3341aad847(var_759c7a2961dbeb3a);
      dyingguy thread function_c9fbc5fb08511c15(interactionid);
    } else {
      printerror("cannot spawn revival interaction");
    }

    return interactionid;
  }

  dyingguy.var_38a06ee92c60ee9e = 1;
  dyingguy ai::function_f87586c8c1aaa78d(skippingcrawl, skippingintro);
  timeout = gettime() + 2000;

  while(!isDefined(dyingguy getinteractionid()) && timeout > gettime()) {
    waitframe();
  }

  intid = dyingguy getinteractionid();

  if(isDefined(intid)) {
    dyingguy thread function_56893e3341aad847(var_759c7a2961dbeb3a);
  } else {
    dyingguy.var_38a06ee92c60ee9e = var_759c7a2961dbeb3a;
  }

  return intid;
}

function private function_82c4f276db9917d() {
  var_cd049ee24cdd37fb = function_91a3f1d0865308eb();

  if(!isDefined(var_cd049ee24cdd37fb)) {
    printerror("Undefined Bundle");
    return;
  }

  interactionname = var_cd049ee24cdd37fb.soloarmorplate;
  interactionid = spawninteraction(interactionname, self.origin, self.angles);

  if(isDefined(interactionid)) {
    self function_895b16b8fcd857ba(interactionid);
    thread function_1196eafd8cfe449b(interactionid);
  } else {
    printerror("cannot spawn armor plate interaction");
  }

  return interactionid;
}

function private function_1196eafd8cfe449b(id) {
  self waittill(#"hash_d88e44832873b6d8");
  despawninteraction(id);
}

function private function_c9fbc5fb08511c15(id) {
  self waittill(#"hash_363708b2f1664f0a");
  despawninteraction(id);
}

function private function_56893e3341aad847(var_759c7a2961dbeb3a) {
  self waittill(#"cap_exit_completed");
  self.var_38a06ee92c60ee9e = var_759c7a2961dbeb3a;
}

function private function_1c45d7ae620bd971(levelscr, timeout) {
  self endon(#"death");
  utility::waittill_any_timeout(timeout, "goal");

  while(self.arriving) {
    waitframe();
  }

  levelscr notify(#"hash_6845994ba4ea8a79");
}

function private function_6af2641d7a4923c6(guy) {
  if(!isDefined(guy.revive_bleedouttime)) {
    guy.revive_bleedouttime = 5000;
  }
}

function private function_91a3f1d0865308eb() {
  return getscriptbundle(%"hash_808ddc26c257759");
}

function private printerror(msg) {
  if(getDvar(@ "hash_cd2a202ccf770735")) {
    println(msg);
  }
}