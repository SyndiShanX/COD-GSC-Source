/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_codegates.gsc
************************************************/

#using scripts\autotests\autotests;

#namespace test_codegates;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_codegates.gsc", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  return true;
}

function function_749fab9fb8e11de7() {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate 'gsc_auto_test_dvar' exists and is enabled", getcodegate(#"hash_ccc6f548dfb3ca79"), "scripts/autotests/test_codegates.gsc", 17);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate dvar 'killswitch_codegate_gsc_auto_test_dvar_enabled' exists", isdvardefined(@ "hash_9af8f339468c6088"), "scripts/autotests/test_codegates.gsc", 18);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Code Gate dvar 'killswitch_codegate_gsc_auto_test_dvar_enabled' is enabled", getDvar(@ "hash_9af8f339468c6088"), "1", "scripts/autotests/test_codegates.gsc", 19);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Disabling Code Gate dvar (bool).");
  setDvar(@ "hash_9af8f339468c6088", 0);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Code Gate evaluates to false", getcodegate(#"hash_ccc6f548dfb3ca79"), "scripts/autotests/test_codegates.gsc", 23);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Disabling Code Gate dvar (int).");
  setDvar(@ "hash_9af8f339468c6088", 0);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Code Gate evaluates to false", getcodegate(#"hash_ccc6f548dfb3ca79"), "scripts/autotests/test_codegates.gsc", 27);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Disabling Code Gate dvar (string).");
  setDvar(@ "hash_9af8f339468c6088", "0");
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Code Gate evaluates to false", getcodegate(#"hash_ccc6f548dfb3ca79"), "scripts/autotests/test_codegates.gsc", 31);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Re-Enabling Code Gate dvar.");
  setDvar(@ "hash_9af8f339468c6088", "1");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate evaluates to true", getcodegate(#"hash_ccc6f548dfb3ca79"), "scripts/autotests/test_codegates.gsc", 35);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate dvar 'killswitch_codegate_gsc_auto_test_dvar_launch_arg_enabled' exists", isdvardefined(@ "hash_55c1fb4e4013924d"), "scripts/autotests/test_codegates.gsc", 37);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Code Gate dvar 'killswitch_codegate_gsc_auto_test_dvar_launch_arg_enabled' is disabled", getDvar(@ "hash_55c1fb4e4013924d"), "0", "scripts/autotests/test_codegates.gsc", 38);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Code Gate evaluates to false", getcodegate(#"hash_347d36276c124e4e"), "scripts/autotests/test_codegates.gsc", 39);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Enabling Code Gate dvar (bool).");
  setDvar(@ "hash_55c1fb4e4013924d", 1);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate evaluates to true", getcodegate(#"hash_347d36276c124e4e"), "scripts/autotests/test_codegates.gsc", 43);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Enabling Code Gate dvar (int).");
  setDvar(@ "hash_55c1fb4e4013924d", 1);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate evaluates to true", getcodegate(#"hash_347d36276c124e4e"), "scripts/autotests/test_codegates.gsc", 47);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Enabling Code Gate dvar (string).");
  setDvar(@ "hash_55c1fb4e4013924d", "1");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Code Gate evaluates to true", getcodegate(#"hash_347d36276c124e4e"), "scripts/autotests/test_codegates.gsc", 51);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_9b1a7c6c9511053d("Re-Disabling Code Gate dvar.");
  setDvar(@ "hash_55c1fb4e4013924d", "0");
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Code Gate evaluates to false", getcodegate(#"hash_347d36276c124e4e"), "scripts/autotests/test_codegates.gsc", 55);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}