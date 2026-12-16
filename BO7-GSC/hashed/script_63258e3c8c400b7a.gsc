/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63258e3c8c400b7a.gsc
**********************************************/

#namespace lui_elems;

function function_f40e74daa4aec28c(luielemname, assethash) {
  if(!isDefined(level.luielemregistrations)) {
    level.luielemregistrations = [];
  }

  if(!isDefined(level.var_9eb7757d37cec205)) {
    level.var_9eb7757d37cec205 = [];
  }

  regid = 0;

  if(level.var_9eb7757d37cec205[assethash] && level.var_9eb7757d37cec205[assethash].size > 0) {
    regid = level.var_9eb7757d37cec205[assethash][0];
    level.var_9eb7757d37cec205[assethash][0] = undefined;

    if(isint(0)) {
      function_cdc669dbc8ea2101(level.var_9eb7757d37cec205[assethash]);
    }
  } else {
    if(!isDefined(level.luielemregistrations[assethash])) {
      level.luielemregistrations[assethash] = 0;
    }

    regid = level.luielemregistrations[assethash];
    level.luielemregistrations[assethash]++;
  }

  luielem = {
    #var_1e3e00c2e1be874d: 0, #regid: regid, #assethash: assethash, #menuname: luielemname
  };
  return luielem;
}

function function_4a07e613bedbe7f(player, flags = 0) {
  luielem = self;
  luielem.var_1e3e00c2e1be874d = 1;
  player openluielem(luielem.menuname, luielem.regid, flags);
}

function function_2557a1e4a129a093(player) {
  luielem = self;
  luielem.var_1e3e00c2e1be874d = 0;
  player closeluielem(luielem.menuname, luielem.regid);
}

function function_174a11670f95f430(player) {
  luielem = self;
  return player isluielemopenforplayer(luielem.menuname, luielem.regid);
}

function function_dccebe4829a93560(player, data, value) {
  luielem = self;
  player setluielemdata(luielem.menuname, luielem.regid, data, value);
}

function function_62219114d4882731(player, forceclose = 0) {
  luielem = self;

  if(luielem.var_1e3e00c2e1be874d || forceclose) {
    function_2557a1e4a129a093(player);
  }

  if(isDefined(luielem.assethash) && isDefined(luielem.regid)) {
    if(!isDefined(level.var_9eb7757d37cec205)) {
      level.var_9eb7757d37cec205 = [];
    }

    if(!isDefined(level.var_9eb7757d37cec205[luielem.assethash])) {
      level.var_9eb7757d37cec205[luielem.assethash] = [];
    }

    level.var_9eb7757d37cec205[luielem.assethash][level.var_9eb7757d37cec205[luielem.assethash].size] = luielem.regid;
  }

  luielem.var_1e3e00c2e1be874d = 0;
  luielem.regid = undefined;
  luielem.assethash = undefined;
}