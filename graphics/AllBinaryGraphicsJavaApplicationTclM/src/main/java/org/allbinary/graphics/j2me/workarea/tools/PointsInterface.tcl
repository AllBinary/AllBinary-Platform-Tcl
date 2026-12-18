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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::PointsInterface]} {
    oo::define ::PointsInterface superclass ::JObject
} else {
oo::class create ::PointsInterface {
    superclass ::JObject
}
}

oo::define ::PointsInterface {
    method initDefaults_PointsInterface {} {
    }
    method initFields_PointsInterface {} {
        return
    }
    

    method getPoints {} {
        ::error [jexception AbstractMethodError getPoints]
    }
    

    method addPoints {vector} {
        ::error [jexception AbstractMethodError addPoints]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.PointsInterface} ::PointsInterface

namespace eval ::PointsInterface {
}


