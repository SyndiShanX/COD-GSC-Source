/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\custom.gsc
******************************************/

#using scripts\asm\asm;
#using scripts\asm\asm_bb;

#namespace custom;

function shouldstartcustomidle(asmname, statename, tostatename, params) {
  self notify(#"cap_custom_arrival");
  return isDefined(self.var_a8a291466167d301);
}

function shouldcustomexit(asmname, statename, tostatename, params) {
  return asm_bb::bb_moverequested() && isDefined(self.var_14a566d25ec03787);
}

function shouldstopcustomidle(asmname, statename, tostatename, params) {
  return !isDefined(self.var_a8a291466167d301);
}

function chooseanim_customidle(asmname, statename, params) {
  assert(isDefined(self.var_a8a291466167d301));
  return asm::asm_getrandomanim(asmname, self.var_a8a291466167d301);
}

function function_b5e61199ec6db98a(asmname, statename, tostatename, params) {
  return isDefined(self.customarrivalhandler);
}

function function_1ea336606bece3cb(asmname, statename, params) {
  assert(isDefined(self.customarrivalhandler));
  self[[self.customarrivalhandler]]();
}