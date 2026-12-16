/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2444b97a3516cbb0.gsc
**********************************************/

#namespace namespace_ddca46d216b096e2;

function isenabled() {
  return isDefined(level.var_9bffc1c7425dcc18) && !level.var_9bffc1c7425dcc18.var_6305ad46db140d8a;
}

function function_30b9db7247f23009() {
  if(!isenabled()) {
    return;
  }

  if(isDefined(self.bba_id)) {
    return;
  }

  bbaid = -1;
  var_44efc478a3d435b1 = isai(self);

  if(!var_44efc478a3d435b1) {
    bbaid = self getentitynumber();
  } else if(isDefined(self.uibotprofile) && isDefined(self.uibotprofile.bba_id)) {
    bbaid = self.uibotprofile.bba_id;
  } else {
    level.var_9bffc1c7425dcc18.var_5ba95c7590874925 += 1;
    bbaid = level.var_9bffc1c7425dcc18.var_5ba95c7590874925;
  }

  for(i = 0; i < level.players.size; i++) {
    checkplayer = level.players[i];

    if(var_44efc478a3d435b1 && self != checkplayer && isai(checkplayer) && isDefined(checkplayer.bba_id) && checkplayer.bba_id == bbaid) {
      msg = "<dev string:x24>" + checkplayer.bba_id;
      msg += "<dev string:x3f>" + checkplayer getentitynumber();
      msg += "<dev string:x49>" + self getentitynumber();
      assertmsg(msg);
    }
  }

  self.bba_id = bbaid;
}