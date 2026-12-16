/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e8dd79be5388745.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_794f12bad37aa7e7;
#using scripts\common\utility;

#namespace namespace_32b3b3c5139a43ee;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"deerhunt", &init);
}

function init(event_info) {
  if(!getdvarint(@ "hash_c533a4ead2de511f", 0) || !getdvarint(@ "hash_85b3a0aeeded84f3", 0)) {
    return;
  }

  event_info.waitfunc = &event_wait;
  event_info.activatefunc = &event_activate;
  event_info.postinitfunc = &function_7c9778b535f2fb94;
  event_info.deactivatefunc = &event_deactivate;
}

function function_7c9778b535f2fb94() {
  foreach(vo in arraycombine(["puea", "pue2"], ["pex1", "pex2"])) {
    game["dialog"]["deerhunt_" + vo] = vo + "_zosa_coma";
  }
}

function event_wait() {}

function event_activate() {
  br_publicevents::showsplashtoall("br_pe_deerhunt_start", "splash_list_br_pe_deerhunt");
  var_dae02c70c384a593 = "deerhunt_" + utility::array_random(["puea", "pue2"]);
  namespace_367c32b46b51e570::function_408703e87d31b651(var_dae02c70c384a593, undefined, undefined, undefined, 1.5);
  namespace_367c32b46b51e570::function_408703e87d31b651("deerhunt_" + utility::array_random(["pex1", "pex2"]), undefined, undefined, undefined, 2 + namespace_367c32b46b51e570::function_e6129eefe5880321(var_dae02c70c384a593));

  if(utility::issharedfuncdefined(#"hash_b52c0799e455d12e", #"hash_3e545630041357b6")) {
    self[[utility::getsharedfunc(#"hash_b52c0799e455d12e", #"hash_3e545630041357b6")]](getdvarint(@ "hash_be080ad3f3856c5b", 3));
  }
}

function event_deactivate() {
  level notify(#"hash_f2481bd2f8fc3f6");
}