#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

if {[info object isa class ::LogData]} {
    oo::define ::LogData superclass ::JObject
} else {
oo::class create ::LogData {
    superclass ::JObject
}
}

oo::define ::LogData {
    method initDefaults_LogData {} {
        my variable MAX extension backupFileExt ALLBINARY NAME DESCRIPTION
        set MAX 0
        set extension {}
        set backupFileExt {}
        set ALLBINARY {}
        set NAME {}
        set DESCRIPTION {}
    }
    method initFields_LogData {} {
        my jset MAX 5000000
        my jset extension "log"
        my jset backupFileExt [string cat [string cat [string cat [[::AbPathData::getInstance] jget EXTENSION_SEP] "bak"] [[::AbPathData::getInstance] jget EXTENSION_SEP]] "txt"]
        my jset ALLBINARY "allbinary"
        my jset NAME "LOG_NAME"
        my jset DESCRIPTION "LOG_DESCRIPTION"
        return
    }

    constructor {} {
        my initDefaults_LogData
        next
        my initFields_LogData
    }
}
jregisterclass {org.allbinary.logic.communication.log.LogData} ::LogData

namespace eval ::LogData {
}


