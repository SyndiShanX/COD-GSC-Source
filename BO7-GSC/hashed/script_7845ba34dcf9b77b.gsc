/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7845ba34dcf9b77b.gsc
**********************************************/

#using script_d74ae0b4aa21186;
#using scripts\mp\gameobjects;

#namespace interactable_fobs;

function createevent() {
  event = mind::function_1d123cae6381160b();
  event.result = [];
  eventstream = self.mind.eventstream;
  eventstream.var_dada0225e9db408 = event;
  eventstream.events[eventstream.events.size] = event;
}

function getevent() {
  event = self.mind.eventstream.var_dada0225e9db408;

  if(!event.evaluated) {
    if(event.result.size > 0) {
      event.result = [];
    }

    if(!isDefined(level.allfobs)) {
      return event.result;
    }

    foreach(fob in level.allfobs) {
      fobobject = fob.trigger.gameobject;

      if(!fobobject gameobjects::caninteractwith(self.team)) {
        continue;
      }

      event.result[event.result.size] = fob;
    }

    event.evaluated = 1;
  }

  return event.result;
}