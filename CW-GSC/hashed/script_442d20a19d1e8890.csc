/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_442d20a19d1e8890.csc
***********************************************/

#using scripts\core_common\lui_shared;

#namespace incursion_infiltrationtitlecards;
class class_7c3faeda: cluielem {
  function open(localclientnum) {
    cluielem::open(localclientnum);
  }

  function register_clientside() {
    cluielem::register_clientside("Incursion_InfiltrationTitleCards");
  }

  function setup_clientfields(var_f1385203) {
    cluielem::setup_clientfields("Incursion_InfiltrationTitleCards");
    cluielem::add_clientfield("_state", 1, 4, "int");
    cluielem::add_clientfield("SelectedInfiltration", 1, 3, "int", var_f1385203);
  }

  function set_state(localclientnum, state_name) {
    if(#"defaultstate" == state_name) {
      set_data(localclientnum, "_state", 0);
      return;
    }

    if(#"squadleaderselect" == state_name) {
      set_data(localclientnum, "_state", 1);
      return;
    }

    if(#"boattravel" == state_name) {
      set_data(localclientnum, "_state", 2);
      return;
    }

    if(#"boatarrival" == state_name) {
      set_data(localclientnum, "_state", 3);
      return;
    }

    if(#"boatcrash" == state_name) {
      set_data(localclientnum, "_state", 4);
      return;
    }

    if(#"planetravel" == state_name) {
      set_data(localclientnum, "_state", 5);
      return;
    }

    if(#"planearrival" == state_name) {
      set_data(localclientnum, "_state", 6);
      return;
    }

    if(#"planecrash" == state_name) {
      set_data(localclientnum, "_state", 7);
      return;
    }

    if(#"cartravel" == state_name) {
      set_data(localclientnum, "_state", 8);
      return;
    }

    if(#"cararrival" == state_name) {
      set_data(localclientnum, "_state", 9);
      return;
    }

    if(#"carcrash" == state_name) {
      set_data(localclientnum, "_state", 10);
      return;
    }

    if(#"helicoptertravel" == state_name) {
      set_data(localclientnum, "_state", 11);
      return;
    }

    if(#"helicopterarrival" == state_name) {
      set_data(localclientnum, "_state", 12);
      return;
    }

    if(#"helicoptercrash" == state_name) {
      set_data(localclientnum, "_state", 13);
      return;
    }

    assertmsg("<dev string:x38>");
  }

  function function_ee0c7ef6(localclientnum, value) {
    set_data(localclientnum, "SelectedInfiltration", value);
  }

  function function_fa582112(localclientnum) {
    cluielem::function_fa582112(localclientnum);
    set_state(localclientnum, #"defaultstate");
    set_data(localclientnum, "SelectedInfiltration", 0);
  }
}

function register(var_f1385203) {
  elem = new class_7c3faeda();
  [[elem]] - > setup_clientfields(var_f1385203);

  if(!isDefined(level.var_ae746e8f)) {
    level.var_ae746e8f = associativearray();
  }

  if(!isDefined(level.var_ae746e8f[#"incursion_infiltrationtitlecards"])) {
    level.var_ae746e8f[#"incursion_infiltrationtitlecards"] = [];
  }

  if(!isDefined(level.var_ae746e8f[#"incursion_infiltrationtitlecards"])) {
    level.var_ae746e8f[#"incursion_infiltrationtitlecards"] = [];
  } else if(!isarray(level.var_ae746e8f[#"incursion_infiltrationtitlecards"])) {
    level.var_ae746e8f[#"incursion_infiltrationtitlecards"] = array(level.var_ae746e8f[#"incursion_infiltrationtitlecards"]);
  }

  level.var_ae746e8f[#"incursion_infiltrationtitlecards"][level.var_ae746e8f[#"incursion_infiltrationtitlecards"].size] = elem;
}

function register_clientside() {
  elem = new class_7c3faeda();
  [[elem]] - > register_clientside();
  return elem;
}

function open(player) {
  [[self]] - > open(player);
}

function close(player) {
  [[self]] - > close(player);
}

function is_open(localclientnum) {
  return [[self]] - > is_open(localclientnum);
}

function set_state(localclientnum, state_name) {
  [[self]] - > set_state(localclientnum, state_name);
}

function function_ee0c7ef6(localclientnum, value) {
  [[self]] - > function_ee0c7ef6(localclientnum, value);
}