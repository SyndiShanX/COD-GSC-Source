/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d770662de554104.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\asm\cap;
#using scripts\common\cap;

#namespace call_reinforcements;

function getfunction(funcid) {
  switch (funcid) {
    case #"hash_dab0d83df51da4d":
      return &onuserinit;
    case #"hash_722d767fd6d40f56":
      return &onuserterminate;
    case #"hash_256644959193a6c7":
      return &callreinforcements;
  }

  assertmsg("<dev string:x24>" + funcid);
}

function onuserinit(interactionid) {}

function onuserterminate(interactionid) {
  self clearbtgoal(1);
  self notify(#"hash_ab327ecc486f251c");
}

function callreinforcements(statename, params) {
  self endon(#"death");
  self endon(#"hash_ab327ecc486f251c");
  callreinforcementsbundle = getscriptbundle("ai_behavior_call_reinforcements:ai_behavior_call_reinforcements_default");

  if(!isDefined(callreinforcementsbundle)) {
    assertmsg("<dev string:x42>");
    return;
  }

  self setbtgoalstationary(1);
  self setbtgoalRadius(1, 12);
  capname = "cap_call_reinforcements";

  if(self.asmname != capname) {
    cap::cap_start(capname, "cap_call_reinforcements");
  }

  self playSound("dx_br_dbos_dbli_dbtp_bitr");
  thread function_9bccbee61c4d560d(callreinforcementsbundle.var_45aca519a5278d6);
  self waittill(#"cap_exit_completed");
}

function function_9bccbee61c4d560d(calllength) {
  self endon(#"death");
  self endon(#"hash_ab327ecc486f251c");
  wait calllength;

  if(isDefined(level.agent_funcs)) {
    spawnreinforcementsfunc = level.agent_funcs["spawn_reinforcements"];

    if(isDefined(spawnreinforcementsfunc)) {
      [[spawnreinforcementsfunc]](self.origin, 0, 1);
    }
  }

  asm::asm_fireevent(self.asmname, "call_reinforcements_loop_end");
}

function callreinforcementschooseanim(asmname, statename, params) {
  sectionname = params;

  if(!isDefined(sectionname)) {
    assertmsg("<dev string:xb4>");
    return;
  }

  stance = asm_bb::bb_getrequestedstance();
  coverstate = asm_bb::bb_getrequestedcoverstate();
  animname = "call_reinforcements";

  if(coverstate != "exposed") {
    covernode = asm_bb::bb_getcovernode();

    if(isDefined(covernode)) {
      covertype = covernode.type;

      switch (covertype) {
        case #"hash_cd3ffe799551db82":
          animname += "_cover_right_" + stance;
          break;
        case #"hash_e1d8e1adebed5a61":
          animname += "_cover_left_" + stance;
          break;
        case #"hash_c3b74422dec48736":
          animname += "_cover_crouch";
          break;
        case #"hash_78b110033ccb68b0":
          animname += "_cover_stand";
          break;
      }
    }
  }

  animname += "_" + sectionname;
  alternativename = asm_cap::cap_lookupanimfromalias(statename, animname);
  return alternativename;
}