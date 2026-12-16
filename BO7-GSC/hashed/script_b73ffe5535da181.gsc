/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b73ffe5535da181.gsc
*********************************************/

#using script_54a05cbb2455bc6f;
#using script_778531fe28c80026;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_784ffa04ce762ac;

function private autoexec __init__system__() {
  system::register(#"hash_e6cebeae193d6843", #"hash_ccbd2c2000dc3015", undefined, &init);
}

function init() {
  namespace_8ab6993a2b4bab2::function_4b268a9ddf9d18b4(2, #"fortune", &activate, &deactivate, "ztron_fate_rock_fortune", "sat_zm_ztron_props_diamond_red", "dx_zm_ztr4_anno_anz4_d4fatefrt");
  utility::registersharedfunc(#"fortune", #"hash_444bf0b29ca3427f", &function_aec9fbc9b7b9399c);
}

function activate(var_1708c64d31d3fe94) {
  if(self.ztron.score.var_8f179ea29aa3cb71 < 2) {
    self.ztron.score.var_8f179ea29aa3cb71 = 2;
    self.ztron.score.var_98a20ed1eae124f6 = namespace_bb872699c4855b6e::function_9fa8b6a9b8f84ba2(1);
    self.ztron.score.var_6bd9111995d9edaf = namespace_bb872699c4855b6e::function_9fa8b6a9b8f84ba2(2);
    self.ztron.score.var_e294e535d5856517 = self.ztron.score.var_6bd9111995d9edaf * 0.1;
    self.ztron.score.gems = self.ztron.score.var_98a20ed1eae124f6;
    self.ztron.score.var_64cdfcc4084f4731 = self.ztron.score.gems;
    self.ztron.score.var_3096d362994f4f2c = 0;
    namespace_bb872699c4855b6e::function_4ea454cb6435a318();
    namespace_bb872699c4855b6e::function_33efcadca04bd395();
  }
}

function deactivate() {}

function private function_aec9fbc9b7b9399c(var_19730c7b1b05a5fc) {
  ent = spawn("script_model", self.origin + (0, 0, 1500));

  if(isDefined(ent)) {
    ent.angles = (0, 0, 0);
    ent setscale(2);
    model = "sat_zm_ztron_props_diamond_" + self.ztron.color;
    ent setModel(model);
  }

  return ent;
}