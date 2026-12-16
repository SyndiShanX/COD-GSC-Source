/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_146b12d3d1432238.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_ccddf2dfc31fe0ac;

function autoexec main() {
  utility::registersharedfunc(#"assisted_targeting", #"applydisabled", &applydisabled);
  utility::registersharedfunc(#"assisted_targeting", #"removedisabled", &removedisabled);
}

function private applydisabled() {
  if(!self) {
    return;
  }

  if(!isDefined(self.var_418616ac3196a5a)) {
    self.var_418616ac3196a5a = 0;
  }

  self.var_418616ac3196a5a++;
  self function_ee1c16d57db89f98(0);
}

function private removedisabled() {
  if(!self) {
    return;
  }

  if(self.var_418616ac3196a5a > 1) {
    self.var_418616ac3196a5a--;
    return;
  }

  self.var_418616ac3196a5a = undefined;
  self function_ee1c16d57db89f98(1);
}