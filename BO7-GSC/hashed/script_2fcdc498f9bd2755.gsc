/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2fcdc498f9bd2755.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_be1622f5fb5e7d20;

function function_86c3ceda23aed5fc() {
  if(!utility::issharedfuncdefined(#"hash_4fe590e62f0ec2c", #"hash_11d54acd73f87f49")) {
    return 0;
  }

  return utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_11d54acd73f87f49");
}

function function_7005090cf0b8fc8(range) {
  if(!function_86c3ceda23aed5fc()) {
    return;
  }

  if(self.var_dcb2774b443b5096.barricade) {
    return self.var_dcb2774b443b5096.barricade;
  }

  radius = range ?? 64;
  neg = self getnearbynegotiationinfo(radius);

  if(neg && neg["node"]) {
    name = neg["node"].script_noteworthy;

    if(name) {
      return utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_91da24f89d8fbf1f", name);
    }
  }
}

function function_b2304943992be2d5() {
  if(!function_86c3ceda23aed5fc()) {
    return false;
  }

  chunk = self.var_dcb2774b443b5096.chunk;
  return chunk && chunk.state != "destroyed";
}

function function_abf97cf701ada09(barricade) {
  level endon(#"game_ended");
  self endon(#"death");
  chunk = barricade utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_fc34a846424fd415", "repaired");

  if(!chunk) {
    return;
  }

  if(!isDefined(self.var_dcb2774b443b5096)) {
    self.var_dcb2774b443b5096 = {};
  }

  self.var_dcb2774b443b5096.barricade = barricade;
  self.var_dcb2774b443b5096.chunk = chunk;
  self.var_dcb2774b443b5096.var_83b2651228d887a3 = 0;
  callback::callback(#"hash_ac987ecfe2199639");
  callback::add("on_zombie_ai_killed", &on_killed);
  self waittill(#"hash_de5cdbee5fa37523");
  holdtime = getdvarfloat(@ "hash_640eb41785946409", 1);
  chunk utility::waittill_any_timeout(holdtime, "barricade_chunk_tear_interrupted");
  callback::callback(#"hash_1422ba4cf377766c");
  self waittill(#"hash_f5ddce4815b88743");
  self.var_dcb2774b443b5096.barricade = undefined;
  self.var_dcb2774b443b5096.chunk = undefined;
  callback::remove("on_zombie_ai_killed", &on_killed);
}

function private on_killed(params) {
  if(self.var_dcb2774b443b5096.chunk) {
    self.var_dcb2774b443b5096.chunk notify(#"barricade_chunk_tear_interrupted");
    self.var_dcb2774b443b5096.barricade = undefined;
    self.var_dcb2774b443b5096.chunk = undefined;
  }
}

function function_7cd4f0bd464a6198(taskid, params) {
  if(function_b2304943992be2d5()) {
    return anim.success;
  }

  radius = params ?? 64;
  barricade = function_7005090cf0b8fc8(radius);

  if(barricade && barricade.state != "destroyed") {
    return anim.success;
  }

  return anim.failure;
}

function function_8791ff6ab08ed815(taskid, params) {
  if(function_b2304943992be2d5()) {
    return anim.failure;
  }

  radius = params ?? 64;
  barricade = function_7005090cf0b8fc8(radius);

  if(barricade && barricade.state != "destroyed") {
    self clearpath();
    thread function_abf97cf701ada09(barricade);
  }

  return anim.success;
}

function function_f9fe8d1ef968e84a(taskid, params) {
  if(function_b2304943992be2d5()) {
    return anim.running;
  }

  return anim.failure;
}

function function_c81cef22587fb8e(taskid, params) {
  return anim.success;
}