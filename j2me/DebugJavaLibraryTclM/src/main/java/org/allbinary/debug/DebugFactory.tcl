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
# package org.allbinary.debug

if {[info object isa class ::DebugFactory]} {
    oo::define ::DebugFactory superclass ::JObject
} else {
oo::class create ::DebugFactory {
    superclass ::JObject
}
}

oo::define ::DebugFactory {
    method initDefaults_DebugFactory {} {
    }
    method initFields_DebugFactory {} {
        return
    }

    constructor {} {
        my initDefaults_DebugFactory
        next
        my initFields_DebugFactory
    }
    
}
jregisterclass {org.allbinary.debug.DebugFactory} ::DebugFactory

namespace eval ::DebugFactory {
    proc getInstance {} {
        return [::NoDebug::getInstance]
    }
}


