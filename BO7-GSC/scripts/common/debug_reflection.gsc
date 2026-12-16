/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\debug_reflection.gsc
***********************************************/

#using scripts\common\utility;

#namespace debug_reflection;

function init_reflection_probe(handleplayerconnect) {
  precachemodel("<dev string:x24>");
}

function spplayerconnect() {
  while(!isDefined(level.player)) {
    waitframe();
  }

  level.player utility::add_frame_event(&debug_reflection_probes);
}

function onplayerconnect() {
  if(isDefined(level.func_run_lean_threads) && [[level.func_run_lean_threads]]()) {
    return;
  }

  for(;;) {
    level waittill(#"connected", player);
    player utility::add_frame_event(&debug_reflection_probes);
  }
}

function debug_reflection_probes() {
  if(getdvarint(@ "scr_debug_reflection") == 2 && level.debug.reflection != 2 || getdvarint(@ "scr_debug_reflection") == 3 && level.debug.reflection != 3) {
    function_a5c055be78525c30();

    if(getdvarint(@ "scr_debug_reflection") == 2) {
      level.debug.reflection = 2;
    } else {
      create_reflection_object();
      level.debug.reflection = 3;
    }
  } else if(getdvarint(@ "scr_debug_reflection") == 1 && level.debug.reflection != 1) {
    function_a5c055be78525c30();
    create_reflection_object();
    level.debug.reflection = 1;
  } else if(getdvarint(@ "scr_debug_reflection") == 0 && level.debug.reflection != 0) {
    function_a5c055be78525c30();
    level.debug.reflection = 0;
  }

  debug_reflection_buttons();
}

function create_reflection_object() {
  self.var_7d299ec2d7e38df8 = spawn("<dev string:x37>", self getEye() + anglesToForward(self.angles) * 100);
  self.var_7d299ec2d7e38df8 setModel("<dev string:x24>");
  self.var_7d299ec2d7e38df8.origin = self getEye() + anglesToForward(self getplayerangles()) * 100;
  object = self.var_7d299ec2d7e38df8;
  object.offset = 100;
  object.lastoffset = object.offset;
}

function function_a5c055be78525c30() {
  if(level.debug.reflection == 1 || level.debug.reflection == 3) {
    self.var_7d299ec2d7e38df8 delete();
  }
}

function debug_reflection_buttons() {
  if(!isDefined(self.var_7d299ec2d7e38df8)) {
    return;
  }

  object = self.var_7d299ec2d7e38df8;

  if(self buttonPressed("<dev string:x44>")) {
    object.offset += 50;
  }

  if(self buttonPressed("<dev string:x4d>")) {
    object.offset -= 50;
  }

  object.offset = clamp(object.offset, 64, 1000);
  object.origin = self getEye() + anglesToForward(self getplayerangles()) * object.offset;
  object.lastoffset = object.offset;
}

# /