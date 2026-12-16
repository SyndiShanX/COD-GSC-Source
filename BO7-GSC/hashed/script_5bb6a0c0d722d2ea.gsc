/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5bb6a0c0d722d2ea.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\scene;
#using scripts\common\utility;

#namespace namespace_99ecbcb273b7a3c9;

function function_887430a227947d29(scriptable, var_49a2466255d146a2, var_28d5052d4ec66a5c, var_5d734d0da2864457) {
  var_fc48cc6608c8d82c = scriptable utility::get_linked_structs();
  attractor = zombie_attractor_manager::add_attractor(scriptable, undefined, undefined, 1, undefined, undefined, 0, var_49a2466255d146a2);
  zombie_attractor_manager::function_a46b4b348405aec3(attractor, var_fc48cc6608c8d82c);

  foreach(slot in var_fc48cc6608c8d82c) {
    level thread function_de8be5aba2bf9781(slot);
  }

  attractor.var_f5851b55e83fd222 = 0;

  while(attractor.var_f5851b55e83fd222 < var_28d5052d4ec66a5c) {
    wait 1;

    if(!function_df2f91d99e311918(attractor)) {
      attractor.var_f5851b55e83fd222 = 0;
      continue;
    }

    attractor.var_f5851b55e83fd222++;
  }

  if(isDefined(var_5d734d0da2864457)) {
    [[var_5d734d0da2864457]](scriptable, attractor);
    return;
  }

  zombie_attractor_manager::remove_attractor(scriptable);
  scriptable setscriptablepartstate("base", "dead");

  foreach(slot in attractor.var_fc48cc6608c8d82c) {
    if(isDefined(slot.target)) {
      scene_struct = utility::getStruct(slot.target, "targetname");
      scene_struct thread scene::play(slot.var_80be1da0fa595ce1, "shot_1");
    }
  }
}

function private function_df2f91d99e311918(attractor) {
  var_449c625ef4f2d371 = 0;

  foreach(slot in attractor.var_fc48cc6608c8d82c) {
    var_449c625ef4f2d371 += slot.var_9bbd36b991be9153;
  }

  return var_449c625ef4f2d371 >= attractor.var_fc48cc6608c8d82c.size;
}

function private function_de8be5aba2bf9781(slot) {
  slot.var_9bbd36b991be9153 = 0;

  while(isDefined(slot)) {
    slot.var_9bbd36b991be9153 = isDefined(slot.var_80be1da0fa595ce1) && distancesquared(slot.var_80be1da0fa595ce1.origin, slot.origin) < squared(50);
    waitframe();
  }
}