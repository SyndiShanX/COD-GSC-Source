/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13cab9bb838249e4.gsc
**********************************************/

#using scripts\asm\asm;

#namespace namespace_e37d5618fa22d025;

function playdeathanim_melee_ragdolldelayed(asmname, statename, params) {
  var_39474a4f2b767d61 = isagent(self);

  if(!var_39474a4f2b767d61) {
    if(isDefined(self.meleestatename)) {
      time = params;

      if(!isDefined(time)) {
        time = 10;
      }

      asm::asm_donotetrackswithtimeout(asmname, self.meleestatename, time);
    }
  }

  if(!isDefined(self)) {
    return;
  }

  if(!var_39474a4f2b767d61) {
    self startragdoll();
    wait 0.1;
  }
}