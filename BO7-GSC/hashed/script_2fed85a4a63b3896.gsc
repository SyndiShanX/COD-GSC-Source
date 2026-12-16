/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2fed85a4a63b3896.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_596a3d95ffe56af7;

function autoexec main() {
  utility::registersharedfunc(#"hash_89d58a735db02360", #"hash_d2ecc9c85468418f", &function_24d07d29a457f399);
}

function private function_24d07d29a457f399(enemies, var_30193c348faeb4e1) {
  if(!self.var_53daf58b22e23e03) {
    self.var_53daf58b22e23e03 = 1;
    thread function_9d65a41a6b196449();
  }

  if(!isarray(self.var_a2cdb3d1626a9cbd)) {
    return enemies;
  }

  if(var_30193c348faeb4e1.size >= 10) {
    return enemies;
  }

  result = [];

  foreach(ent in enemies) {
    if(var_30193c348faeb4e1[ent.entnum ?? utility::get_entity_number(ent)]) {
      var_30193c348faeb4e1[ent.entnum] = ent;
    }
  }

  ai_array = self.var_a2cdb3d1626a9cbd;

  if(ai_array.size == 0) {
    return result;
  }

  var_4757387a8957dc28 = int(max(0, 10 - result.size));

  if(ai_array.size <= var_4757387a8957dc28) {
    var_a7027102bb0ab26c = ai_array;
  } else {
    var_a7027102bb0ab26c = utility::array_random_slice(ai_array, var_4757387a8957dc28);
  }

  foreach(ai in var_a7027102bb0ab26c) {
    if(!isDefined(result[ai.entnum ?? utility::get_entity_number(ai)])) {
      result[ai.entnum] = ai;
    }
  }

  return result;
}

function private function_9d65a41a6b196449() {
  level endon(#"game_end");
  self endon(#"death_or_disconnect");
  waitframe();

  if(self) {
    eye_pos = self getvieworigin();
    eye_angles = self getgunangles();
    ai_array = getaiarrayinradius(eye_pos + anglesToForward(eye_angles) * 2000 * 0.45, 2000);
  }

  waitframe();

  if(self) {
    ai_array = sortbydistance(ai_array, eye_pos);
    self.var_a2cdb3d1626a9cbd = ai_array;
    self.var_53daf58b22e23e03 = 0;
  }
}