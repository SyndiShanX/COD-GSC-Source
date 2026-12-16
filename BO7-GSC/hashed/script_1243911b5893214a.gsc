/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1243911b5893214a.gsc
**********************************************/

#using scripts\asm\asm;

#namespace namespace_8cc45f6ac3dbf4a3;

function function_900d9a0c3d79020e(state_name) {
  assert(isstring(state_name));
  self.var_878a729dd9083870 = state_name;
}

function function_d5c5dea62200a953(var_f5892c3814093795, var_3b9e4a3352ba8b8b) {
  self.var_f5892c3814093795 = var_f5892c3814093795;
  self.var_3b9e4a3352ba8b8b = var_3b9e4a3352ba8b8b;
}

function function_84c727598edf2b8a() {
  if(isDefined(self.var_f5892c3814093795)) {
    var_63980231c864f4c2 = [[self.var_f5892c3814093795]]();

    if(var_63980231c864f4c2) {
      assert(isDefined(self.var_3b9e4a3352ba8b8b));
      [[self.var_3b9e4a3352ba8b8b]]();
      return;
    }
  }

  if(self.var_d6894f01a36b4ff3.var_8485529ab74d2d37) {
    asm::function_7256f5ba459c840b("explode_in");
    return;
  }

  asm::function_7256f5ba459c840b(self.var_878a729dd9083870 ?? "melee_in");
}