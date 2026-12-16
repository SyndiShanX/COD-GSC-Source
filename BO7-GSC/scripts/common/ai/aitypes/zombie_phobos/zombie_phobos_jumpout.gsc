/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_jumpout.gsc
*****************************************************************************/

#using script_31af9060592e982c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_6c4d6141d1639ba9;

function function_6730a542a916ec66() {
  function_d161f08d54ddc447();
}

function function_5daa33716317b8e0() {
  self.var_54bd127ccf605110 = level.var_ba95f1c82a1e4864;
  self.var_ba85105d4fb5fd83 = level.var_bce8f43a90c314d7;
  self.var_3ba4d50a97760a5b = level.var_3ba4d50a97760a5b;
  self.var_3e7ce8b4199afa2f = [0.75, 0.5, 0.25, 0];
  self.var_695bf72a6ac5e395 = 0;
}

function function_ba29f7288173215f(taskid, params) {
  if(is_outside_arena()) {
    return anim.running;
  }

  if(getdvarint(@ "hash_24afcfc731250b7c", 1) <= 0) {
    return anim.failure;
  }

  if(!isDefined(self.var_54bd127ccf605110)) {
    return anim.failure;
  }

  var_bfd9a1b518cc6aa6 = self.health / self.maxhealth;
  var_893bb4d8e23cc7e5 = self.var_3e7ce8b4199afa2f[self.var_695bf72a6ac5e395];

  if(var_bfd9a1b518cc6aa6 < var_893bb4d8e23cc7e5) {
    self.var_695bf72a6ac5e395 = int(min(self.var_695bf72a6ac5e395 + 1, self.var_3e7ce8b4199afa2f.size - 1));
    namespace_c0f9e550c4119589::function_7606688f5fd124c6();
    thread function_17b35c565e8289cb();
    level callback::callback("phobos_jump_out");
    return anim.running;
  }

  return anim.failure;
}

function function_639b0c637ae7536d(var_54bd127ccf605110) {
  self.var_54bd127ccf605110 = var_54bd127ccf605110;
}

function function_ea16ca4b3ab9c076(var_ba85105d4fb5fd83) {
  self.var_ba85105d4fb5fd83 = var_ba85105d4fb5fd83;
}

function is_outside_arena() {
  return self getaiblackboarddynamic("is_outside_arena");
}

function function_aa28bc246d1fda07() {
  var_9ba1a01631fdde95 = getdvarfloat(@ "hash_35f059bbd867e7bd", 40);
  return var_9ba1a01631fdde95;
}

function private function_17b35c565e8289cb() {
  var_9ba1a01631fdde95 = function_aa28bc246d1fda07();
  utility::waittill_notify_or_timeout("outside_arena_end", var_9ba1a01631fdde95);

  if(is_outside_arena()) {
    level callback::callback("phobos_jump_in");
    namespace_c0f9e550c4119589::function_7606688f5fd124c6();
  }
}

function private function_d161f08d54ddc447() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x4a>", &function_4cdaae909d93d6ee);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f>", "<dev string:x6d>", &function_f9742e85b2f4cd55);
  devgui::function_77df7fe7dd273e10();
}

function private function_4cdaae909d93d6ee(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x89>");

  if(isDefined(phobos)) {
    phobos namespace_c0f9e550c4119589::function_7606688f5fd124c6();
  }
}

function private function_f9742e85b2f4cd55(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x97>", @ "hash_339af1b3500c22f6");
}

function private function_a235a6c91a22d59e() {
  return getdvarint(@ "hash_339af1b3500c22f6", 0) > 0;
}

# /