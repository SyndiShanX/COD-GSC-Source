/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b2de54bb095a387.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_658e4a12dc722c32;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_replate", &init);
}

function init() {
  utility::registersharedfunc(#"fast_replate", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_replate", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_639ed4b838038c2e) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"fast_replate"][var_639ed4b838038c2e];
  var_c6c00d97c5d4b6c6 = var_337abaf6a67108d0.var_2971918bccb78795;
  wait_time = var_337abaf6a67108d0.var_36d92ab90802deef;
  post_time = var_337abaf6a67108d0.var_e9d3462354b3f278;

  if(!var_c6c00d97c5d4b6c6 || !wait_time || !post_time) {
    assertmsg("<dev string:x24>");
    return false;
  }

  timescale = function_c8825b667bfcb2ba(var_639ed4b838038c2e);
  self.var_b5aa4d92b057757e = {
    #var_e3ad7d27298ad759: timescale * post_time, #waittime: timescale * wait_time, #armorname: var_c6c00d97c5d4b6c6
  };
  perk::giveperk("specialty_skill_fast_replate");
  self setclientomnvar("skill_fast_replate_perk_tier", var_639ed4b838038c2e);
  return true;
}

function private function_c51f1692ecb73bfe() {
  if(isDefined(self.perks["specialty_skill_fast_replate"])) {
    perk::removeperk("specialty_skill_fast_replate");
  }

  self setclientomnvar("skill_fast_replate_perk_tier", 0);
  self.var_b5aa4d92b057757e = undefined;
}

function private function_c8825b667bfcb2ba(var_639ed4b838038c2e) {
  timescale = 1;

  switch (var_639ed4b838038c2e) {
    case 0:
      timescale = getdvarfloat(@ "hash_334ad5571187f4e2");
      break;
    case 1:
      timescale = getdvarfloat(@ "hash_334ad6571187f715");
      break;
    case 2:
      timescale = getdvarfloat(@ "hash_334ad3571187f07c");
      break;
  }

  return timescale;
}

function private give_perk(perk_name) {
  if(!isDefined(perk_name) || perk_name == "NONE") {
    return;
  }

  perk::giveperk(perk_name);
  self.var_167bcec9f1ad8d8f = perk_name;
}

function private function_50fef9089f76661b() {
  perk_name = self.var_167bcec9f1ad8d8f;
  self.var_167bcec9f1ad8d8f = undefined;

  if(!isDefined(perk_name) || perk_name == "NONE") {
    return;
  }

  if(!isDefined(self.perks[perk_name])) {
    return;
  }

  perk::removeperk(perk_name);
}