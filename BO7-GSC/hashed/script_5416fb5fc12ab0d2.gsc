/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5416fb5fc12ab0d2.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_4c1c79908638037;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_d8edb5448a7e9b4c;

function private autoexec __init__system__() {
  system::register(#"hash_a8a953d3f278c7fc", undefined, &__init__, undefined);
}

function __init__() {
  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  level thread function_25226fd67ec6c870();
}

function function_25226fd67ec6c870() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_sat_locust_intel_create_script_completed");
  zm_save::function_1f44a48caae2acbf();
  var_863deb21e4a57b1a = getEnt("v_it_d", "targetname");
  var_863deb21e4a57b1a thread function_4dc234183ace6f7a();
}

function function_4dc234183ace6f7a() {
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(smeansofdeath == "MOD_EXPLOSION" || smeansofdeath == "MOD_GRENADE_SPLASH" && !level utility::flag("vent_intel_spawned")) {
        level utility::flag_set("vent_intel_spawned");
        var_503e9aec49243d84 = utility::getStruct("p_vt_s");
        var_1d28a45a94efc2fd = utility::getStruct("p_vt_l");
        intel::function_b5b0f2028390608c(undefined, undefined, var_503e9aec49243d84.origin, var_503e9aec49243d84.angles, "zmintel_sat_locust_document_6", var_1d28a45a94efc2fd.origin);
      }
    }
  }
}