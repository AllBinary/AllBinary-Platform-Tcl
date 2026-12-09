# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

if {[info object isa class ::DemoGameMidletJs]} {
    oo::define ::DemoGameMidletJs superclass ::JObject
} else {
oo::class create ::DemoGameMidletJs {
    superclass ::JObject
}
}

oo::define ::DemoGameMidletJs {
    method initDefaults_DemoGameMidletJs {} {
    }
    method initFields_DemoGameMidletJs {} {
        return
    }
    

    method createDemoGameCanvasRunnableInterface {} {
        ::error [jexception AbstractMethodError createDemoGameCanvasRunnableInterface]
    }
}
jregisterclass {org.allbinary.game.midlet.DemoGameMidletJs} ::DemoGameMidletJs

namespace eval ::DemoGameMidletJs {
}


