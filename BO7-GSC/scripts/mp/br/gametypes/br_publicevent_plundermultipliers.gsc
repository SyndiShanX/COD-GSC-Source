/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_plundermultipliers.gsc
*************************************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;

#namespace br_publicevent_plundermultipliers;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"bloodmoney", &function_e073e5f8cd9e9e44);
  br_publicevents::function_54d95495df246a2b(%"contractor", &initcontractor);
  br_publicevents::function_54d95495df246a2b(%"moneysiphon", &function_ded185ec733ef5f5);
}

function function_e073e5f8cd9e9e44(bloodmoney) {
  if(!isDefined(level.plundermultipliers)) {
    level.plundermultipliers = spawnStruct();
  }

  bloodmoney.activatefunc = &bloodmoney_activatefunc;
  bloodmoney.waitfunc = &bloodmoney_waitfunc;
  bloodmoney.postinitfunc = &bloodmoney_postinitfunc;
  bloodmoney.timertype = 10;
  bloodmoney.var_cbb382bf8ba8d81 = getdvarint(@ "hash_290bf19648dc8eb2", 2);
  bloodmoney.var_c2a36c673b8054d5 = getdvarfloat(@ "hash_8685285f3db98a1c", 2);
  bloodmoney.duration = getdvarint(@ "hash_4e87bb76afe4eb45", 120);
  bloodmoney.type = % "bloodmoney";
}

function initcontractor(contractor) {
  if(!isDefined(level.plundermultipliers)) {
    level.plundermultipliers = spawnStruct();
  }

  contractor.activatefunc = &contractor_activatefunc;
  contractor.waitfunc = &contractor_waitfunc;
  contractor.postinitfunc = &contractor_postinitfunc;
  contractor.timertype = 11;
  contractor.var_2371647dff4b6751 = getdvarint(@ "hash_f4f0d78ce0da6030", 2);
  contractor.duration = getdvarint(@ "hash_5b1205ec7121272c", 120);
  contractor.type = % "contractor";
  contractor.onend = &contractorend;
  contractor.onstart = &contractorstart;
}

function contractorstart() {
  if(isDefined(level.contractmanager)) {
    if(isDefined(level.contractmanager.currenttasks)) {
      foreach(task in level.contractmanager.currenttasks) {
        if(!task.contractoractive) {
          task.contractoractive = 1;
        }
      }
    }
  }

  if(isDefined(level.contractmanager.var_47ca1f8bfd0c7ece)) {
    foreach(var_19f3b227681d19b6 in level.contractmanager.var_47ca1f8bfd0c7ece) {
      thread[[var_19f3b227681d19b6]]();
    }
  }

  setomnvar("contractor_active", 1);
}

function contractorend() {
  if(isDefined(level.contractmanager.var_f47c95550183eda9)) {
    foreach(var_b0a6cd45f0a68e7b in level.contractmanager.var_f47c95550183eda9) {
      thread[[var_b0a6cd45f0a68e7b]]();
    }
  }

  setomnvar("contractor_active", 0);
}

function function_ded185ec733ef5f5(moneysiphon) {
  if(!isDefined(level.plundermultipliers)) {
    level.plundermultipliers = spawnStruct();
  }

  moneysiphon.activatefunc = &moneysiphon_activatefunc;
  moneysiphon.waitfunc = &moneysiphon_waitfunc;
  moneysiphon.postinitfunc = &moneysiphon_postinitfunc;
}

function function_f1fd8a577fd104dd(eventstruct, eventname) {
  level endon(#"game_ended");
  br_publicevents::showsplashtoall("br_plunder_pe_" + eventname + "_active", "splash_list_br_plunder_iw9_mp");
  br_public::brleaderdialog("public_events_" + eventname + "_start");
  setomnvar("ui_minimap_pulse", 1);
  setomnvar("ui_publicevent_timer_type", eventstruct.timertype);
  eventduration = eventstruct.duration;
  eventendtime = gettime() + eventduration * 1000;
  setomnvar("ui_publicevent_timer", eventendtime);

  if(isDefined(eventstruct.onstart)) {
    [[eventstruct.onstart]]();
  } else {
    eventstruct.active = 1;
  }

  thread function_29a972fba9b582c7(eventname);
  wait eventduration;

  if(isDefined(eventstruct.onend)) {
    [[eventstruct.onend]]();
  } else {
    eventstruct.active = 0;
  }

  br_publicevents::function_a1af4e372c2ecc3(eventstruct.type);
  level notify("public_event_" + eventname + "_end");
  br_public::brleaderdialog("public_events_" + eventname + "_end");
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
}

function function_29a972fba9b582c7(eventname) {
  wait 2;
  br_public::brleaderdialog("public_events_" + eventname + "_active");
}

function bloodmoney_postinitfunc() {
  game["dialog"]["public_events_blood_money_start"] = "bldm_wzan_name";
  game["dialog"]["public_events_blood_money_active"] = "bldm_wzan_boos";
}

function bloodmoney_waitfunc() {}

function bloodmoney_activatefunc() {
  level endon(#"game_ended");
  function_f1fd8a577fd104dd(level.br_pe_data[%"bloodmoney"], "blood_money");
}

function contractor_postinitfunc() {
  game["dialog"]["public_events_contractor_start"] = "ctrc_wzan_name";
  game["dialog"]["public_events_contractor_active"] = "ctrc_wzan_boos";
}

function contractor_waitfunc() {}

function contractor_activatefunc() {
  level endon(#"game_ended");
  function_f1fd8a577fd104dd(level.br_pe_data[%"contractor"], "contractor");
}

function heat_postinitfunc() {}

function heat_waitfunc() {}

function heat_activatefunc() {}

function moneysiphon_postinitfunc() {
  game["dialog"]["public_events_money_siphon_active"] = "csht_wzan_boos";
  moneysiphon = spawnStruct();
  moneysiphon.type = % "moneysiphon";
  moneysiphon.timertype = 13;
  moneysiphon.active = 0;
  moneysiphon.var_83940e898da93a07 = getdvarint(@ "hash_55d165f2f9e49694", 2);
  moneysiphon.var_b4031a17d01c2a38 = getdvarint(@ "hash_1cc3febe5f5f8883", 100);
  moneysiphon.depositinterval = getdvarfloat(@ "hash_23750ae04694dc22", 3);
  moneysiphon.duration = getdvarint(@ "hash_1a720e1709ceabf0", 120);
  moneysiphon.var_2c0dad2aacac792f = getdvarint(@ "hash_74f7c2602fc10dd8", 120);
  moneysiphon.var_9bec47131080388d = getdvarint(@ "hash_2ac717f48aef9bd0", 1);
  level.plundermultipliers.moneysiphon = moneysiphon;
}

function moneysiphon_waitfunc() {}

function moneysiphon_activatefunc() {
  level endon(#"game_ended");
  function_f1fd8a577fd104dd(level.plundermultipliers.moneysiphon, "money_siphon");
}

function function_474eafdbb3b48e3a() {}

function function_2bd7a6ea9744289f() {}

function function_5a7ee6b7060ee97f() {
  level endon(#"game_ended");
  function_f1fd8a577fd104dd(level.br_pe_data[%"cannonfodder"], "cannon_fodder");
}