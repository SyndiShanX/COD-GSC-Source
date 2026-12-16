/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\smartobjects\hunt_point.gsc
***********************************************/

#using scripts\anim\battlechatter;
#using scripts\asm\asm;
#using scripts\asm\gesture;
#using scripts\common\utility;
#using scripts\smartobjects\utility;
#using scripts\stealth\group;

#namespace hunt_point;

function main() {
  utility::add_smartobject_type("hunt_point", &getinfo, &canuse);
}

function canuse(object) {
  return true;
}

function getinfo() {
  info = utility::createsmartobjectinfo();
  info.fnonuse = &onuse;
  info.var_8305aedf56bda069 = 1;
  info.radiussqrd = 3600;
  info.nextusetime = 0;
  info utility::addsmartobjectanim("loop");
  return info;
}

function onuse(object) {
  var_bf74509b62df74c2 = self._blackboard.var_478ad046301809a4;
  pod = undefined;
  assert(isDefined(pod));
  job = pod group::function_3d7d78fa51b4c2e3(self);
  otherguy = job.guys[0];

  if(self == otherguy) {
    otherguy = job.guys[1];
  }

  var_f1a81a1f1d44c63f = otherguy.var_30e8635fc82c36d7;

  if(self == job.leader) {
    exit_wait = randomintrange(1200, 2800);
    self.var_1d328097c8f5909c = self.origin;
    self.var_fb8a7aa17ec3708 = 1;
    self.var_51c18c65e845d655 = exit_wait;
    gesture::ai_request_gesture("military_point", var_bf74509b62df74c2, 1000, "first_hunt_gesture");
    self waittill(#"first_hunt_gesture");

    if(!isDefined(var_f1a81a1f1d44c63f)) {
      gesture::ai_request_gesture("talk", undefined, 1000, "hunt_gesture");
    } else {
      otherguy utility::delaycall(0.5, &glanceatpos, var_f1a81a1f1d44c63f, 300);
      gesture::ai_request_gesture("military_point", var_f1a81a1f1d44c63f, 1000, "hunt_gesture");
    }
  } else {
    gesture::ai_request_gesture("yes", undefined, 1000, "hunt_gesture");
  }

  thread waitforgesture("hunt_gesture");
  battlechatter::set_cooldown("coordinate", 20);
}

function waitforgesture(flag) {
  self endon(#"death");
  self endon(#"hash_7330c2d5321bf83b");
  self setlookatentity();
  childthread waitforgesture_timeout(10);

  while(true) {
    self waittill(flag, status);

    if(status == "gesture_finish" || status == "gesture_cancel") {
      break;
    }
  }

  asm::asm_fireevent(self.asmname, "smartobject_finished");
}

function waitforgesture_timeout(t) {
  wait t;
  asm::asm_fireevent(self.asmname, "smartobject_finished");
}