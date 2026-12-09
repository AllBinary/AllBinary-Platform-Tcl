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
# package org.allbinary.canvas

if {[info object isa class ::CustomGameMenuUtil]} {
    oo::define ::CustomGameMenuUtil superclass ::JObject
} else {
oo::class create ::CustomGameMenuUtil {
    superclass ::JObject
}
}

oo::define ::CustomGameMenuUtil {
    method initDefaults_CustomGameMenuUtil {} {
    }
    method initFields_CustomGameMenuUtil {} {
        return
    }

    constructor {} {
        my initDefaults_CustomGameMenuUtil
        next
        my initFields_CustomGameMenuUtil
    }
    
}
jregisterclass {org.allbinary.canvas.CustomGameMenuUtil} ::CustomGameMenuUtil

namespace eval ::CustomGameMenuUtil {
    proc add {canvas} {
        set gameCommandsFactory [::GameCommandsFactory::getInstance]
        if {[::AppletUtil::isAppletLoader $canvas]} {
        } elseif {[::J2MEUtil::isHTML]} {
        } else {
            $canvas addCommand [$gameCommandsFactory jget EXIT_COMMAND]
        }
    }
}


