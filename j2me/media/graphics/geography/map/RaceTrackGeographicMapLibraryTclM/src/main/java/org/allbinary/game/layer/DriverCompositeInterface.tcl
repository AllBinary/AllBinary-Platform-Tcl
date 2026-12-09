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
# package org.allbinary.game.layer

if {[info object isa class ::DriverCompositeInterface]} {
    oo::define ::DriverCompositeInterface superclass ::JObject
} else {
oo::class create ::DriverCompositeInterface {
    superclass ::JObject
}
}

oo::define ::DriverCompositeInterface {
    method initDefaults_DriverCompositeInterface {} {
    }
    method initFields_DriverCompositeInterface {} {
        return
    }
    

    method getDriver {} {
        ::error [jexception AbstractMethodError getDriver]
    }
}
jregisterclass {org.allbinary.game.layer.DriverCompositeInterface} ::DriverCompositeInterface

namespace eval ::DriverCompositeInterface {
}


