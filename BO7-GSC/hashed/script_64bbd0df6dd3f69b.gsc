/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_64bbd0df6dd3f69b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_skulker;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function private registerspecialty(params) {
  bundle = level.perkbundles["specialty_skulker"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_skulker", &function_7c3a6a58bedbf65d, &function_205e27ed3185f79e);
  }
}

function private function_7c3a6a58bedbf65d() {
  var_dbc6600f7da9b421 = self.var_9842326056fd7207.var_da6d3c03cd93fff1;

  if(var_dbc6600f7da9b421) {
    self.var_da6d3c03cd93fff1 = var_dbc6600f7da9b421;

    self setswimspeedscale(var_dbc6600f7da9b421);
  }
}

function private function_205e27ed3185f79e() {
  var_7b0a6d7f9910489b = self getswimspeedscale();
  assert(self.var_da6d3c03cd93fff1 == var_7b0a6d7f9910489b);
  self.var_da6d3c03cd93fff1 = undefined;

  self setswimspeedscale(1);
}