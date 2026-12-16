/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ac0f54405ca6d0.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\br\gametypes\br_publicevent_jailbreak;

#namespace namespace_f5124afb715983ae;

function private autoexec __init__system__() {
  system::register(#"hash_8886b66735c5e923", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_JAILBREAK", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_JAILBREAK"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.validatefunc = &br_publicevent_jailbreak::validatefunc;
  eventinfo.waitfunc = &br_publicevent_jailbreak::waitfunc;
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_JAILBREAK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_JAILBREAK", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_JAILBREAK", 3, &function_d4acef179eb9f9b2);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_jailbreak_incoming_active"] = "pblc_wzan_jbwr";
  game["dialog"]["public_events_jailbreak_incoming_active_alt"] = "pblc_wzan_jbwr";
  game["dialog"]["public_events_jailbreak_now_active"] = "pblc_wzan_jbct";
  game["dialog"]["public_events_jailbreak_now_active_alt"] = "pblc_wzan_jbct";
  game["dialog"]["public_events_jailbreak_now_gulag"] = "pblc_wzan_jbgn";
  game["dialog"]["public_events_jailbreak_now_spectate"] = "pblc_wzan_jbsn";
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  thread function_f198246c39826f37(activity_instance);
}

function function_f198246c39826f37(activity_instance) {
  br_publicevent_jailbreak::pauseallgulagfights(1);
  br_publicevent_jailbreak::waitforgulagfightstocomplete();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  eventduration = getdvarfloat(@ "scr_br_pe_jailbreak_duration", activity_instance.var_332f929de1894b2b.respawndelay);
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(eventduration, 2);

  if(activity_instance.var_332f929de1894b2b.var_250c2d367b4b81e1) {
    br_publicevent_jailbreak::playjailbreakvo("now");
  }

  if(activity_instance.var_332f929de1894b2b.var_b72999e65b50ade) {
    br_publicevents::showsplashtoall("br_pe_jailbreak_active");
  }

  wait 1;
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(activity_instance);
  var_f5457b2113554e6c = activity_instance.var_332f929de1894b2b.var_f5457b2113554e6c;
  playerlist = br_publicevent_jailbreak::buildrespawnlist(var_f5457b2113554e6c);

  foreach(player in playerlist) {
    if(!isDefined(player)) {
      continue;
    }

    if(var_386bb960de9c1578.var_ff53b0d10938c04e && isarray(var_386bb960de9c1578.var_ff53b0d10938c04e) && arraycontains(var_386bb960de9c1578.var_ff53b0d10938c04e, player.team)) {
      continue;
    }

    player thread br_publicevent_jailbreak::respawnplayer();
  }

  params = {
    #playercount: playerlist.size, #var_f5457b2113554e6c: var_f5457b2113554e6c
  };
  level callback::callback(#"hash_9e7cd12afc5eaa6b", params);

  if(activity_instance.var_332f929de1894b2b.var_71e4d0dcffb5e219) {
    br_publicevents::showsplashtoall(activity_instance.var_332f929de1894b2b.var_71e4d0dcffb5e219, undefined, {
      #optionalnumber: playerlist.size
    });
  }

  level.var_5aaf221daf42f53c = undefined;
  level thread br_publicevent_jailbreak::forcestopwaitforgulagtoempty();
  br_publicevent_jailbreak::function_1f7d99f802aea4e4(playerlist);
  level notify(#"hash_edf2e0c2586d0e50");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  br_publicevent_jailbreak::pauseallgulagfights(0);
}