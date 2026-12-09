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
# package org.allbinary

if {[info object isa class ::AppletUtil]} {
    oo::define ::AppletUtil superclass ::JObject
} else {
oo::class create ::AppletUtil {
    superclass ::JObject
}
}

oo::define ::AppletUtil {
    method initDefaults_AppletUtil {} {
    }
    method initFields_AppletUtil {} {
        return
    }
    
    constructor {} {
        my initDefaults_AppletUtil
        next
        my initFields_AppletUtil
    }
    
}
jregisterclass {org.allbinary.AppletUtil} ::AppletUtil

namespace eval ::AppletUtil {
    proc isAppletLoader {anyType} {
        return false
    }
}


