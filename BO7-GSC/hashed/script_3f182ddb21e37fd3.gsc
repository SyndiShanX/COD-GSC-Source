/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f182ddb21e37fd3.gsc
**********************************************/

#namespace namespace_3637061638c5e37a;

function event_handler[event_7771f42d9af6f501] function_b0d971f557f68ee1(var_c302f492e874f708) {
  if(!isDefined(var_c302f492e874f708.func_name) || var_c302f492e874f708.func_name == "") {
    function_612027041bb19b92(var_c302f492e874f708.id, 11, "No RPC function specified in the request, make sure the request has the func attribute");
    return;
  }

  key = tolower(var_c302f492e874f708.func_name);
  var_a099c71c67be3301 = function_d55ddfb245d0337e(key);

  if(!isDefined(var_a099c71c67be3301)) {
    function_612027041bb19b92(var_c302f492e874f708.id, 12, "Requested function -->" + var_c302f492e874f708.func_name + "<-- is not found in the registered list");
    return;
  }

  func = level.var_b0d971f557f68ee1.var_1399aeb981021899[var_a099c71c67be3301];

  if(var_c302f492e874f708.var_e74eeb9a3d214a39 == 0) {
    res = [[func]]();
  } else {
    res = [[func]](var_c302f492e874f708);
  }

  if(!isDefined(res)) {
    res = "";
  }

  if(isstruct(res) && isDefined(res.error)) {
    function_8f0d9d60a5d9f985(var_c302f492e874f708.id, res.error);
    return;
  }

  function_452481af837a3feb(var_c302f492e874f708.id, res);
}

function function_6b8b68fa6ee6a023(function_name, var_1bbadcd67f17a670, var_786410cf201a90f = "core") {
  if(!level.var_b0d971f557f68ee1) {
    level.var_b0d971f557f68ee1 = {
      #var_d7e300661ef0dae7: [], #var_1399aeb981021899: [], #var_cd168e2e3fc27659: []
    };
  }

  func_name = tolower(function_name);
  var_a099c71c67be3301 = function_d55ddfb245d0337e(func_name);

  if(!isDefined(var_a099c71c67be3301)) {
    level.var_b0d971f557f68ee1.var_cd168e2e3fc27659[level.var_b0d971f557f68ee1.var_cd168e2e3fc27659.size] = func_name;
    level.var_b0d971f557f68ee1.var_1399aeb981021899[level.var_b0d971f557f68ee1.var_1399aeb981021899.size] = var_1bbadcd67f17a670;
    level.var_b0d971f557f68ee1.var_d7e300661ef0dae7[level.var_b0d971f557f68ee1.var_d7e300661ef0dae7.size] = tolower(var_786410cf201a90f);
  }
}

function private function_d55ddfb245d0337e(function_name) {
  foreach(index, var_9993c3791ecfc107 in level.var_b0d971f557f68ee1.var_cd168e2e3fc27659) {
    if(var_9993c3791ecfc107 == function_name) {
      return index;
    }
  }
}

function function_8ecfff37b1877ba2(var_667fe4bee731c8a4, error_message) {
  res = spawnStruct();
  res.error = function_8cf0344f785bb62f(var_667fe4bee731c8a4, error_message);
  return res;
}

function private function_8cf0344f785bb62f(var_667fe4bee731c8a4, error_message) {
  var_ff73cc45548bbb54 = spawnStruct();
  var_ff73cc45548bbb54.var_667fe4bee731c8a4 = var_667fe4bee731c8a4;
  var_ff73cc45548bbb54.message = error_message;
  return var_ff73cc45548bbb54;
}

function private function_612027041bb19b92(id, var_667fe4bee731c8a4, error_message) {
  assert(0, error_message);
  var_6a2189d590ae5d05 = function_8cf0344f785bb62f(var_667fe4bee731c8a4, error_message);
  function_8f0d9d60a5d9f985(id, var_6a2189d590ae5d05);
}