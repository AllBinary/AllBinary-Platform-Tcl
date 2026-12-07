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

if {[info object isa class ::ForcedLogUtil]} {
    oo::define ::ForcedLogUtil superclass ::JObject
} else {
oo::class create ::ForcedLogUtil {
    superclass ::JObject
}
}

oo::define ::ForcedLogUtil {
    method initDefaults_ForcedLogUtil {} {
    }
    method initFields_ForcedLogUtil {} {
        return
    }

    constructor {} {
        my initDefaults_ForcedLogUtil
        next
        my initFields_ForcedLogUtil
    }
    
}
jregisterclass {org.allbinary.logic.communication.log.ForcedLogUtil} ::ForcedLogUtil

namespace eval ::ForcedLogUtil {
    proc log {message anyType} {
        try {
            ::error [jexception Exception $message]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [[::CommonStrings::getInstance] jget EXCEPTION] $anyType "log" $e
        }
    }
}


