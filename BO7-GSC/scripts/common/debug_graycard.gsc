/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\debug_graycard.gsc
*********************************************/

#using scripts\common\utility;

#namespace debug_graycard;

function init_graycard(handleplayerconnect) {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  precachemodel("<dev string:x24>");
  precachemodel("<dev string:x34>");
  precachemodel("<dev string:x54>");
  precachemodel("<dev string:x76>");
  precachemodel("<dev string:x92>");
  precachemodel("<dev string:xac>");
  precachemodel("<dev string:xc0>");
  precachemodel("<dev string:xd6>");
  precachemodel("<dev string:xf0>");

  if(!isDefined(level.debug)) {
    level.debug = spawnStruct();
  }

  level.debug.graycard = 0;

  if(isDefined(handleplayerconnect)) {
    thread onplayerconnect();
    return;
  }

  thread spplayerconnect();
}

function spplayerconnect() {
  while(!isDefined(level.player)) {
    waitframe();
  }

  level.player utility::add_frame_event(&debug_gray_card);
}

function onplayerconnect() {
  if(isDefined(level.func_run_lean_threads) && [[level.func_run_lean_threads]]()) {
    return;
  }

  for(;;) {
    level waittill(#"connected", player);
    player utility::add_frame_event(&debug_gray_card_mp);
  }
}

function debug_gray_card_mp() {
  debug_gray_card(1);
}

function debug_gray_card(ismp) {
  if(!isDefined(ismp)) {
    ismp = 0;
  }

  if(getdvarint(@ "scr_debug_graycard") == 1) {
    if(level.debug.graycard != 1) {
      remove_graycard_objects();
      create_graycard_object();
      level.debug.graycard = 1;
    }

    debug_graycard_buttons(ismp);
  } else if(getdvarint(@ "scr_debug_graycard") == 0 && level.debug.graycard != 0) {
    remove_graycard_objects();
    level.debug.graycard = 0;
  }

  switch (getDvar(@ "debug_graycard_model")) {
    case #"hash_311010bc01bd3a0f":
      set_debug_models("<dev string:x34>");
      break;
    case #"hash_31100fbc01bd387c":
      set_debug_models("<dev string:x54>");
      break;
    case #"hash_311012bc01bd3d35":
      set_debug_models("<dev string:x76>");
      break;
    case #"hash_311011bc01bd3ba2":
      set_debug_models("<dev string:xac>");
      break;
    case #"hash_31100cbc01bd33c3":
      set_debug_models("<dev string:x92>");
      break;
    case #"hash_31100bbc01bd3230":
      set_debug_models("<dev string:xf0>");
      break;
    case #"hash_31100ebc01bd36e9":
      set_debug_models("<dev string:xd6>");
      break;
    case #"hash_31100dbc01bd3556":
      set_debug_models("<dev string:x24>");
      break;
    default:
      break;
  }
}

function set_debug_models(model) {
  if(isDefined(level.debug.graycard_objects)) {
    foreach(ent in level.debug.graycard_objects) {
      ent setModel(model);
    }
  }

  if(isDefined(self.var_f79ff3fb4906718e)) {
    self.var_f79ff3fb4906718e setModel(model);
  }
}

function remove_graycard_objects() {
  if(isDefined(level.debug.graycard_objects)) {
    foreach(ent in level.debug.graycard_objects) {
      ent delete();
    }

    level.debug.graycard_objects = undefined;
  }

  if(isDefined(self.var_f79ff3fb4906718e)) {
    self.var_f79ff3fb4906718e delete();
  }
}

function create_graycard_object() {
  self.var_f79ff3fb4906718e = spawn_graycard();
  object = self.var_f79ff3fb4906718e;
  object.offset = 100;
  object.lastoffset = object.offset;
  object.copy_released = 1;
  object.offsetangles = (0, 0, 0);
}

function spawn_graycard() {
  model = spawn("<dev string:x118>", self.origin);
  model setModel("<dev string:xac>");
  return model;
}

function debug_graycard_buttons(ismp) {
  if(!isDefined(self.var_f79ff3fb4906718e)) {
    return;
  }

  object = self.var_f79ff3fb4906718e;

  if(self buttonPressed("<dev string:x125>")) {
    object.offset += 5;
  }

  if(self buttonPressed("<dev string:x12e>")) {
    object.offset -= 5;
  }

  if(self buttonPressed("<dev string:x137>")) {
    object.offsetangles += (0, 6, 0);
  }

  if(self buttonPressed("<dev string:x140>")) {
    object.offsetangles += (0, -6, 0);
  }

  if(self buttonPressed("<dev string:x149>")) {
    object.offsetangles += (6, 0, 0);
  }

  if(self buttonPressed("<dev string:x157>")) {
    object.offsetangles += (-6, 0, 0);
  }

  if(self buttonPressed("<dev string:x165>")) {
    object.offsetangles = (0, 0, 0);
  }

  if(object.copy_released) {
    if(self buttonPressed("<dev string:x173>")) {
      create_copy(object);
      object.copy_released = 0;
    }
  } else if(!self buttonPressed("<dev string:x173>")) {
    object.copy_released = 1;
  }

  if(object.offset > 1000) {
    object.offset = 1000;
  }

  if(object.offset < 16) {
    object.offset = 16;
  }

  if(!ismp) {
    object unlink();
  }

  object.origin = self getEye() + anglesToForward(self getplayerangles()) * object.offset;
  object.angles = combineangles(self getplayerangles(), object.offsetangles);
  object.lastoffset = object.offset;

  if(!ismp) {
    object linkTo(self);
  }
}

function create_copy(object) {
  copyobject = spawn_graycard();
  copyobject.origin = object.origin;
  copyobject.angles = object.angles;

  if(!isDefined(level.debug.graycard_objects)) {
    level.debug.graycard_objects = [copyobject];
    return;
  }

  if(level.debug.graycard_objects.size > 50) {
    level.debug.graycard_objects[0] delete();
    level.debug.graycard_objects = function_5713d46873b29625(level.debug.graycard_objects);
  }

  level.debug.graycard_objects[level.debug.graycard_objects.size] = copyobject;
}

# /