/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\logging\playtest_logger.gsc
******************************************************/

#namespace playtest_logger;

function function_81cc4ca859a01d68(var_97682644a8d19e7c, var_d2f7ceaf88896048, var_4d8c952cd0ca99a1, var_a32af1600b7d8503, var_4546ebd04305a9ef, var_7c91d6bc3b52ffaf, var_d0e826c9a2ed0924, logmsgprefix = "PLAYTEST_LOGGER") {
  struct = spawnStruct();
  struct.logmsgprefix = logmsgprefix;
  struct.var_97682644a8d19e7c = var_97682644a8d19e7c;
  struct.var_d2f7ceaf88896048 = var_d2f7ceaf88896048;
  struct.var_4d8c952cd0ca99a1 = var_4d8c952cd0ca99a1;
  struct.var_a32af1600b7d8503 = var_a32af1600b7d8503;
  struct.var_4546ebd04305a9ef = var_4546ebd04305a9ef;
  struct.var_7c91d6bc3b52ffaf = var_7c91d6bc3b52ffaf;
  struct.var_d0e826c9a2ed0924 = var_d0e826c9a2ed0924;
  return struct;
}

function logassert(assertmessage, var_60fef2e8ce64f16e) {
  function_b3bbbcdc1984dae9(assertmessage, 3, var_60fef2e8ce64f16e);
}

function logerror(msg, var_60fef2e8ce64f16e) {
  function_b3bbbcdc1984dae9(msg, 0, var_60fef2e8ce64f16e);
}

function logwarning(msg, var_60fef2e8ce64f16e) {
  function_b3bbbcdc1984dae9(msg, 2, var_60fef2e8ce64f16e);
}

function loginfo(msg, var_60fef2e8ce64f16e) {
  function_b3bbbcdc1984dae9(msg, 1, var_60fef2e8ce64f16e);
}

function function_b3bbbcdc1984dae9(msg, loglevel, loggerconfig) {
  var_541b4bfa6cd850a = function_49a3e486d8ae7340(loglevel, loggerconfig);

  if(var_541b4bfa6cd850a) {
    logmsg = function_de9b7a53ee2c23d(msg, loglevel, loggerconfig);
    logstring(logmsg);
  }

  if(!isDefined(logmsg)) {
    logmsg = function_de9b7a53ee2c23d(msg, loglevel, loggerconfig);
  }

  if(loglevel == 3 || loglevel == 0 && getdvarint(loggerconfig.var_d0e826c9a2ed0924, 0)) {
    assertmsg(logmsg);
    return;
  }

  if(!var_541b4bfa6cd850a) {
    println(logmsg);
  }
}

function private function_de9b7a53ee2c23d(msg, loglevel, loggerconfig) {
  if(loglevel == 3) {
    return (loggerconfig.logmsgprefix + "ASSERT: " + msg);
  } else if(loglevel == 1) {
    return (loggerconfig.logmsgprefix + "INFO: " + msg);
  } else if(loglevel == 0) {
    return (loggerconfig.logmsgprefix + "ERROR: " + msg);
  } else if(loglevel == 2) {
    return (loggerconfig.logmsgprefix + "WARNING: " + msg);
  }

  return loggerconfig.logmsgprefix + " [unknown log level]: ";
}

function private function_49a3e486d8ae7340(loglevel, loggerconfig) {
  if(!getdvarint(loggerconfig.var_97682644a8d19e7c, 0)) {
    return false;
  }

  if(getdvarint(loggerconfig.var_7c91d6bc3b52ffaf, 0)) {
    return true;
  } else if(loglevel == 3) {
    return istrue(getdvarint(loggerconfig.var_4546ebd04305a9ef));
  } else if(loglevel == 1) {
    return istrue(getdvarint(loggerconfig.var_d2f7ceaf88896048, 0));
  } else if(loglevel == 0) {
    return istrue(getdvarint(loggerconfig.var_a32af1600b7d8503, 0));
  } else if(loglevel == 2) {
    return istrue(getdvarint(loggerconfig.var_4d8c952cd0ca99a1, 0));
  }

  return false;
}