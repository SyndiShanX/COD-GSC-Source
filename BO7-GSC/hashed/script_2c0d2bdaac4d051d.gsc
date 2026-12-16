/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c0d2bdaac4d051d.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc;
#using script_3ee737e622a49ddb;
#using script_467dfbfe670c1b03;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;

#namespace namespace_a2abfdbbd7a98995;

function function_8f23de20cdf8d331(var_1ae8cc61f2ce675f) {
  self.var_7db32c3cd53761ed = spawnscriptable(%"sat_zm_sat_scriptable_mantis_boss_dome", self.origin, self.angles);
  self.var_7db32c3cd53761ed.original_position = self.origin;
  self.var_7db32c3cd53761ed.clip = getEnt("boss_black_dome_clip_" + self.script_noteworthy, #targetname);
  self.var_7db32c3cd53761ed.clip.original_position = self.var_7db32c3cd53761ed.clip.origin;
  self.var_806a6496796186d5 = spawnscriptable(%"sat_zm_sat_scriptable_mantis_boss_chulk", self.origin, self.angles);
  var_751e6dc3652cf617 = self.angles;

  if(self.script_noteworthy == "piano") {
    var_751e6dc3652cf617 = self.angles + (0, 90, 0);
  }

  self.mdl = utility::spawn_model("tag_origin", self.origin, var_751e6dc3652cf617);
  self.mdl.sbl = spawnscriptable(%"sat_zm_sat_scriptable_mantis_boss_key_item", (0, 0, 0), var_751e6dc3652cf617, self.mdl);

  if(self.mdl.sbl) {
    self.mdl.sbl setscriptablepartstate("model", self.script_noteworthy);
  }

  level utility::flag_set("musical_item_ready");

  switch (self.script_noteworthy) {
    case #"hash_38434bb3eae5dbbe":
      var_ceb0b536924d385d = "tag_music_sheet";
      var_165d3aeccc6b6154 = "sat_sfh_furniture_upright_piano_wood_01_fxanim";
      break;
    case #"hash_dfd682f46b386c18":
      var_ceb0b536924d385d = "tag_monkey_cymbals";
      var_165d3aeccc6b6154 = "sat_zm_toy_chest_fxanim";
      break;
    case #"hash_af2c03b69065d1e8":
      var_ceb0b536924d385d = "tag_music_box";
      var_165d3aeccc6b6154 = "sat_zm_fireplace_stone_dmg_01_fxanim";
      break;
  }

  var_af08e05063b740dc = utility::spawn_model(var_165d3aeccc6b6154, self.origin, var_751e6dc3652cf617 + var_751e6dc3652cf617);
  waitframe();
  var_4a50d84dea7943c9 = var_af08e05063b740dc gettagorigin(var_ceb0b536924d385d);
  var_568c05bc61fd8557 = var_af08e05063b740dc gettagangles(var_ceb0b536924d385d);
  var_af08e05063b740dc delete();
  var_df57d16c4a8785b8 = spawnStruct();
  var_df57d16c4a8785b8.origin = var_4a50d84dea7943c9;
  var_df57d16c4a8785b8.angles = var_568c05bc61fd8557;
  var_df57d16c4a8785b8.mdl = utility::spawn_model("tag_origin", var_4a50d84dea7943c9, var_568c05bc61fd8557);
  var_df57d16c4a8785b8.mdl.sbl = spawnscriptable(%"sat_zm_sat_scriptable_mantis_boss_key_item_attachment", (0, 0, 0), (0, 0, 0), var_df57d16c4a8785b8.mdl);
  var_df57d16c4a8785b8.mdl.sbl setscriptablepartstate("model", self.script_noteworthy);
  self.var_a5f3683b57323812 = var_df57d16c4a8785b8;
  level utility::flag_wait("boss_fight_phase_1_start");
  var_bc0a9622e27b8552 = [];

  foreach(index, pos in self.var_5374fb111c0954f1) {
    pos.parent = self;
    pos.sbl = spawnscriptable("sat_destructible_souleater_cyst_boss_fight", pos.origin, pos.angles);
    destructible::function_919f39b38db04950(pos.sbl);
    pos.sbl.parent = pos;
    pos.sbl.event_name = self.script_noteworthy + string(index);
    pos.sbl.var_e3ced565c2db8a3e = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_1"].var_82e753b3361faa56;
    pos.sbl.var_30c3cb60795e9abc = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_1"].var_6b2da2f8e23f91cc;
    pos.sbl.var_f1254bfe6aa67aa4 = 1;
    pos.sbl.var_1ae8cc61f2ce675f = var_1ae8cc61f2ce675f;
    pos.sbl destructible::function_cd514c3fde86c821("destructible_destruction", namespace_d523d87f2dbbb310::function_ac2ba61b9f601475(#"spawn_loot"));
    pos.sbl destructible::function_12e4a9779677a8b8("destructible_destruction", {
      #execute: &function_f20d47192d6eabe6
    });
    thread function_41965d10ab24a3b9(pos);
    var_bc0a9622e27b8552[var_bc0a9622e27b8552.size] = self.script_noteworthy + string(index);
  }

  self.wait_flags = var_bc0a9622e27b8552;
  level utility::flag_wait_all_array(var_bc0a9622e27b8552);
  self.var_e61c44d82036fd3e = 1;
  namespace_cace12b3d18a26e6::function_e011a38fb72082ab(self);
  namespace_cace12b3d18a26e6::function_3176083662ac618d(0);
}

function private function_f20d47192d6eabe6(params) {
  self setscriptablepartstate("body", "destruction");
  self.parent.var_ed4f319e1e80f4d6 delete();
  self.parent.var_485e186edfa9f496 delete();
  zm_quest::function_5b5c737326035ea(self.parent.sbl.var_1ae8cc61f2ce675f);
  level utility::flag_set(self.event_name);
  level notify(#"hash_810948727828101d", self.event_name);
}

function private function_41965d10ab24a3b9(pos) {
  pos.var_485e186edfa9f496 = utility::spawn_model("tag_origin", pos.origin, pos.angles);
  pos.var_ed4f319e1e80f4d6 = playfxontagsbetweenclients(level._effect["cyst_tether_beam"], pos.var_485e186edfa9f496, "tag_origin", pos.parent.mdl, "tag_origin");
}