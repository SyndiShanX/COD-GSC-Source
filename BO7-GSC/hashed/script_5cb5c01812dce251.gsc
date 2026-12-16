/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cb5c01812dce251.gsc
**********************************************/

#namespace namespace_4137a551004cc8ee;

function function_a77191c10ba90df(task) {
  isdisabled = 0;

  isdisabled = getdvarint(@ "bot_disableallai");

  return isdisabled ? anim.success : anim.failure;
}

function function_525af446221f4d14(taskid, params) {
  assert(isDefined(params));
  assert(isstring(params));
  self[[level.bot_funcs["bot_set_personality"]]](params);
}

function function_df4acfd9410a4c05(taskid, params) {
  assert(isDefined(params));
  assert(isstring(params));

  if(!isDefined(self.var_b0000032ff7f222e)) {
    self.var_b0000032ff7f222e = [];
  }

  if(isDefined(level.var_459ccf2d40b9dfe8[params])) {
    self.var_b0000032ff7f222e[self.var_b0000032ff7f222e.size] = params;
    return;
  }

  assertmsg("<dev string:x24>" + params);
}