/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\cp.gsc
**************************************/

#namespace cp;

function transition_parachutestate(asmname, statename, tostatename, params) {
  return self._blackboard.parachutestate == params;
}

function function_563c078ca2aa117c(asmname, statename, tostatename, params) {
  return self codemoverequested() && isDefined(self.grenade);
}