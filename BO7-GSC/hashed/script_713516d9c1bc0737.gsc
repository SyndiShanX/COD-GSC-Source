/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_713516d9c1bc0737.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;
#using scripts\common\vehicle_compass;
#using scripts\mp\flags;

#namespace specialty_outlinekillstreaks;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_outlinekillstreaks", &setoutlinekillstreaks, &unsetoutlinekillstreaks, []);
  }
}

function setoutlinekillstreaks() {
  self.var_5f38757dd132c921 = self.var_9842326056fd7207.var_5f38757dd132c921 ?? 1000000;
  thread outlinekillstreaks_enablemarksafterprematch();
}

function outlinekillstreaks_enablemarksafterprematch() {
  self endon(#"unsetoutlinekillstreak");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");
  dist = self.var_5f38757dd132c921;

  if(isDefined(self)) {
    foreach(value in ["entity_mark_killstreak", "entity_mark_air_killstreak"]) {
      val::set("specialty_outlinekillstreaks", value, dist);
    }

    self.perkoutlinekillstreaksset = 1;
    vehicle_compass::function_3e3244741bc2a2ec(self);
  }
}

function unsetoutlinekillstreaks() {
  if(self.perkoutlinekillstreaksset) {
    foreach(value in ["entity_mark_killstreak", "entity_mark_air_killstreak"]) {
      val::reset("specialty_outlinekillstreaks", value);
    }

    self.perkoutlinekillstreaksset = undefined;
  }

  vehicle_compass::function_3e3244741bc2a2ec(self);
  self notify(#"unsetoutlinekillstreak");
}