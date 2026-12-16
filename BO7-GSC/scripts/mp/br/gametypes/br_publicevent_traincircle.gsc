/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_traincircle.gsc
******************************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\common\callbacks;

#namespace br_publicevent_traincircle;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"traincircle", &init);
}

function init(eventinfo) {
  eventinfo.validatefunc = &validatefunc;
  eventinfo.postinitfunc = &postinitfunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.canactivatefunc = &canactivatefunc;
  eventinfo.activatefunc = &activatefunc;
}

function validatefunc() {
  if(!br_public::function_9dc52a7da56f6544()) {
    return false;
  }

  if(br_gametypes::isfeaturedisabled(#"circle")) {
    return false;
  }

  if(br_gametypes::isfeaturedisabled(#"hash_b55378768081642d")) {
    return false;
  }

  return true;
}

function postinitfunc() {
  level.var_b288ff5793cb0501 = spawnStruct();
  level.var_b288ff5793cb0501.canactivate = 1;
  level thread function_7ce35c134aeb8e12();
  game["dialog"]["br_pe_traincircle_intro"] = "urzk_wzan_rted";
  game["dialog"]["br_pe_traincircle_pre_attach"] = "urzk_wzan_rted";
}

function private function_7ce35c134aeb8e12() {
  level waittill(#"calc_circle_centers");
  level.var_b288ff5793cb0501.canactivate = 0;
}

function canactivatefunc() {
  return level.var_b288ff5793cb0501.canactivate && !br_public::function_73ed6e27eb5e7544();
}

function waitfunc() {}

function activatefunc() {
  level.var_5ce976cd7a61808e = 1;
  br_circle::applycirclesettings();
  level.var_64a2b866ed206e9e = 1;
  level.var_e7b31441dd59d0a5 = getdvarint(@ "hash_d9e4dfff23390df", 1);
  level.var_4391838d26dd3baf = getdvarint(@ "hash_27cbd3590b1532d1", 0);
  level thread function_86c3c441bcd60a34();
  level callback::add(#"hash_f618f647217d4f3a", &function_b85902f6868a5b2d);
}

function function_86c3c441bcd60a34() {
  level endon(#"game_ended");
  shouldshow = getdvarint(@ "hash_61a1077305131d3f", 0);

  if(!shouldshow) {
    return;
  }

  level waittill(#"hash_c5b02a04adb4ecce");
  br_publicevents::showsplashtoall("br_pe_traincircle_attach", "splash_list_br_pe_traincircle_attach");
  br_public::brleaderdialog("br_pe_traincircle_intro", 1, undefined, undefined, 0, undefined, "dx_br_urzi_");
}

function function_b85902f6868a5b2d(params) {
  shouldshow = getdvarint(@ "hash_2c733205ce5369e4", 1);

  if(!shouldshow) {
    return;
  }

  leadtime = getdvarint(@ "hash_b7c431df670a8fa3", 0);
  var_a5417c22c68254cb = level.br_level.br_circledelaytimes[level.br_circle.circleindex] + level.br_level.br_circleclosetimes[level.br_circle.circleindex];
  var_cc803c62858d4109 = max(var_a5417c22c68254cb - leadtime, 0);
  level thread function_d557bc8c2491e23a(var_cc803c62858d4109);
}

function private function_d557bc8c2491e23a(delaytime) {
  level endon(#"game_ended");
  wait delaytime;
  br_publicevents::showsplashtoall("br_pe_traincircle_attach", "splash_list_br_pe_traincircle_attach");
  br_public::brleaderdialog("br_pe_traincircle_pre_attach", 1, undefined, undefined, 0, undefined, "dx_br_urzi_");
}