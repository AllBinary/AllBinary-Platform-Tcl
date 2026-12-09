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
# package org.allbinary.graphics.displayable.screen

if {[info object isa class ::ScreenRepaintUtil]} {
    oo::define ::ScreenRepaintUtil superclass ::JObject
} else {
oo::class create ::ScreenRepaintUtil {
    superclass ::JObject
}
}

oo::define ::ScreenRepaintUtil {
    method initDefaults_ScreenRepaintUtil {} {
    }
    method initFields_ScreenRepaintUtil {} {
        return
    }

    constructor {} {
        my initDefaults_ScreenRepaintUtil
        next
        my initFields_ScreenRepaintUtil
    }
    
}
jregisterclass {org.allbinary.graphics.displayable.screen.ScreenRepaintUtil} ::ScreenRepaintUtil

namespace eval ::ScreenRepaintUtil {
    proc repaint {displayable} {
    }
}


