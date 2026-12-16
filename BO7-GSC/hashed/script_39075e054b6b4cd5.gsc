/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39075e054b6b4cd5.gsc
**********************************************/

#using scripts\common\ai\aitypes\stealth.gsc;
#using scripts\asm\asm_bb;

#namespace civilian_logic;

function initcivilian(taskid) {
  if(isDefined(self.bt.initiated)) {
    return anim.success;
  }

  self setcanusecover(0, "entity");
  asm_bb::bb_civilianrequestspeed(170);
  self.ignoresuppression = 1;
  self.disableplayeradsloscheck = 1;
  self.ignoreplayersuppressionlines = 1;
  self.nextlookforcovertime = 9999999;

  if(!(isDefined(self.animplaybackrate) && isDefined(self.moveplaybackrate))) {
    self.animplaybackrate = 0.97 + randomfloat(0.13);
    self.movetransitionrate = 0.97 + randomfloat(0.13);
    self.moveplaybackrate = self.movetransitionrate;
    self.sidesteprate = 1.35;
  }

  stealth::initstealthfunctions();
  self.fnsetstealthstate = &setstealthstate_neutral;
  self.bt.initiated = 1;
  return anim.success;
}

function setstealthstate_neutral(statename, e) {
  if(statename != "combat") {
    statename = "idle";
  }

  return stealth::scrsetstealthstate(statename, e);
}

function function_df6e746bd5efd6ba(taskid) {
  initcivilian(taskid);
  self registerciv();
  self function_8dea53a2dfc74f94(1);
  return anim.success;
}

function civgetbsmstate(taskid) {
  state = asm_bb::bb_getcivilianstate();

  switch (state) {
    case #"hash_fec408e3f7407354":
      return "InPanic";
    case #"hash_bdb1547441050414":
      return "InAlert";
    case #"hash_46fdaf04e9be63e4":
      return "InIdle";
    default:
      return "InIdle";
  }
}

function interactioncleanup(taskid) {
  iprintlnbold("Terminating Interaction");
}

function Civilian_StopPatrol(taskid) {
  self notify(#"stop_going_to_node");
  return anim.success;
}