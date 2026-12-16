/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_abom\zombie_abom_metabones.gsc
***************************************************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_abom_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_abom";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
  level.var_2aeaf66762db8e14 = [];
  level.var_2aeaf66762db8e14["head_le"] = 0;
  level.var_2aeaf66762db8e14["head_mid"] = 1;
  level.var_2aeaf66762db8e14["head_ri"] = 2;
  level.var_93e6be4b24339ce4 = [];
  level.var_93e6be4b24339ce4[0] = "head_le";
  level.var_93e6be4b24339ce4[1] = "head_mid";
  level.var_93e6be4b24339ce4[2] = "head_ri";
  utility::registersharedfunc(#"zombie_abom_metabones", #"hash_7dd1871877d05ca4", &function_a8e3c474f908cbab);
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "destroyed");
    metabone::set_metabone_state(metabone_name, "destroyed");
    asm::function_7256f5ba459c840b("head_destroyed_in");
    self notify("head_destroyed_" + level.var_2aeaf66762db8e14[metabone_name]);
    var_c652e1dbebef1dfa = function_b8c9b0522d56f2a8(self);
    params = spawnStruct();
    params.metabone_name = metabone_name;
    params.var_c652e1dbebef1dfa = var_c652e1dbebef1dfa;
    callback::callback("head_destroyed", params);
    function_d1031e3042e173a5(var_c652e1dbebef1dfa);
    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}

function function_d1031e3042e173a5(var_c652e1dbebef1dfa = function_b8c9b0522d56f2a8(self)) {
  if(var_c652e1dbebef1dfa.size == 2) {
    foreach(var_cc62445e986357e6 in var_c652e1dbebef1dfa) {
      metabone::function_dbe4a2c3b0797294(var_cc62445e986357e6, self.maxhealth * 0.15, "open");
    }

    return;
  }

  if(var_c652e1dbebef1dfa.size == 1) {
    foreach(var_cc62445e986357e6 in var_c652e1dbebef1dfa) {
      metabone::function_13685edc76d22c67(var_cc62445e986357e6, self.health, "open");
    }

    return;
  }

  self.killondamage = 1;
}

function function_b8c9b0522d56f2a8(entity) {
  var_ef2f9f9d21019043 = [];

  for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b <= 2; var_e8b483d049d7276b++) {
    if(function_a8e3c474f908cbab(entity, var_e8b483d049d7276b)) {
      metabone = level.var_93e6be4b24339ce4[var_e8b483d049d7276b];
      var_ef2f9f9d21019043[var_ef2f9f9d21019043.size] = metabone;
    }
  }

  return var_ef2f9f9d21019043;
}

function function_621da7a4dc0c0695(entity) {
  var_ef2f9f9d21019043 = [];

  for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b <= 2; var_e8b483d049d7276b++) {
    if(function_a8e3c474f908cbab(entity, var_e8b483d049d7276b)) {
      var_ef2f9f9d21019043[var_ef2f9f9d21019043.size] = var_e8b483d049d7276b;
    }
  }

  return var_ef2f9f9d21019043;
}

function function_a8e3c474f908cbab(entity, var_e8b483d049d7276b) {
  assert(var_e8b483d049d7276b >= 0 && var_e8b483d049d7276b <= 2, "<dev string:x4f>");
  metabone = level.var_93e6be4b24339ce4[var_e8b483d049d7276b];
  return entity metabone::function_81906360882441d4(metabone) != "destroyed";
}

function function_41626de6f9e2def8(entity, var_e8b483d049d7276b, is_open) {
  assert(var_e8b483d049d7276b >= 0 && var_e8b483d049d7276b <= 2, "<dev string:x4f>");
  metabone_state = is_open ? "open" : "closed";

  if(!function_a8e3c474f908cbab(entity, var_e8b483d049d7276b)) {
    metabone_state = "destroyed";
  }

  entity metabone::function_169ab69956ed127(level.var_93e6be4b24339ce4[var_e8b483d049d7276b], istrue(is_open));
  entity metabone::set_metabone_state(level.var_93e6be4b24339ce4[var_e8b483d049d7276b], metabone_state);
}

function function_316f556358b6282b(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    return level.var_2aeaf66762db8e14[metabone_name];
  }
}