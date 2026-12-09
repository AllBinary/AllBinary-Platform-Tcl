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
# package org.allbinary.graphics.paint

if {[info object isa class ::LocationPaintableInterface]} {
    oo::define ::LocationPaintableInterface superclass ::JObject
} else {
oo::class create ::LocationPaintableInterface {
    superclass ::JObject
}
}

oo::define ::LocationPaintableInterface {
    method initDefaults_LocationPaintableInterface {} {
    }
    method initFields_LocationPaintableInterface {} {
        return
    }
    

    method paintXY {graphics x y} {
        ::error [jexception AbstractMethodError paintXY]
    }
}
jregisterclass {org.allbinary.graphics.paint.LocationPaintableInterface} ::LocationPaintableInterface

namespace eval ::LocationPaintableInterface {
}


