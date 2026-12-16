/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65edb3af065afcd2.gsc
**********************************************/

#using script_3f182ddb21e37fd3;

#namespace namespace_e30ef3357d6636b;

function event_handler[testautomation] main() {
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testargsloop", &function_b3b21e40a0c4a341, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testemptyreturn", &function_5763dcad5cae58ef, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testreturnemptystring", &function_eb15e67042f945c1, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testnoparams", &function_6f77323361c8cd1b, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testreturntype", &function_a23e1e7ff6c66a02, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testwait", &test_wait, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testreturnerror", &function_7a5d2ecb8080ce74, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testreturnresultanderror", &function_10c9d95e9577a50, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testreturnarray", &function_6677d2a809f46173, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testhelloworldhashedstring", &function_ee0379b2327257b2, "test");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("testunattendedhasheddvar", &function_9d542ed965bb1f01, "test");
}

function private function_b3b21e40a0c4a341(params) {
  return params;
}

function private function_5763dcad5cae58ef(params) {}

function private function_eb15e67042f945c1(params) {
  return "";
}

function private function_6f77323361c8cd1b() {
  return "no_args_function_return_value";
}

function private function_7a5d2ecb8080ce74() {
  return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(17, "error message");
}

function private function_10c9d95e9577a50() {
  res = namespace_3637061638c5e37a::function_8ecfff37b1877ba2(23, "The error message from test_return_result_and_error");
  res.var_756df1ea3f9cddad = 1;
  res.var_5fc4e1158fb7cbe1 = "stringval";
  res.var_42b6ea2766862e06 = "";
  res.var_24acaf1a3e24302c = 1.5;
  res.var_bf7aee1fb44feec5 = [1, "str", 1.5];
  res.var_f1ba8005fd224ae8 = [];
  return res;
}

function private function_6677d2a809f46173() {
  res = spawnStruct();
  res.var_756df1ea3f9cddad = 1;
  res.var_5fc4e1158fb7cbe1 = "stringval";
  res.var_42b6ea2766862e06 = "";
  res.var_24acaf1a3e24302c = 1.5;
  res.var_bf7aee1fb44feec5 = [1, "str", 1.5];
  res.var_f1ba8005fd224ae8 = [];
  return res;
}

function private function_a23e1e7ff6c66a02(params) {
  if(params.return_value) {
    return params.return_value;
  }
}

function private test_wait(params) {
  if(params.delay) {
    wait params.delay;
    return params.delay;
  }

  return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(40, "Test wait called without delay parameter");
}

function private function_ee0379b2327257b2(params) {
  if(isxhash(params.clear)) {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'clear' is not supposed to be an XHash");
  }

  if(params.clear != "hello_world") {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'clear' is supposed to be equal to 'hello_world'");
  }

  if(!isxhash(params.var_5b7079172cd66293)) {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'hashed' is supposed to be an XHash");
  }

  if(params.var_5b7079172cd66293 != #"hello_world") {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'hashed' is supposed to be equal to #x'hello_world'");
  }

  res = spawnStruct();
  res.clear = params.clear;
  res.var_5b7079172cd66293 = params.var_5b7079172cd66293;
  return res;
}

function private function_9d542ed965bb1f01(params) {
  if(isxhashdvar(params.clear_dvar)) {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'clear_dvar' is not supposed to be an XHashDvar");
  }

  if(params.clear_dvar != "unattended") {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'clear_dvar' is supposed to be equal to 'unattended'");
  }

  if(!isxhashdvar(params.var_f4f5debce837d831)) {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'hashed_dvar' is supposed to be an XHashDvar");
  }

  if(params.var_f4f5debce837d831 != @ "unattended") {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(42, "Parameter 'hashed_dvar' is supposed to be equal to #d'unattended'");
  }

  res = spawnStruct();
  res.clear_dvar = params.clear_dvar;
  res.var_f4f5debce837d831 = params.var_f4f5debce837d831;
  return res;
}