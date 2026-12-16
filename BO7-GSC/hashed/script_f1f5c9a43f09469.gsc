/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f1f5c9a43f09469.gsc
*********************************************/

#using scripts\asm\asm;
#using scripts\common\ai;

#namespace namespace_65acc14ac0ec2fc0;

function function_69a31b41760ca357(asmname, statename, params) {
  if(self.var_3931e86a9ecb52f6) {
    return;
  }

  self.var_3931e86a9ecb52f6 = 1;
  self.animname = self.animsetname;
  asm::function_d82cb83c9c260d49(1);
}

function function_b71879fcc66152d3(asmname, statename, tostatename, params) {
  path = self getpath(1);

  if(isDefined(path) && path.size > 1 && !ai::function_4dfef669cb588e3f(self)) {
    forward = anglesToForward(self.angles);

    if(vectordot2(forward, path[0] - self.origin) < 0 && vectordot2(forward, path[1] - self.origin) < 0) {
      return true;
    }
  }

  return false;
}

function function_c65472fa0768168c(asmname, statename, tostatename, params) {
  return (self.var_3cc8731d810f2b1a || self.var_be370ee8d86e6772) && !ai::function_4dfef669cb588e3f(self);
}

function function_ed06c8130cf7890a(asmname, statename, params) {
  if(self.var_3cc8731d810f2b1a) {
    alias = "center";
  } else {
    alias = "default";
  }

  return asm::asm_lookupanimfromalias(statename, alias);
}

function function_5c07b6d55e1f8c45(asmname, statename, params) {
  if(!isDefined(self.var_21cbe54bf8835bf7)) {
    self.var_21cbe54bf8835bf7 = self.angles;
  }

  self dontinterpolate();
  self forceteleport(self.var_aa3cf41f66a0769 + (0, 0, 3000), self.var_21cbe54bf8835bf7);
  self.var_21cbe54bf8835bf7 = undefined;
}

function function_94080bc01c488693(asmname, statename, params) {
  if(self.var_3cc8731d810f2b1a) {
    alias = "center";
  } else {
    alias = "default";
  }

  self.var_3cc8731d810f2b1a = undefined;
  self.var_be370ee8d86e6772 = undefined;
  return asm::asm_lookupanimfromalias(statename, alias);
}

function function_96a8ebc7db69ed4(asmname, statename, params) {
  self.var_3cc8731d810f2b1a = undefined;
  self.var_be370ee8d86e6772 = undefined;
  self notify(#"hash_75719fa2fd6584eb");
}