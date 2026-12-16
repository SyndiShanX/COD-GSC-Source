/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5bcddb9b3157c08c.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_9bde28f6fb0d35d1;

function function_faf7ed88035696ef(var_5e9f79c4da501125, var_39cb857719e8f3ce, var_8114f7a539248a1, end_notify) {
  self endon(end_notify);
  self endon(#"death_or_disconnect");
  assert(var_5e9f79c4da501125, "<dev string:x24>");
  assert(var_39cb857719e8f3ce > 0, "<dev string:x41>");
  assert(var_8114f7a539248a1 > 0, "<dev string:x68>");

  if(self.var_3b2945185cdb3574 && self.var_3b2945185cdb3574 != var_5e9f79c4da501125) {
    return;
  }

  self.var_3b2945185cdb3574 = var_5e9f79c4da501125;
  var_d7f7ca906a004ed4 = utility::callsharedfunc(#"skills", #"hash_6dc9835d47a52b35", var_5e9f79c4da501125) + 1;
  self setclientomnvar("ui_skill_boost_active_skill_index", var_d7f7ca906a004ed4);
  var_e04f8d5964736156 = min(var_39cb857719e8f3ce / var_8114f7a539248a1, 1);
  self setclientomnvar("ui_skill_boost_active_fill_percentage", var_e04f8d5964736156);
  thread function_93236e3c1438aa71("ui_skill_boost_active_fill_percentage", var_39cb857719e8f3ce, var_8114f7a539248a1, end_notify, var_5e9f79c4da501125);
}

function function_4d56ceca482a18bb(var_5e9f79c4da501125) {
  assert(var_5e9f79c4da501125, "<dev string:x24>");

  if(var_5e9f79c4da501125 && self.var_3b2945185cdb3574 != var_5e9f79c4da501125) {
    return;
  }

  self setclientomnvar("ui_skill_boost_active_fill_percentage", 0);
  self setclientomnvar("ui_skill_boost_active_skill_index", 0);
  self.var_3b2945185cdb3574 = undefined;
}

function private function_93236e3c1438aa71(var_9d644ab6aa074e79, var_39cb857719e8f3ce, var_8114f7a539248a1, end_notify, var_30d1e904fc7d78db) {
  self notify(#"hash_ded01897b659c53e");
  self endon(#"hash_ded01897b659c53e");
  self endon(end_notify);
  self endon(#"death_or_disconnect");
  var_b224e370740a645b = var_39cb857719e8f3ce * 1000;
  var_b778863c27ea3cf2 = var_8114f7a539248a1 * 1000;
  end_time = gettime() + var_b224e370740a645b;

  while(gettime() < end_time) {
    var_3de235132c9e6d2f = end_time - gettime();
    progress = var_3de235132c9e6d2f / var_b778863c27ea3cf2;
    self setclientomnvar(var_9d644ab6aa074e79, progress);
    wait 0.05;
  }

  function_4d56ceca482a18bb(var_30d1e904fc7d78db);
}