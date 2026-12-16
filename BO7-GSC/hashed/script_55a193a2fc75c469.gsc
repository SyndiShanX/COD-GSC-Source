/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55a193a2fc75c469.gsc
**********************************************/

#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c8eae3f914c2c58a;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_6ddb6d5dcb5a8089)) {
    return;
  }

  level.var_6ddb6d5dcb5a8089 = 1;
  level callback::add("on_agent_spawned", &function_29187d83fc8b1650);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  level callback::add("on_first_ai_init", &function_c1a9f2d8a6f0a5db);

  level thread function_f2a8748a6122ebcf();
}

function function_c1a9f2d8a6f0a5db(params) {
  if(self.type != "human") {
    return;
  }

  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_fa079b82404a08c);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_db704ea8f19d10ce);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_938174989e9c9cc0);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_6ea027ea7a0152ad);
  level callback::remove("on_first_ai_init", &function_c1a9f2d8a6f0a5db);
}

function function_29187d83fc8b1650(params) {
  agent = params.agent;

  if(agent.unittype != "soldier") {
    return;
  }

  agent.var_7f8ab9bb9f4957fc = &function_e4807244fa5b22cc;
}

function function_9238338f068b6568(params) {}

function function_fa079b82404a08c(params) {
  self._blackboard.isburning = 1;

  if(self.damageyaw > 0) {
    self.burningdirection = "right";
  } else {
    self.burningdirection = "left";
  }

  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_on");
}

function function_db704ea8f19d10ce(params) {
  level ai::remove_blackboard_isburning(self);
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_938174989e9c9cc0(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_6ea027ea7a0152ad(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_off");
}

function function_e4807244fa5b22cc(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(smeansofdeath == "MOD_MELEE") {
    return 10;
  }

  return idamage;
}

function private function_f2a8748a6122ebcf() {}

# /