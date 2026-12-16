/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bounty.gsc
**************************************/

#using script_3c8ea7f78632414c;
#using script_44d041e3f6378fc4;
#using script_60e83c26eb0cc317;
#using scripts\common\utility;
#using scripts\mp\hud_util;

#namespace bounty;

function init() {
  level.bounty_index = [];
  level._effect["vfx_mo_money_cash_exp"] = loadfxasset("vfx_iw7_requests_mp_mo_money_cash_explo");

  if(true) {
    thread onplayerconnect();
    disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);
    join_team_aggregator::registeronplayerjointeamcallback(&onplayerjoinedteam);
  }
}

function onplayerconnect() {
  while(true) {
    level waittill(#"connected", player);
    player bountyinit();
  }
}

function bountyinit() {
  if(!isDefined(self.bountypoints)) {
    playerregisterbountyindex();
    playerresetbountypoints();
    playerresetbountystreak();
  }
}

function onplayerdisconnect(player) {
  if(isDefined(player.bounty_index)) {
    level.bounty_index[player.bounty_index] = undefined;
  }
}

function onplayerjoinedspectators(player) {
  if(true) {
    if(isDefined(player.bounty_index)) {
      player playerresetbountypoints();
      player playerresetbountystreak();
    }
  }
}

function onplayerjoinedteam(player) {
  if(true) {
    if(isDefined(player.bounty_index)) {
      player playerresetbountypoints();
      player playerresetbountystreak();
    }
  }
}

function playerregisterbountyindex() {
  for(index = 0; isDefined(level.bounty_index[index]); index++) {}

  level.bounty_index[index] = self;
  self.bounty_index = index;
}

function playergetbountypoints() {
  assert(isDefined(self.bountypoints), "<dev string:x24>");
  return self.bountypoints;
}

function playersetbountypoints(bountypoints) {
  assert(isDefined(self.bounty_index), "<dev string:x24>");

  if(level.bounty_index[self.bounty_index]) {
    self.bountypoints = bountypoints;
    level.bounty_index[self.bounty_index] setbountycount(self.bountypoints);
  }
}

function playerresetbountypoints(wait_time) {
  self endon(#"disconnect");

  if(false) {
    return;
  }

  if(isDefined(wait_time)) {
    wait wait_time;
  }

  if(isDefined(self)) {
    playersetbountypoints(0);
  }
}

function playerresetbountystreak(wait_time) {
  if(false) {
    return;
  }

  if(isDefined(wait_time)) {
    wait wait_time;
  }

  if(isDefined(self)) {
    self.bountystreak = 0;
  }
}

function bountyincreasestreak(amount) {
  if(false) {
    return;
  }

  if(!isDefined(amount)) {
    amount = 1;
  }

  if(!isDefined(self.bountystreak)) {
    self.bountystreak = 0;
  }

  self.bountystreak += amount;
  bountyconvert();
}

function bountyconvert() {
  if(false) {
    return;
  }

  old_bounty = playergetbountypoints();
  new_bounty = int(floor(self.bountystreak / 3));

  if(new_bounty > old_bounty && new_bounty <= 5) {
    playersetbountypoints(new_bounty);
  }
}

function bountycollect(victim_bounty, victim_pos) {
  if(false) {
    return;
  }

  if(isDefined(self.perks["specialty_bounty"])) {
    if(victim_bounty > 0) {
      for(i = 0; i < victim_bounty; i++) {
        thread points::doscoreevent(#"bounty");
        bountyincreasestreak();
        playFX(utility::getfx("vfx_mo_money_cash_exp"), victim_pos + (0, 0, 45));
      }

      thread hud_util::teamplayercardsplash("callout_bounty_collected", self);
    }
  }
}