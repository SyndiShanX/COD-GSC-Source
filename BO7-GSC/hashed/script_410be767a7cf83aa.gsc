/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_410be767a7cf83aa.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\operator;

#namespace namespace_1cc82f307d75f2dd;

function function_5826175e5df28fd8() {
  autotests::function_236bde2f214dc486(@ "hash_edd37bf430a00f26", 1);
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  autotests::function_236bde2f214dc486(@ "hash_fe3e7c107fe932a0", 0);
  autotests::function_236bde2f214dc486(@ "br_minplayers", 10);
  autotests::function_236bde2f214dc486(@ "hash_b11f030e3dc6e3ff", 0);
  autotests::function_236bde2f214dc486(@ "hash_d95f6cfac74fa872", 1);
  function_3abe1f9532a7887b("devSetOmnvar ui_hide_minimap 1");
  level.autotests.var_2d8db9854390eecd.var_475869f390e8f7f9 = 1;
  function_3abe1f9532a7887b("set cg_drawAutotestResultPanel 0");
  function_3abe1f9532a7887b("exec demo.cfg");
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();

  if(game_utility::getmapname() == "mp_saw_cleanroom") {
    player setplayerangles((0, 180, 0));
    player function_99bba9e240cd6feb((-3309, -2047, 58));
  }
}

function function_2bddeed61c9c1561() {
  function_3abe1f9532a7887b("exec demo_undo.cfg");
  function_3abe1f9532a7887b("devSetOmnvar ui_hide_minimap 0");
  function_3abe1f9532a7887b("set cg_drawAutotestResultPanel 1");
}

function function_99bba9e240cd6feb(origin) {
  autotests_utility_player::function_c197b96f8b3889c(origin);
}

function function_2083bbbdfedfe07e(bundle) {
  foreach(player in level.players) {
    function_bdc5139799504032(player, function_d9074e744fa5c825(bundle));
  }
}

function function_fa5160f0e09f8bf9(bundle) {
  skin = function_d9074e744fa5c825(bundle);

  if(!isDefined(skin)) {
    iprintlnbold("No fixed skin found for project: " + autotests_utility::function_2da7d4694fda2fdd());
    return;
  }

  function_bdc5139799504032(self, skin);
}

function function_d9074e744fa5c825(bundle) {
  if(isbrgamemode()) {
    assert(bundle.var_4d4f91f132dc769d, "<dev string:x24>");
    return bundle.var_4d4f91f132dc769d;
  }

  assert(bundle.fixedoperatorskin, "<dev string:x57>");
  return bundle.fixedoperatorskin;
}

function function_bdc5139799504032(player, skin) {
  assert(isxhashasset(skin), "<dev string:x87>");
  operator = operator::function_30f20ce375c4ee40(skin);

  if(!isDefined(operator)) {
    iprintlnbold("Can't get operatorRef asset for skin: " + skin + "\n");
    return;
  }

  player operator::createoperatorcustomization(operator, skin);
  player utility::callsharedfunc(#"bodysize", #"hash_9199843bbf95cbf8");
  gender = operator::getoperatorgender(operator);
  clothtype = operator::function_b1788ccf1b3c0ae9(skin);
  geartype = operator::function_d633420b529828e8(skin);
  player player::_setsuit(player.operatorcustomization.suit, 1);

  if(isDefined(player.operatorcustomization.reactiveoperator) && player.operatorcustomization.reactiveoperator != "") {
    player function_184d7ec010cfaa92(player.operatorcustomization.reactiveoperator);
  }

  player notify(#"hash_2850830e14552c44");

  if(gender == "female") {
    player setclientgender("female");
    player.operatorcustomization.gender = "female";
  } else {
    player setclientgender("");
    player.operatorcustomization.gender = "male";
  }

  if(player.operatorcustomization.skinref == "nova_eastern_champions") {
    player setentitysoundcontext("gender", "gasmask_female");
    player.operatorcustomization.gender = "female";
  }

  if(player.operatorcustomization.skinref == "gromsko_western_weedlove") {
    player setentitysoundcontext("gender", "bongmask_male");
    player.operatorcustomization.gender = "male";
  }

  if(player.operatorcustomization.skinref == "jup_mp_oscar_19_skin") {
    player setentitysoundcontext("gender", "bongmask_male");
    player.operatorcustomization.gender = "male";
  }

  if(isDefined(clothtype) && clothtype != "") {
    if(player.operatorcustomization.clothtype == clothtype) {}

    if(!isDefined(player.operatorcustomization)) {
      player.operatorcustomization = "";
    }

    if(!isDefined(player.operatorcustomization.clothtype)) {
      player.operatorcustomization.clothtype = "";
    }

    if(isDefined(player.operatorcustomization.clothtype) && player.operatorcustomization.clothtype != clothtype) {
      player.operatorcustomization.clothtype = clothtype;

      foreach(_player in level.players) {
        _player setclothtype(getxhash(clothtype));
      }
    }
  } else {
    foreach(_player in level.players) {
      _player setclothtype(#"vestlight");
    }
  }

  if(isDefined(geartype) && geartype != "") {
    if(player.operatorcustomization.geartype == geartype) {}

    if(!isDefined(player.operatorcustomization)) {
      player.operatorcustomization = "";
    }

    if(!isDefined(player.operatorcustomization.geartype)) {
      player.operatorcustomization.geartype = "";
    }

    if(isDefined(player.operatorcustomization.geartype) && player.operatorcustomization.geartype != geartype) {
      player.operatorcustomization.geartype = geartype;

      foreach(_player in level.players) {
        _player setgeartype(getxhash(geartype));
      }
    }
  } else {
    foreach(_player in level.players) {
      _player setgeartype(#"millghtgr");
    }
  }

  player function_223c4fc6696d52a7();
}