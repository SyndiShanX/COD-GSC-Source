/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a37c8d34c31ea89.gsc
**********************************************/

#using script_32d93a194074fa6a;

#namespace namespace_517be00f79c3b2d1;

function function_288799208b288538(var_30f5911682eef112) {
  assert(isPlayer(self));
  var_eb5c8d8f1c731c88 = ftue_tip::function_cd5fd90805a9ca0c(var_30f5911682eef112);

  if(!isDefined(var_eb5c8d8f1c731c88)) {
    assertmsg("<dev string:x24>" + var_30f5911682eef112 + "<dev string:x56>" + level.ftuetips_table);
    return;
  }

  self function_d2a273677c172e83(level.var_de493e132c51b355[var_eb5c8d8f1c731c88]);
}

function function_90936c636db04625() {
  assert(isPlayer(self));
  self function_d2a273677c172e83(0);
}

function function_b3dcb6195a98434a() {
  function_7a61f058b7ceec5();
}

function private function_7a61f058b7ceec5() {
  level.var_de493e132c51b355 = [];
  visibilitylist = getscriptbundle("ftuehudvisibilitylist:ftuehudvisibility_list_mgl").ftuehudvisibility_list;

  foreach(tip in level.ftuetips_table) {
    var_539157e23b578d90 = getscriptbundlefieldvalue(hashcat(%"hash_6b016976aff9ae9f", tip.bundle), #"visibilitybundle");

    if(isDefined(var_539157e23b578d90)) {
      for(var_3bd7a8548033c7ca = 0; visibilitylist[var_3bd7a8548033c7ca].bundle != var_539157e23b578d90 && var_3bd7a8548033c7ca < visibilitylist.size; var_3bd7a8548033c7ca++) {}

      level.var_de493e132c51b355[tip.bundle] = var_3bd7a8548033c7ca + 1;
    }
  }
}