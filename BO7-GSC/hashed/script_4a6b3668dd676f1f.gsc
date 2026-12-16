/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a6b3668dd676f1f.gsc
**********************************************/

#using script_410be767a7cf83aa;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_assets;

#namespace namespace_d614e2a4b2d51d78;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_operators.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize, undefined, 0);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  namespace_1cc82f307d75f2dd::function_5826175e5df28fd8();
  autotests::function_236bde2f214dc486(@ "cg_drawgun", 0);
  autotests::function_236bde2f214dc486(@ "cg_draw2d", 0);
  player = autotests_utility_player::get_player();
  var_c50731bb02d7f496 = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);

  if(var_c50731bb02d7f496.var_a8f94423d23cf0c0) {
    var_9ac42d0375872dfd = autotests::function_1539d7ad95693374(var_c50731bb02d7f496.var_a8f94423d23cf0c0);

    if(var_9ac42d0375872dfd) {
      player setOrigin(var_9ac42d0375872dfd);
      player setplayerangles((0, 0, 0));
    }
  }

  waitframe();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 3000);
  var_ced0759b099ee312 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_ced0759b099ee312 function_3a7598d6982eb648(1);
  level.autotests.var_2d8db9854390eecd.bot = var_ced0759b099ee312;
  var_ced0759b099ee312 setplayerangles(vectortoangles(player.origin - botdata.origin + (0, 0, 0)));
  return true;
}

function private parameterize(datasets) {
  if(datasets && datasets.size > 0) {
    dataset = datasets[0];
    operatorskins = namespace_bb09e1d06282beeb::function_a12ed734df65afb9(dataset);
    return operatorskins;
  }

  var_a2693770925d16f1 = 0;

  if(var_a2693770925d16f1) {
    return ["t10_phl_pl_maya_sweater_skin", "t10_phl_pl_maya_aether_skin", "t10_phl_pl_maya_rebel_skin", "t10_phl_pl_maya_peeks_skin", "t10_phl_pl_maya_rot_skin"];
  }

  var_7b8633c73f58a486 = namespace_bb09e1d06282beeb::function_afcf75b6412f73b9();
  return var_7b8633c73f58a486;
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  spawn_data = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, -200);
  var_281390e72d4443ce = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 200);
  var_86e3358739ebe4ba = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 3200);
  testname = level.autotests.var_2d8db9854390eecd.test.name;

  if(isendstr(testname, "too_far")) {
    var_86e3358739ebe4ba = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 5000);
  }

  if(isendstr(testname, "too_close")) {
    var_86e3358739ebe4ba = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 1000);
  }

  if(isendstr(testname, "spawn_offset")) {
    var_86e3358739ebe4ba.origin += anglestoleft(var_86e3358739ebe4ba.angles) * 10;
  }

  bot = level.autotests.var_2d8db9854390eecd.bot;
  starttime = gettime();

  while(!isalive(bot)) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("Bot was not alive withing 5 seconds of test starting.", 0, "scripts/autotests/mp/test_mp_operators.gsc", 104);
      return;
    }
  }

  bot setOrigin(spawn_data.origin);
  skinname = self.parameters[0];
  autotests::function_6e935ecca01c86b3(skinname);
  operatorskin = getxhashasset(skinname);
  namespace_1cc82f307d75f2dd::function_bdc5139799504032(bot, operatorskin);
  wait 2;
  xoffset = 0;

  if(isendstr(testname, "camera_offset")) {
    xoffset = 30;
  }

  voffset = -15;
  level.autotests.var_2d8db9854390eecd.playerangles = player getplayerangles();
  player setplayerangles(vectortoangles(var_281390e72d4443ce.origin - player.origin + (xoffset, 0, voffset)));
  bot setOrigin(var_281390e72d4443ce.origin);
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "front");
  wait 2;
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "front");
  bot setOrigin(var_86e3358739ebe4ba.origin);
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "far");
  wait 2;
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "far");
  player setplayerangles(level.autotests.var_2d8db9854390eecd.playerangles);
}