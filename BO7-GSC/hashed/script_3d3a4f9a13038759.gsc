/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d3a4f9a13038759.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using scripts\mp\br\gametypes\br_armory_kiosk.gsc;
#using script_35ee5e2cef30eea2;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;

#namespace ftue_logic;

function function_d913415774e016cf() {
  function_b6da09a55b74633f();
  ftue_player::function_d8744c35fcd8a01a(1);
  level.var_897bde4d916801b4 = &function_37d837af81f6979e;
}

function function_f47a14fdae51df8d() {
  assert(isDefined(level.endgame), "<dev string:x24>");
  level.forcedend = 1;
  level thread[[level.endgame]]();
}

function function_37d837af81f6979e(var_e4b308e319a579e1) {
  br_circle::pausecircle(1);
  level.br_circle.safecircleent = spawn("script_model", (level.br_level.br_circlecenters[1][0], level.br_level.br_circlecenters[1][1], level.br_level.br_circleradii[1]));
  level.br_circle.safecircleent.hidden = 0;
  level.br_circle.safecircleui = spawn("script_model", level.br_circle.safecircleent.origin);
  level.br_circle.safecircleui.hidden = 0;
  level.br_circle.dangercircleent = spawnbrcircle(level.br_level.br_circlecenters[0][0], level.br_level.br_circlecenters[0][1], level.br_level.br_circleradii[0]);
  level.br_circle.dangercircleent.hidden = 0;
  level.br_circle.dangercircleent thread br_circle::dangercircleenthidefromplayers();
  level.br_circle.dangercircleui = spawn("script_model", level.br_circle.dangercircleent.origin);
  level.br_circle.dangercircleui.hidden = 0;
  br_circle::function_6e7a2c1b9f799487();
  waitframe();
  br_circle::hidedangercircle();
  br_circle::setpreviewuicircle(level.br_circle.safecircleent);

  if(level.usegulag) {
    br_gulag::setupgulagtimer();
  }

  br_circle::showdangercircle();
  level.br_circle thread br_circle::circledamagetick();
  level thread br_circle::stopcirclesatgameend();
  level.br_circle.circleinittime = gettime();

  if(isDefined(level.br_level.br_circledelaytimes)) {
    for(i = 0; i < level.br_level.br_circledelaytimes.size; i++) {
      br_circle::circletimer(i);
    }
  }

  br_armory_kiosk::disableallarmorykiosks();
}

function private function_b6da09a55b74633f() {
  level.isbrpracticemode = 1;
  level.disableannouncer = 1;
  level.br_infils_disabled = 0;
  setDvar(@ "hash_47d8674c992e098", 1);
  setDvar(@ "hash_192990fc79b06600", 1);
  setDvar(@ "scr_br_quests_enabled", 0);
  setDvar(@ "hash_18afe7a288a4b1e4", 1);
  setDvar(@ "hash_eb038ca43332e718", 1);
  br_gametypes::disablefeature(#"gulag");
  br_gametypes::disablefeature(#"teamSpectate");
  br_gametypes::disablefeature(#"hash_56a2d01019099833");
  clearmusicstate();
}