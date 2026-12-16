/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting.gsc
************************************************************************/

#using scripts\common\utility;

#namespace mp_sat_ob_libra_lighting;

function main() {
  thread function_4e3e02d46ada7959();
  thread function_1a9ee3320c42edc9();
  thread function_6ad8859661f261e2();
  thread function_df258c2333596c98();
}

function function_df258c2333596c98() {
  level utility::flag_wait("squad_play_begin");
  blockers = getEntArray("lgt_blocker_brush", #targetname);

  if(isDefined(blockers)) {
    foreach(blocker in blockers) {
      blocker hide();
    }
  }
}

function function_4076c1d294c9532b() {}

function function_4e3e02d46ada7959() {
  level utility::flag_wait("flag_infil_door_opened");
  wait 0.4;
  activateworldevent("LGT_ENTRY_FLOOR_01");
  activateworldevent("LGT_ENTRY_FLOOR_OFF");
  wait 0.1;
  activateworldevent("LGT_ENTRY_FLOOR_02");
  wait 0.1;
  activateworldevent("LGT_ENTRY_FLOOR_03");
  wait 0.1;
}

function function_1a9ee3320c42edc9() {
  level utility::flag_wait("pump_b_done");
  function_ad915db840c90fb3(256, 2, 12);
  level utility::flag_wait("flag_backtrack_done");
  function_ad915db840c90fb3(256, 1);
}

function function_c13c803d33601b7(var_10a8260273840499, var_10a823027383fe00) {
  level endon(#"start_sphere_raise");
  var_eb1cb96d31019392 = getEnt(var_10a8260273840499, "targetname");
  var_992031a91e96ff12 = utility::getStruct(var_eb1cb96d31019392.target, "targetname");
  var_eb1cb96d31019392.moveto_pos = var_992031a91e96ff12.origin;
  var_eb1cb96d31019392.var_b0baa14336b0c730 = distance(var_eb1cb96d31019392.origin, var_eb1cb96d31019392.moveto_pos);
  var_eb1cb86d3101915f = getEnt(var_10a8260273840499, "targetname");
  var_992031a91e96ff12 = utility::getStruct(var_eb1cb86d3101915f.target, "targetname");
  var_eb1cb86d3101915f.moveto_pos = var_992031a91e96ff12.origin;
  var_eb1cb86d3101915f.var_b0baa14336b0c730 = distance(var_eb1cb86d3101915f.origin, var_eb1cb86d3101915f.moveto_pos);
  closed = 1;

  while(true) {
    dist_to_target = distance(var_eb1cb96d31019392.origin, var_eb1cb96d31019392.moveto_pos);
    var_d7be34ab696c7899 = dist_to_target / var_eb1cb96d31019392.var_b0baa14336b0c730;
    dist_to_target = distance(var_eb1cb86d3101915f.origin, var_eb1cb86d3101915f.moveto_pos);
    var_d7be31ab696c7200 = dist_to_target / var_eb1cb96d31019392.var_b0baa14336b0c730;

    if(var_d7be34ab696c7899 + var_d7be31ab696c7200 > 1.6 && !closed) {
      activateworldevent("LGT_processing_pool_close");
      level.cradle_sphere thread function_77d7f4f702cc0d6();
      closed = 1;
    } else if(var_d7be34ab696c7899 + var_d7be31ab696c7200 <= 1.6 && closed) {
      deactivateworldevent("LGT_processing_pool_close");
      level.cradle_sphere thread function_70a171f22b600bac();
      closed = 0;
    }

    wait 0.5;
  }
}

function function_77d7f4f702cc0d6() {
  killfxontag(level._effect["cradle_sphere_center_light"], self, "tag_fx9");
  killfxontag(level._effect["cradle_sphere_center_light"], self, "tag_fx10");
  waitframe();
  killfxontag(level._effect["cradle_sphere_ring_light"], self, "tag_fx11");
  killfxontag(level._effect["cradle_sphere_ring_light"], self, "tag_fx12");
  killfxontag(level._effect["cradle_sphere_ring_light"], self, "tag_fx13");
  waitframe();
  killfxontag(level._effect["cradle_sphere_ring_light"], self, "tag_fx14");
  killfxontag(level._effect["cradle_sphere_ring_light"], self, "tag_fx15");
}

function function_70a171f22b600bac() {
  playFXOnTag(level._effect["cradle_sphere_center_light"], self, "tag_fx9");
  playFXOnTag(level._effect["cradle_sphere_center_light"], self, "tag_fx10");
  waitframe();
  playFXOnTag(level._effect["cradle_sphere_ring_light"], self, "tag_fx11");
  playFXOnTag(level._effect["cradle_sphere_ring_light"], self, "tag_fx12");
  playFXOnTag(level._effect["cradle_sphere_ring_light"], self, "tag_fx13");
  waitframe();
  playFXOnTag(level._effect["cradle_sphere_ring_light"], self, "tag_fx14");
  playFXOnTag(level._effect["cradle_sphere_ring_light"], self, "tag_fx15");
}

function function_6ad8859661f261e2() {
  thread function_42bb95640c553323("pump_b_done");
  utility::flag_init("igc_proc_alarm");
  utility::flag_wait("start_processing");
  utility::flag_set("igc_proc_alarm");
  thread function_42bb95640c553323("igc_proc_alarm");
  level waittill(#"proc_igc_alarm_off");
  utility::flag_clear("igc_proc_alarm");
  deactivateworldevent("LGT_PROC_DOOR_PRE_ALARM");
  deactivateworldevent("LGT_PROC_DOOR_POST_ALARM");
}

function function_42bb95640c553323(var_ad2514b20cf2952a) {
  level endon(#"flag_backtrack_done");
  level endon(#"death");
  level utility::flag_wait("squad_play_begin");
  utility::flag_wait(var_ad2514b20cf2952a);
  activateworldevent("LGT_PROC_DOOR_PRE_ALARM");
  activateworldevent("LGT_PROC_DOOR_POST_ALARM");

  while(utility::flag(var_ad2514b20cf2952a)) {
    wait 0.1;
    activateworldevent("LGT_PROC_ALARM");
    wait 0.75;
    deactivateworldevent("LGT_PROC_ALARM");
    wait 0.33;
    activateworldevent("LGT_PROC_ALARM");
    wait 0.75;
    deactivateworldevent("LGT_PROC_ALARM");
    wait 0.33;
    activateworldevent("LGT_PROC_ALARM");
    wait 0.75;
    deactivateworldevent("LGT_PROC_ALARM");
    wait 0.9;
  }
}

function function_430f1a03769e2382() {
  level utility::flag_wait("squad_play_begin");
  activateworldevent("LGT_processing_pool_close");
}

function function_288d889fb17fd166() {
  level utility::flag_wait("squad_play_begin");
  deactivateworldevent("LGT_processing_pool_close");
}

function function_2bd21e5bfd850bd0() {
  level utility::flag_wait("squad_play_begin");
  deactivateworldevent("LGT_PROC_ALARM");
  deactivateworldevent("LGT_PROC_DOOR_PRE_ALARM");
  deactivateworldevent("LGT_PROC_DOOR_POST_ALARM");
}

function function_b7ceeb7cacd224c8() {
  level utility::flag_wait("squad_play_begin");
  deactivateworldevent("LGT_storage_white_line_off");
  deactivateworldevent("LGT_storage_yellow_line_off");
}

function function_f3daa22b92d8fb8d() {
  level utility::flag_wait("squad_play_begin");
  deactivateworldevent("LGT_processing_pool_close");
  deactivateworldevent("LGT_PROC_DOOR_PRE_ALARM");
  deactivateworldevent("LGT_PROC_DOOR_POST_ALARM");
  thread function_42bb95640c553323("pump_b_done");
}

function function_7ba8f081958256f6(var_f72ad6e52f26f14c, var_59a93b3dc63a7dc6, var_5d9f4a11e050e5b6, on_time, off_time) {
  var_fd7930833ae5b1cd = 1 / var_f72ad6e52f26f14c.size;
  var_f9aa24d5cfbc0b76 = 0;

  while(var_f72ad6e52f26f14c.size > 0) {
    var_5d571ba7175e475e = utility::function_b50230bef1a7445a(var_f72ad6e52f26f14c);
    var_f9aa24d5cfbc0b76 += var_fd7930833ae5b1cd;
    function_bad804aa06ca5204(var_5d9f4a11e050e5b6, 1 - var_f9aa24d5cfbc0b76, var_f9aa24d5cfbc0b76, 0, 0, 0, 0, 0, 0, on_time);
    var_f72ad6e52f26f14c = utility::function_d751969553a4bddd(var_f72ad6e52f26f14c, var_5d571ba7175e475e);
  }

  utility::flag_wait(var_59a93b3dc63a7dc6);
  function_ad915db840c90fb3(var_5d9f4a11e050e5b6, 1, off_time);
}