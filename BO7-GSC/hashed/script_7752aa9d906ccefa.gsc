/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7752aa9d906ccefa.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;
#using scripts\mp\flags;

#namespace specialty_outline_enemy_equipment;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_outline_enemy_equipment", &function_4c5846c153330fb4, &function_a6f44e7809bd22e3);
  }
}

function function_4c5846c153330fb4() {
  self.var_401cb01f1e1120e2 = self.var_9842326056fd7207.var_401cb01f1e1120e2 ?? 0;
  thread function_4a342e89bcc98548();
}

function function_4a342e89bcc98548() {
  self notify(#"hash_e7988b106b418513");
  self endon(#"hash_e7988b106b418513");
  self endon(#"hash_e0df567eeb438d50");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");
  dist = self.var_401cb01f1e1120e2;

  if(self) {
    val::set("specialty_outline_enemy_equipment", "entity_mark_equipment", dist);
  }
}

function function_a6f44e7809bd22e3() {
  if(val::get("entity_mark_equipment")) {
    val::reset("specialty_outline_enemy_equipment", "entity_mark_equipment");
  }

  self notify(#"hash_e0df567eeb438d50");
}