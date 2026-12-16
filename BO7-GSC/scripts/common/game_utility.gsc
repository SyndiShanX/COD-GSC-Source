/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\game_utility.gsc
*******************************************/

#namespace namespace_e4660467b9c59405;

function isaigameparticipant(ent) {
  if(isagent(ent) && ent.agent_gameparticipant) {
    return true;
  }

  if(isbot(ent)) {
    return true;
  }

  if(isautopilot(ent)) {
    return true;
  }

  return false;
}

function isgameparticipant(ent) {
  if(isPlayer(ent)) {
    return true;
  }

  if(isaigameparticipant(ent)) {
    return true;
  }

  if(isvector(ent)) {
    return false;
  }

  if(ent.var_f03d631526199714) {
    return true;
  }

  return false;
}

function isaiteamparticipant(ent) {
  if(isagent(ent) && ent.agent_teamparticipant == 1) {
    return true;
  }

  if(isbot(ent)) {
    return true;
  }

  return false;
}

function isteamparticipant(ent) {
  if(isaiteamparticipant(ent)) {
    return true;
  }

  if(isPlayer(ent)) {
    return true;
  }

  return false;
}

function addtoparticipantsarray() {
  assert(isgameparticipant(self));
  level.participants[level.participants.size] = self;
}

function removefromparticipantsarray() {
  for(entry = 0; entry < level.participants.size; entry++) {
    if(level.participants[entry] == self) {
      while(entry < level.participants.size - 1) {
        level.participants[entry] = level.participants[entry + 1];
        assert(level.participants[entry] != self);
        entry++;
      }

      level.participants[entry] = undefined;
      return;
    }
  }

  assertmsg("<dev string:x24>");
}

function addtocharactersarray() {
  assert(isPlayer(self) || isbot(self) || isagent(self));
  level.characters[self getentitynumber()] = self;
}

function removefromcharactersarray() {
  level.characters[self getentitynumber()] = undefined;
}