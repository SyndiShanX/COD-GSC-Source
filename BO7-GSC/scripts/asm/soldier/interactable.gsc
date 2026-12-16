/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\interactable.gsc
************************************************/

#using scripts\asm\asm;
#using scripts\asm\asm_bb;

#namespace interactable;

function onlevelload() {
  registerinteractable("example", &run_example_interactable);
}

function run_example_interactable(asmname, statename, animationdata) {
  iprintlnbold("Example Interactable is Running.");
  covernode = asm_bb::bb_getcovernode();
  assert(covernode);
  self setflaggedanimknobrestart(statename, animationdata, 1, 0.2, 1);
  asm::asm_donotetracks(asmname, statename);
}

function registerinteractable(interactable, func) {
  if(!isDefined(level.interactables)) {
    level.interactables = [];
  }

  level.interactables[interactable] = func;
}

function disableinteractable() {
  assert(isnode(self));

  if(isDefined(self.interaction)) {
    self.disableinteraction = 1;
  }
}

function shouldplayinteractable(asmname, statename, tostatename, params) {
  covernode = asm_bb::bb_getcovernode();

  if(isDefined(covernode) && isDefined(covernode.interactable) && !isDefined(covernode.disableinteraction)) {
    return true;
  }

  return false;
}

function interactablefinished(asmname, statename, tostatename, params) {
  return asm::asm_eventfired(asmname, "interactable_finished");
}

function chooseaniminteractable(asmname, statename, params) {
  covernode = asm_bb::bb_getcovernode();
  assert(isDefined(covernode));
  assert(isDefined(covernode.interactable));
  return asm::asm_lookupanimfromalias(statename, covernode.interactable);
}

function playinteractable(asmname, statename, params) {
  self endon(statename + "_finished");
  animations = asm::asm_getanim(asmname, statename);
  covernode = asm_bb::bb_getcovernode();
  assert(isDefined(covernode));
  assert(isDefined(covernode.interactable));
  assert(isDefined(level.interactables[covernode.interactable]), "<dev string:x24>" + covernode.interactable + "<dev string:x32>");
  covernode.disableinteraction = 1;
  [[level.interactables[covernode.interactable]]](asmname, statename, animations);
  asm::asm_fireevent(asmname, "interactable_finished");
}

function interactableterminate(asmname, statename, params) {}