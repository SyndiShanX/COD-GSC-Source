/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3769680bff709367.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_658e4a12dc722c32;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_replate", &init);
}

function init() {
  utility::registersharedfunc(#"fast_replate", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"fast_replate", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_replate", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  time_scale = function_c8825b667bfcb2ba(var_337abaf6a67108d0.skilllevel);

  if(var_337abaf6a67108d0.var_36d92ab90802deef) {
    var_337abaf6a67108d0.var_512377cf3cc9871 = time_scale * var_337abaf6a67108d0.var_36d92ab90802deef;
  }

  if(var_337abaf6a67108d0.var_e9d3462354b3f278) {
    var_337abaf6a67108d0.var_be984451d5c647a = time_scale * var_337abaf6a67108d0.var_e9d3462354b3f278;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_2971918bccb78795, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_512377cf3cc9871, "<dev string:x75>");
  assert(var_337abaf6a67108d0.var_be984451d5c647a, "<dev string:xbe>");
  self.var_3a179564ddf30dd8 = {
    #bundle: var_337abaf6a67108d0
  };
  perk::giveperk("specialty_skill_fast_replate");
  self setclientomnvar("skill_fast_replate_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(self.perks["specialty_skill_fast_replate"])) {
    perk::removeperk("specialty_skill_fast_replate");
  }

  self setclientomnvar("skill_fast_replate_perk_tier", 0);
  self.var_3a179564ddf30dd8 = undefined;
}

function private function_c8825b667bfcb2ba(skill_level) {
  timescale = 1;

  switch (skill_level) {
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