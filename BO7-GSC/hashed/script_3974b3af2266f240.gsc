/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3974b3af2266f240.gsc
**********************************************/

#using script_47921c3b43f0ab85;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\flags;

#namespace dmz_ai;

function init() {
  if(getdvarfloat(@ "hash_3545ca86ff96cb37", 0.34) != 0) {
    utility::registersharedfunc(#"ai", #"droplootonagentdeath", &namespace_c42c14c8b3506c17::droplootonagentdeath);
  }

  namespace_c42c14c8b3506c17::function_69b4db6b064345dc();

  while(!flags::gameflagexists("prematch_done")) {
    waitframe();
  }

  flags::gameflagwait("prematch_done");
  setsaveddvar(@ "ai_shoulddohesherecallout", 1);
  function_303d9de75f8fd9da(1);
  level thread function_f41cc2658fd4e591();
  level thread function_8cf85e9dc78419ad();
  level._effect["vfx_gameplay_tier2_helmet_pop"] = loadfxasset("vfx_iw9_gameplay_mp_tier2_helmet_pop");
  level._effect["vfx_gameplay_tier3_helmet_pop"] = loadfxasset("vfx_iw9_gameplay_mp_tier3_helmet_pop");
  utility::registersharedfunc(#"ai", #"overrideagent", &overrideagent);
}

function function_f41cc2658fd4e591() {
  waittime = getdvarint(@ "hash_ba0cc4a1f73de4c", 10);

  if(waittime > 0) {
    wait waittime;
  }

  ai_mp_controller::function_7415f2b98f305b24(0);
  ai_mp_controller::function_37d99639a8500c2f(1);
}

function function_8cf85e9dc78419ad() {
  waittime = getdvarint(@ "hash_e1b4b41af9d69b3b", 15);

  if(waittime > 0) {
    wait waittime;
  }

  ai_mp_controller::function_e61fc070bb8a111e();
}

function private overrideagent() {
  if(!isDefined(self.tier)) {
    return;
  }
}

function function_fb0f68f6b97f7f6c() {
  assert(isagent(self));
  return utility::callsharedfunc(#"wolf", #"hash_1fe19389a59976d9") || self.unittype == "dog";
}

function isfriendly() {
  assert(isagent(self));
  return isDefined(self.classname) && isalive(self) && issubstr(self.classname, "ally");
}