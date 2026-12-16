/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5330a6b7be1af895.gsc
**********************************************/

#using scripts\asm\asm;

#namespace namespace_4b36059e132389a0;

function function_2e07ff330cc2ccf3() {
  var_51bd92a96b2f2068 = 10;

  if(isDefined(self.asmname)) {
    var_8eee94d91eab4f36 = asm::asm_getanim(self.asmname, "necrotic_beam", "beam");

    if(isDefined(var_8eee94d91eab4f36) && var_8eee94d91eab4f36 != -1) {
      var_f57a421e6cace9f7 = asm::asm_getxanim("necrotic_beam", var_8eee94d91eab4f36);

      if(isanimation(var_f57a421e6cace9f7)) {
        animlength = getanimlength(var_f57a421e6cace9f7);
      }
    }
  }

  return animlength ?? var_51bd92a96b2f2068;
}