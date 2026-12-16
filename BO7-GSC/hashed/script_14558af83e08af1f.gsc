/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14558af83e08af1f.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;

#namespace namespace_6508192fe2511688;

function setup() {
  autotests::function_236bde2f214dc486(@ "ai_enabled", 0);
  return true;
}

function spawn_ai(player, aisubclass = "ob_soldier") {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Has valid player?", isDefined(player), "scripts/autotests/mp/autotests_utility_agents.gsc", 25);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  ai_type = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc(aisubclass)[0];
  location = player autotests_utility_player::function_c18463940ac9de4();
  ai = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(ai_type, location, (0, 0, 0), "team_hundred_ninety");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could spawn AI?", isDefined(ai), "scripts/autotests/mp/autotests_utility_agents.gsc", 30);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_8cad38f364a169b8 = ai getplayerangles();
  player autotests_utility_player::function_55d71cfe636bacd8(ai, 60, anglesToForward(var_8cad38f364a169b8));
  player autotests_utility_player::function_a29ba7836e10842e(ai, (0, 0, 6));
  level.autotests.var_2d8db9854390eecd.var_84258aacce9d3140 = ai;
  return ai;
}

function function_822b5642b4c4993d(ai = undefined) {
  var_84258aacce9d3140 = ai ?? level.autotests.var_2d8db9854390eecd.var_84258aacce9d3140;

  if(!var_84258aacce9d3140) {
    return;
  }

  var_84258aacce9d3140 kill();
  level.autotests.var_2d8db9854390eecd.var_84258aacce9d3140 = undefined;
}