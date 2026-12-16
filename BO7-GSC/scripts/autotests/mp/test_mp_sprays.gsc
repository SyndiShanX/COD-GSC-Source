/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_sprays.gsc
***************************************************/

#using script_410be767a7cf83aa;
#using scripts\mp\gestures.gsc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;

#namespace test_mp_sprays;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_sprays.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function function_9e8d97b7da0f75e8(parameter) {
  if(isxhashasset(parameter)) {
    return parameter;
  }

  return getxhashasset(parameter);
}

function function_749fab9fb8e11de7() {
  parameter = self.parameters[0];
  autotests::function_6e935ecca01c86b3(parameter);
  var_566eebe0b6ad39df = function_9e8d97b7da0f75e8(parameter);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spray is a valid asset", isxhashasset(var_566eebe0b6ad39df), "scripts/autotests/mp/test_mp_sprays.gsc", 29);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player = autotests_utility_player::get_player();
  player gestures::watchradialgestureactivation("radial_menu_selection_spray", var_566eebe0b6ad39df);
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "spray");
  wait 2;
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "spray");
  wait 2;
  removeallfxmarks();
}

function private setup() {
  autotests::function_5c8c87763724c132();
  namespace_1cc82f307d75f2dd::function_5826175e5df28fd8();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start?", isalive(player), "scripts/autotests/mp/test_mp_sprays.gsc", 44);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player namespace_1cc82f307d75f2dd::function_99bba9e240cd6feb((-9926, -54, 58));
  autotests::function_236bde2f214dc486(@ "cg_drawgun", 0);
  return 1;
}

function private cleanup() {}

function parameterize(dataset) {
  starttime = gettime();

  while(!isDefined(level.gamemodebundle.spraylist)) {
    waitframe();

    if(gettime() - starttime > 30000) {
      autotests::function_d84657f448aaeef6("Failed waiting for sprayList to be populated.", 0, "scripts/autotests/mp/test_mp_sprays.gsc", 56);
      return;
    }
  }

  var_cae8eb56187566ff = getscriptbundle(level.gamemodebundle.spraylist);

  if(!isDefined(var_cae8eb56187566ff)) {
    return [];
  }

  var_c344eee5d614ca89 = [];
  spraylist = var_cae8eb56187566ff.var_10257c3c5cd3d2ff;

  for(i = 0; i < spraylist.size; i++) {
    if(!isDefined(spraylist[i].spraybundle)) {
      continue;
    }

    spraybundle = getscriptbundlefieldvalues(spraylist[i].spraybundle, [#"spray", #"lootid"]);
    sprayref = spraybundle.spray;

    if(!isDefined(sprayref)) {
      continue;
    }

    var_752210aa8eedf2fa = string(sprayref);

    if(var_752210aa8eedf2fa.size < 5) {
      continue;
    }

    substring = getsubstr(var_752210aa8eedf2fa, 3, var_752210aa8eedf2fa.size - 1);
    var_c344eee5d614ca89[var_c344eee5d614ca89.size] = substring;
  }

  return var_c344eee5d614ca89;
}