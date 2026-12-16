/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6cfc001419337934.gsc
**********************************************/

#using script_3b191b2e09722437;
#using scripts\common\system;

#namespace gameobjects_useobject;

function function_b2cb272607367f31(game_object) {
  /
  #
    /
    #
  if(!(game_object.type_hash == #"hash_eb89b7d1b92d26dd")) {
    var_c26c9ecec69b2f8 = "<dev string:x24>" + "<dev string:x33>" + "<dev string:x60>" + "<dev string:x63>" + getxhashsourcename(#"hash_eb89b7d1b92d26dd") + "<dev string:x89>" + "<dev string:x8b>" + game_object.objective_key + "<dev string:x8e>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  return game_object.var_daaa29ac3e7ee276;
}

function function_6e26ded212c15ad2(game_object) {
  /
  #
    /
    #
  if(!(game_object.type_hash == #"hash_eb89b7d1b92d26dd")) {
    var_c26c9ecec69b2f8 = "<dev string:x24>" + "<dev string:x90>" + "<dev string:x60>" + "<dev string:x63>" + getxhashsourcename(#"hash_eb89b7d1b92d26dd") + "<dev string:x89>" + "<dev string:x8b>" + game_object.objective_key + "<dev string:x8e>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  return istrue(game_object.used);
}

function private autoexec function_7ccdb82a7dde8fc() {
  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    system::register(#"hash_ff96cbf0d939f5d6", #"gameobjects_common", &function_a53b566f98941da2, undefined);
  }
}

function private function_a53b566f98941da2() {
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_eb89b7d1b92d26dd", #"hash_aa89afe9cb4cc4a2", &function_76428e1a864b2a0b);
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_eb89b7d1b92d26dd", #"hash_b9c66d4b9cc93bfb", &function_ba29802e138b29fc);
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_eb89b7d1b92d26dd", #"hash_3f6e412bf6d9eee0", &function_6bfea8a5a1055c3f);

  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_eb89b7d1b92d26dd", #"hash_8fb85d546a6d8844", &function_93a99be6fc27258b);
}

function private function_76428e1a864b2a0b(game_object, var_24290c36e2cab388) {
  /
  #
    /
    #
  if(!(game_object.type_hash == #"hash_eb89b7d1b92d26dd")) {
    var_c26c9ecec69b2f8 = "<dev string:x24>" + "<dev string:xaf>" + "<dev string:x60>" + "<dev string:x63>" + getxhashsourcename(#"hash_eb89b7d1b92d26dd") + "<dev string:x89>" + "<dev string:x8b>" + game_object.objective_key + "<dev string:x8e>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  if(var_24290c36e2cab388.var_5b0840c67bd03e9e.usableproperties.enable) {
    game_object.var_a4866baf1da45542 = var_24290c36e2cab388.var_5b0840c67bd03e9e.usableproperties;
  }
}

function private function_ba29802e138b29fc(game_object, player) {
  /
  #
    /
    #
  if(!(game_object.type_hash == #"hash_eb89b7d1b92d26dd")) {
    var_c26c9ecec69b2f8 = "<dev string:x24>" + "<dev string:xdf>" + "<dev string:x60>" + "<dev string:x63>" + getxhashsourcename(#"hash_eb89b7d1b92d26dd") + "<dev string:x89>" + "<dev string:x8b>" + game_object.objective_key + "<dev string:x8e>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  if(!gameobjects_common::is_activated(game_object)) {
    return false;
  }

  if(gameobjects_common::function_889b1ef3d023e24c(game_object) && !gameobjects_common::function_6057f2c78ba2b3a2(game_object, player)) {
    return !game_object.var_a4866baf1da45542.exclusiveuse;
  }

  return true;
}

function private function_6bfea8a5a1055c3f(game_object, var_a06b7c8aebbbff2d) {
  /
  #
    /
    #
  if(!(game_object.type_hash == #"hash_eb89b7d1b92d26dd")) {
    var_c26c9ecec69b2f8 = "<dev string:x24>" + "<dev string:x109>" + "<dev string:x60>" + "<dev string:x63>" + getxhashsourcename(#"hash_eb89b7d1b92d26dd") + "<dev string:x89>" + "<dev string:x8b>" + game_object.objective_key + "<dev string:x8e>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  var_a06b7c8aebbbff2d.var_536395db3d80fedb = #"hash_bb332da19f9944df";
  player_count = 0;
  var_5e1116b38518519b = gameobjects_common::function_b9ac5f2d0410c31c(game_object);

  foreach(var_c68e9f43ed9cc918, players in var_5e1116b38518519b) {
    if(players.size > player_count) {
      var_a06b7c8aebbbff2d.var_536395db3d80fedb = var_c68e9f43ed9cc918;
      player_count = players.size;
      continue;
    }

    if(players.size == player_count) {
      var_a06b7c8aebbbff2d.var_536395db3d80fedb = #"hash_a1360b18943e920";
    }
  }

  if(var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_bb332da19f9944df" || var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_a1360b18943e920") {
    var_a06b7c8aebbbff2d.progress = 0;
    var_a06b7c8aebbbff2d.status = #"hash_64b95fcceb630072";
    return;
  }

  if(game_object.var_6d80c124ced63cd5 == 0) {
    var_a06b7c8aebbbff2d.status = #"hash_6b016a28066286ff";
    return;
  }

  var_a06b7c8aebbbff2d.progress += level.framedurationseconds * var_a06b7c8aebbbff2d.var_58a6ef5e4c282ca4;

  if(var_a06b7c8aebbbff2d.progress >= 1) {
    var_a06b7c8aebbbff2d.progress = 0;
    var_a06b7c8aebbbff2d.status = #"hash_6b016a28066286ff";
  }
}

function private function_93a99be6fc27258b(game_object, var_a06b7c8aebbbff2d) {
  /
  #
  if(!(game_object.type_hash == #"hash_eb89b7d1b92d26dd")) {
    var_c26c9ecec69b2f8 = "<dev string:x24>" + "<dev string:x12f>" + "<dev string:x60>" + "<dev string:x63>" + getxhashsourcename(#"hash_eb89b7d1b92d26dd") + "<dev string:x89>" + "<dev string:x8b>" + game_object.objective_key + "<dev string:x8e>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  if(!isDefined(game_object.var_79297145632d962d)) {
    game_object.var_79297145632d962d = {};
  }

  if(!isDefined(game_object.var_79297145632d962d.strings)) {
    game_object.var_79297145632d962d.strings = [];
  }

  game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x15b>") + "<dev string:x60>" + "<dev string:x160>";
}

# /