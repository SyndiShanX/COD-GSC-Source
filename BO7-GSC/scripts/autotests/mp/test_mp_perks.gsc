/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_perks.gsc
**************************************************/

#using script_762e73cd6088bff;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;

#namespace test_mp_perks;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_perks.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  perkref = self.parameters[0];
  player function_9b75d6c9c5bc9803(perkref);
}

function private function_9b75d6c9c5bc9803(perkref) {
  perk::giveperk(perkref);
  hasperk = isDefined(self.perks[perkref]);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Perk " + perkref + " equipped?", hasperk, "scripts/autotests/mp/test_mp_perks.gsc", 30);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private setup() {
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Has Spawned?", isalive(player), "scripts/autotests/mp/test_mp_perks.gsc", 38);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(perkname, var_9232390feee60721 in player.perks) {
    player perk::removeperk(perkname);
  }

  return 1;
}

function private cleanup() {}

function private parameterize(datasets) {
  bundle = autotests::function_7e5880a960bfb79c(self.var_b7e05896f5147704);
  var_63c274249e9c07e8 = bundle.var_87a03b5bbff6b534 ?? 0;
  var_323eaba7a9c6e678 = [];

  foreach(perkname, perkbundle in level.perkbundles) {
    if(perkname == "specialty_null") {
      continue;
    }

    if(!autotests_utility::function_16e4b52e47772eb5(perkbundle, 0)) {
      continue;
    }

    var_65b17b95188d7ca7 = perkbundle.var_8bb08608ad9c69ef ?? 0;

    if(var_63c274249e9c07e8 == var_65b17b95188d7ca7) {
      var_323eaba7a9c6e678[var_323eaba7a9c6e678.size] = perkname;
    }
  }

  return var_323eaba7a9c6e678;
}