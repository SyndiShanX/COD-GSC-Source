/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\clientmatchdata.gsc
******************************************/

#namespace clientmatchdata;

function init() {
  if(getdvarint(@ "online_mp_clientmatchdata_enabled") != 0 && !isDefined(game["clientMatchDataDefLoaded"])) {
    function_fc0c14405ba19dd5();
    setclientmatchdata("map", level.script);
    setclientmatchdata("gametype", level.gametype);
    setclientmatchdata("gametypeNameKey", level.gametypebundle.namekey);
    game["clientMatchDataDefLoaded"] = 1;
  }

  level.clientmatchdata_logplayerdeath = &logplayerdeath;
}

function canlogclient(client) {
  if(isagent(client)) {
    return false;
  }

  assert(isPlayer(client), "<dev string:x24>" + client.code_classname);
  return client.clientid < level.maxlogclients;
}

function canlogdeath(deathid) {
  return deathid < 300;
}

function logplayerdeath(attacker) {
  if(getdvarint(@ "online_mp_clientmatchdata_enabled") == 0) {
    return;
  }

  deathid = getclientmatchdata("deathCount");

  if(!canlogclient(self) || !canlogdeath(deathid)) {
    return;
  }

  if(isPlayer(attacker) && canlogclient(attacker)) {
    self logclientmatchdatadeath(deathid, self.clientid, attacker, attacker.clientid);
    return;
  }

  self logclientmatchdatadeath(deathid, self.clientid, undefined, undefined);
}