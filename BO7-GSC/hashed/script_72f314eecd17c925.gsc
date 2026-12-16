/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_72f314eecd17c925.gsc
**********************************************/

#namespace namespace_6c82574868b070c3;

function function_603cb2783e12568c(var_4e250044c834f802, var_2a6412b65b3b85dc, var_4d6e31701cd8323) {
  var_f19d6458dc53122d = {};
  var_f19d6458dc53122d.var_4e250044c834f802 = var_4e250044c834f802;
  var_f19d6458dc53122d.var_2a6412b65b3b85dc = var_2a6412b65b3b85dc;
  var_f19d6458dc53122d.var_4d6e31701cd8323 = var_4d6e31701cd8323;
  return var_f19d6458dc53122d;
}

function function_ada7ba1ebece5ddd(currentargument) {
  self.var_8bf6b45f43883633 = 1;
  self.currentargument = currentargument;
  self.actionstarttime = gettime();
}

function function_e58c06eabfee4606() {
  self.var_8bf6b45f43883633 = undefined;
  self.currentargument = undefined;
  self.actionstarttime = undefined;
}

function function_cba069b412001a09(argument) {
  if(!self.var_8bf6b45f43883633) {
    return 0;
  }

  if(!isDefined(self.var_2a6412b65b3b85dc)) {
    return 0;
  }

  if(isDefined(self.currentargument) != isDefined(argument)) {
    return 0;
  }

  if(isDefined(self.currentargument)) {
    if(isDefined(self.var_4e250044c834f802)) {
      if(![[self.var_4e250044c834f802]](self.currentargument, argument)) {
        return 0;
      }
    } else {
      assert(!isstruct(self.currentargument), "<dev string:x24>");

      if(self.currentargument != argument) {
        return 0;
      }
    }
  }

  sunkcost = (gettime() - self.actionstarttime) * self.var_2a6412b65b3b85dc * 0.001;

  if(sunkcost > self.var_4d6e31701cd8323) {
    sunkcost = self.var_4d6e31701cd8323;
  }

  return sunkcost;
}