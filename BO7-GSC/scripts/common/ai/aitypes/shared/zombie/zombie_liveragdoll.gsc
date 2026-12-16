/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_liveragdoll.gsc
**************************************************************************/

#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_2b061fdb82f4aba;

function function_3e68edf0cd485244(taskid, params) {
  if(!utility::ent_flag("in_liveragdoll")) {
    return anim.failure;
  }

  return anim.running;
}

function function_6273f9e3a020d096(source_pos, intensity) {
  if(!isDefined(source_pos)) {
    return false;
  }

  if(function_47a5a829160e2894()) {
    return false;
  }

  if(!self asmhasstate(self.asmname, "live_ragdoll_start")) {
    return false;
  }

  if(getdvarint(@ "hash_dee78f8c41d19b65", 0) > 0) {
    var_d16f112cec89a804 = vectorNormalize(self.origin - source_pos);
    self function_1d5453a0507b54e1("head", var_d16f112cec89a804 * intensity, 1, 0);
  } else {
    self startliveragdoll();
  }

  asm::function_7256f5ba459c840b("live_ragdoll_start");
  return true;
}

function function_47a5a829160e2894() {
  return utility::ent_flag("in_liveragdoll");
}