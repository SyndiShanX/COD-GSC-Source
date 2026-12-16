/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20ff1caba7a9b078.gsc
**********************************************/

#namespace namespace_71a06ce99f08ed83;

function function_a329e534646f2e1f(asmname, statename, params) {
  self endon(#"death");
  self endon(#"terminate_idle");

  while(true) {
    var_7d83f520111c08a5 = isDefined(self._blackboard) && self._blackboard.zombieattractoristarget;

    if(!var_7d83f520111c08a5 && isalive(self.enemy)) {
      self orientmode("face enemy");
    } else {
      self orientmode("face current");
    }

    waitframe();
  }
}