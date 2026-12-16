/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ca2af83fc465375.gsc
*********************************************/

#using scripts\asm\asm;

#namespace namespace_69de094c38cf2d84;

function function_609bb007d270ea2b() {
  asm::function_7256f5ba459c840b(self.var_ffac047c12bfb401 ?? "vehicle_attack_in");
}

function function_4a67513563b1f915() {
  var_2018c76b25f154cc = self.var_4cb37b033af98c65 ?? "vehicle_attack_leap_intro";

  if(isDefined(self.asmname)) {
    var_52ea5c225b7a292e = asm::asm_getanim(self.asmname, var_2018c76b25f154cc, "tag_ai_linkto_right");

    if(isDefined(var_52ea5c225b7a292e) && var_52ea5c225b7a292e != -1) {
      var_a1751522235d0f1f = asm::asm_getxanim(var_2018c76b25f154cc, var_52ea5c225b7a292e);

      if(isanimation(var_a1751522235d0f1f)) {
        animlength = getanimlength(var_a1751522235d0f1f);
      }
    }
  }

  return (animlength ?? 0.6) / self._blackboard.var_53d396aac913b6e9;
}