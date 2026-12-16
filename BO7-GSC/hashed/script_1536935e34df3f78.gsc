/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1536935e34df3f78.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\gamelogic;

#namespace specialty_supersprint_enhanced;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_supersprint_enhanced", &setsupersprintenhanced, &unsetsupersprintenhanced, []);
  }
}

function setsupersprintenhanced() {
  self.var_5131dc90a37519d = self.var_9842326056fd7207.var_5131dc90a37519d ?? 2000;
  self.var_a1333e0889be8729 = self.var_9842326056fd7207.var_a1333e0889be8729 ?? 1;
  thread watchforsupersprintenhancedused();
}

function unsetsupersprintenhanced() {
  self notify(#"hash_d2402b2b9567b7e3");
}

function watchforsupersprintenhancedused() {
  self endon(#"hash_d2402b2b9567b7e3");
  self endon(#"disconnect");
  var_712cdbcf2abf339b = 0;

  while(self.var_5131dc90a37519d > var_712cdbcf2abf339b) {
    waitframe();

    if(self issupersprinting()) {
      deltatime = level.frameduration;
      var_712cdbcf2abf339b += deltatime;
    }
  }

  if(self.var_a1333e0889be8729) {
    gamelogic_mp::sethasdonecombat(self, 1);
  }
}