/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_http.gsc
*************************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;

#namespace test_selftest_http;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/selftest/test_selftest_http.gsc", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  var_9efdf0fad01acc61 = "https:
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found?", isDefined(player), "scripts/autotests/selftest/test_selftest_http.gsc", 29);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  data = spawnStruct();
  data.var_5fc4e1158fb7cbe1 = "teststring";
  data.var_756df1ea3f9cddad = 321;
  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 0;
  autotests::function_de1badd2671d993d(var_9efdf0fad01acc61, data, &function_d9d64308180f8589);
  starttime = gettime();

  while(!level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("HTTP response did not come back in 5 sec!", 0, "scripts/autotests/selftest/test_selftest_http.gsc", 39);
      return;
    }
  }
}

function function_d9d64308180f8589(data) {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("HTTP request successful", data.var_5b4e3e857d9c5345, 200, "scripts/autotests/selftest/test_selftest_http.gsc", 44);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 1;
}