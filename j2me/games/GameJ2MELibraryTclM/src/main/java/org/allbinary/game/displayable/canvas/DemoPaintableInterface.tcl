# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.displayable.canvas

if {[info object isa class ::DemoPaintableInterface]} {
    oo::define ::DemoPaintableInterface superclass ::JObject
} else {
oo::class create ::DemoPaintableInterface {
    superclass ::JObject
}
}

oo::define ::DemoPaintableInterface {
    method initDefaults_DemoPaintableInterface {} {
    }
    method initFields_DemoPaintableInterface {} {
        return
    }
    

    method showGamePaintable {} {
        ::error [jexception AbstractMethodError showGamePaintable]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.DemoPaintableInterface} ::DemoPaintableInterface

namespace eval ::DemoPaintableInterface {
}


