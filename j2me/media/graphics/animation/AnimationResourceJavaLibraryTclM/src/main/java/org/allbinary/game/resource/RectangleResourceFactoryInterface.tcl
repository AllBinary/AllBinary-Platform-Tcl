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
# package org.allbinary.game.resource

if {[info object isa class ::RectangleResourceFactoryInterface]} {
    oo::define ::RectangleResourceFactoryInterface superclass ::JObject
} else {
oo::class create ::RectangleResourceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::RectangleResourceFactoryInterface {
    method initDefaults_RectangleResourceFactoryInterface {} {
    }
    method initFields_RectangleResourceFactoryInterface {} {
        return
    }
    

    method getRectangle {resource} {
        ::error [jexception AbstractMethodError getRectangle]
    }
    

    method getRectangleArrayOfArrays {resource} {
        ::error [jexception AbstractMethodError getRectangleArrayOfArrays]
    }
}
jregisterclass {org.allbinary.game.resource.RectangleResourceFactoryInterface} ::RectangleResourceFactoryInterface

namespace eval ::RectangleResourceFactoryInterface {
}


