/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c29fc410c4f266e.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_480ac8eb154c8bac;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_19cd7e0add3ebd99;

function private autoexec __init__system__() {
  system::register(#"hash_fc94b1d6ab07c974", [#"item_lootkey", #"common_item"], &function_9673b483b9de4c7c, &function_dfcf6e057bb79b97);
}

function function_9673b483b9de4c7c() {
  if(!common_item::items_isenabled()) {
    return;
  }

  zm_quest::register_quest_step(#"lootkey", #"setup", &function_48c41590746cd424, &function_ea657f5ce6e4839b);
}

function function_48c41590746cd424(b_skipped, var_9aa8051c29247bff) {}

function function_ea657f5ce6e4839b(b_skipped, var_9aa8051c29247bff) {}

function function_dfcf6e057bb79b97() {
  level waittill(#"begin_round_logic");
  zm_quest::start_quest(#"lootkey");
}

function function_660cd0028ff2f913() {
  level callback::add("on_zombie_ai_killed", &item_lootkey::on_ai_killed);
  level callback::add("lootkey_used", &function_f2db7a37c4eb1891);
  level callback::add("remove_lootkey", &function_f2db7a37c4eb1891);
  level callback::add(#"player_connect", &function_f2db7a37c4eb1891);
  level callback::add("lootkey_used", &function_b520150504770e29);
}

function private function_f2db7a37c4eb1891(sparams) {
  zm_save::function_1f44a48caae2acbf();
  utility::ent_flag_wait("finish_init_client_inventory_data");

  if(!isDefined(sparams.var_41f8529e24f6fb4b)) {
    sparams.var_41f8529e24f6fb4b = 0;
  }

  if(zm_save::function_fcccc3d2a616b1c7()) {
    var_98e2ad227b824a8a = zm_quest::function_73720cdf21c3cfd7(#"lootkey", #"hash_4496660b6b8bd733");
  }

  if(var_98e2ad227b824a8a) {
    sparams.var_41f8529e24f6fb4b = var_98e2ad227b824a8a;
    self.var_7cdcfc5fb5849f1a = var_98e2ad227b824a8a;
  }

  zm_quest::function_4eefe6de31f5ddab(#"lootkey", #"hash_4496660b6b8bd733", sparams.var_41f8529e24f6fb4b);
  zm_quest::function_b57dfe9625966b0b(#"personal_items", 0, #"key", sparams.var_41f8529e24f6fb4b, undefined, self);
}

function private function_b520150504770e29(sparams) {
  if(!isDefined(sparams.var_41f8529e24f6fb4b)) {
    sparams.var_41f8529e24f6fb4b = 0;
  }

  if(sparams.var_41f8529e24f6fb4b > 0) {
    zm_quest::function_55fa563df88a2834(#"personal_items", #"key", sparams.var_41f8529e24f6fb4b, sparams.owner);
  }
}

function function_bcf085da2d1048fb(var_fe62f2c4e739944a, var_be9b4a582b6196b8, var_49da54a4df2f3d2f, var_65457b0b3da72c64) {
  rewards = [];
  rewards[1] = item_lootkey::function_b17c68cf95160f9f(var_fe62f2c4e739944a);
  rewards[2] = item_lootkey::function_b17c68cf95160f9f(var_be9b4a582b6196b8);
  rewards[3] = item_lootkey::function_b17c68cf95160f9f(var_49da54a4df2f3d2f);
  rewards[4] = item_lootkey::function_b17c68cf95160f9f(var_65457b0b3da72c64);
  return rewards;
}