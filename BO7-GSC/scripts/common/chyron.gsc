/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\chyron.gsc
**************************************/

#using script_24f7ed44210ca8cc;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace chyron;

function private autoexec __init__system__() {
  system::register(#"chyron", undefined, undefined, &post_main);
}

function private post_main() {
  thread function_ffc054b019b25f1b();
  utility::registersharedfunc(#"chyron", #"show_chyron", &show_chyron);
}

function private function_ffc054b019b25f1b() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0) != 0) {
    return;
  }

  level utility::flag_set("introscreen_custom");
  level utility::flag_wait("scripted_widgets_initialized");
  var_f5e66184d41f3fe8 = scripted_widgets::function_652736891a41e948("scripted_widget_chyron");

  if(!isDefined(var_f5e66184d41f3fe8)) {
    assertmsg("<dev string:x24>" + "<dev string:x56>" + "<dev string:x6d>");
  }

  mapinfo = getactivemapinfobundle();

  if(!isDefined(mapinfo)) {
    return;
  }

  level.var_648497113aba3bbc = {};
  level.var_648497113aba3bbc.widget = var_f5e66184d41f3fe8;
  level.var_648497113aba3bbc.var_bfdb98658efd79d0 = [];

  if(mapinfo.var_bfdb98658efd79d0.size > 0) {
    for(i = 0; i < mapinfo.var_bfdb98658efd79d0.size; i++) {
      var_648497113aba3bbc = mapinfo.var_bfdb98658efd79d0[i];
      bundle = "chyron:" + var_648497113aba3bbc.chyron;
      var_31389415574c377f = getscriptbundle(bundle);
      level.var_648497113aba3bbc.var_bfdb98658efd79d0[var_648497113aba3bbc.reference] = var_31389415574c377f;
    }
  }

  level utility::flag_set("chyrons_initialized");
}

function function_a6d314bf326b0e52(var_f02cdcd56dc59b1, delay_reveal_chyron_line, delay_hide_chyron, var_b8073f479435dbc1 = undefined, var_b8073e479435d98e = undefined, var_7ec187357e4641af = 1, var_53a24a6d0f06e019 = 0) {
  assert(isPlayer(self), "<dev string:xb1>");
  players = utility::callsharedfunc(#"squad_utility", #"getsquadmembers", self.team, 1);

  if(players && players.size > 0) {
    foreach(player in players) {
      player thread show_chyron(var_f02cdcd56dc59b1, delay_reveal_chyron_line, delay_hide_chyron, var_b8073f479435dbc1, var_b8073e479435d98e, var_7ec187357e4641af, var_53a24a6d0f06e019);
    }

    return;
  }

  show_chyron(var_f02cdcd56dc59b1, delay_reveal_chyron_line, delay_hide_chyron, var_b8073f479435dbc1, var_b8073e479435d98e, var_7ec187357e4641af);
}

function function_d41002779543c80e(var_f02cdcd56dc59b1, delay_reveal_chyron_line, delay_hide_chyron, var_b8073f479435dbc1 = undefined, var_b8073e479435d98e = undefined, var_7ec187357e4641af = 1, var_53a24a6d0f06e019 = 0) {
  foreach(player in level.players) {
    player thread show_chyron(var_f02cdcd56dc59b1, delay_reveal_chyron_line, delay_hide_chyron, var_b8073f479435dbc1, var_b8073e479435d98e, var_7ec187357e4641af, var_53a24a6d0f06e019);
  }
}

function show_chyron(var_f02cdcd56dc59b1, delay_reveal_chyron_line, delay_hide_chyron, var_b8073f479435dbc1 = undefined, var_b8073e479435d98e = undefined, var_7ec187357e4641af = 1, var_53a24a6d0f06e019 = 0) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_bdc6c070f5149701");
  level utility::flag_wait("chyrons_initialized");

  if(!(isDefined(level.var_648497113aba3bbc) && isDefined(level.var_648497113aba3bbc.var_bfdb98658efd79d0))) {
    assertmsg("<dev string:xd9>" + getDvar(@ "ui_mapname") + "<dev string:x10d>");
    return;
  }

  level.var_648497113aba3bbc.var_7ec187357e4641af = var_7ec187357e4641af;

  if(!isDefined(var_f02cdcd56dc59b1)) {
    chyron_index = 0;
  } else {
    var_648497113aba3bbc = level.var_648497113aba3bbc.var_bfdb98658efd79d0[var_f02cdcd56dc59b1];
    assert(isDefined(var_648497113aba3bbc), "<dev string:x148>" + var_f02cdcd56dc59b1 + "<dev string:x163>");
    chyron_index = -1;

    foreach(key, chyron in level.var_648497113aba3bbc.var_bfdb98658efd79d0) {
      chyron_index++;

      if(var_f02cdcd56dc59b1 == key) {
        break;
      }
    }
  }

  if(var_53a24a6d0f06e019 > 0) {
    wait var_53a24a6d0f06e019;
  }

  scripted_widgets::create("chyron_display", level.var_648497113aba3bbc.widget);
  fields = [];
  fields["chyron_index"] = chyron_index;
  fields["delay_reveal_chyron_line"] = delay_reveal_chyron_line ?? 0.5;
  fields["delay_hide_chyron"] = delay_hide_chyron ?? 3;
  scripted_widgets::function_dd7a63eea5bde0dc("chyron_display", fields);

  if(isnumber(var_b8073f479435dbc1) && isnumber(var_b8073e479435d98e)) {
    scripted_widgets::set_position("chyron_display", var_b8073f479435dbc1, var_b8073e479435d98e, 0, 2, 1);
  }

  namespace_2e2cfc2d2aa907c8::hide("chyron_display", [#"chyron"], 1, 1);
  level notify(#"hash_65bd1b654be24b4e");
  thread utility::thread_on_notify("ChyronAnimFinished", &function_1fb3749d12e3e7fe, undefined, undefined, "scripted_widget_destroyed_" + "chyron_display", "chyron_display");
}

function function_1fb3749d12e3e7fe(ref) {
  scripted_widgets::destroy(ref);

  if(level.var_648497113aba3bbc.var_7ec187357e4641af) {
    val::reset_all(ref);
  }

  namespace_2e2cfc2d2aa907c8::reset(ref);
  self notify(#"hash_bdc6c070f5149701");
  level notify(#"hash_bdc6c070f5149701");
}