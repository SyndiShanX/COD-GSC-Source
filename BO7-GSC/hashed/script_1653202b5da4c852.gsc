/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1653202b5da4c852.gsc
**********************************************/

#using scripts\asm\asm;

#namespace vortex_pull_asm;

function function_ce5ce421e9851b5b(asmname, statename, params) {
  self endon(#"death");
  self endon(#"end_vortex_pull");

  while(true) {
    self waittill(#"hash_e691753f5e81b8e8");
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}

function function_6c7cf4d91a3b23af(asmname, statename, params) {
  self endon(#"death");
  self endon(#"end_vortex_pull");

  while(true) {
    if(self.var_507d3f5433b78f74) {
      self animmode("noclip");

      if(isDefined(self.vortex_pull_angles)) {
        self orientmode("face angle 3d", self.vortex_pull_angles);
      }
    } else {
      self motionwarpcancel();
      self animmode("normal");
      self orientmode("face motion");
    }

    waitframe();
  }
}