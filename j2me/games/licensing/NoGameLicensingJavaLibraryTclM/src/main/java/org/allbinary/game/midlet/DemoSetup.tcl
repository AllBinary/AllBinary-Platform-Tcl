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
# package org.allbinary.game.midlet

if {[info object isa class ::DemoSetup]} {
    oo::define ::DemoSetup superclass ::JObject
} else {
oo::class create ::DemoSetup {
    superclass ::JObject
}
}

oo::define ::DemoSetup {
    method initDefaults_DemoSetup {} {
    }
    method initFields_DemoSetup {} {
        return
    }

    constructor {} {
        my initDefaults_DemoSetup
        next
        my initFields_DemoSetup
    }
    

    method init {gameMidlet} {
    }
}
jregisterclass {org.allbinary.game.midlet.DemoSetup} ::DemoSetup

namespace eval ::DemoSetup {
}


