/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25632053f2663648.gsc
**********************************************/

#using script_1c64a2d2dbfae714;
#using scripts\mp\zm\systems\time_travel.gsc;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;

#namespace namespace_4ce8ccb0ce5a23f6;

function init() {
  data = {
    #var_f5a228ba6b1cbdbb: namespace_45988aed0166403c::function_c81048da0a68bc6e()
  };
  level.var_c5f7d1ce60726379.var_3103c6b8d6bd7150 = data;
  utility::flag_set(#"hash_5781048c343b252d");
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6 || utility::flag("open_sesame")) {
    return;
  }

  if(namespace_45988aed0166403c::function_c81048da0a68bc6e().name != "past") {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      function_fc6931fb1a544e26();
    }

    level utility::waittill_any("timetravel_done", "open_sesame");
  }
}

function cleanup(skipped, var_e4988207ae5366a6) {
  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_69a26aa656916aca");
}

function function_fc6931fb1a544e26() {
  utility::flag_wait(#"hash_5781048c343b252d");
  data = level.var_c5f7d1ce60726379.var_3103c6b8d6bd7150;

  if(namespace_45988aed0166403c::function_c81048da0a68bc6e().name == "past") {
    return;
  }

  level utility::flag_waitopen("timetravel_ongoing");
  var_c8af9a6c7b850671 = namespace_24edb5d87524aa7f::function_cb7ba3042359d924(data.var_f5a228ba6b1cbdbb.origin);

  if(!level zm_sat_mantis::function_80daf2f20b4e6e6d() && isDefined(var_c8af9a6c7b850671)) {
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_69a26aa656916aca", var_c8af9a6c7b850671.origin, "papq_timewarp", 110);
  }
}