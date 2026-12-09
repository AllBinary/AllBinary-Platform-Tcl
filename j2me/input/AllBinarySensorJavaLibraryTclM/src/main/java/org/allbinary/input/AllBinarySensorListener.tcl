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
# package org.allbinary.input

if {[info object isa class ::AllBinarySensorListener]} {
    oo::define ::AllBinarySensorListener superclass ::JObject
} else {
oo::class create ::AllBinarySensorListener {
    superclass ::JObject
}
}

oo::define ::AllBinarySensorListener {
    method initDefaults_AllBinarySensorListener {} {
    }
    method initFields_AllBinarySensorListener {} {
        return
    }
    

    method onSensorChange {} {
        ::error [jexception AbstractMethodError onSensorChange]
    }
}
jregisterclass {org.allbinary.input.AllBinarySensorListener} ::AllBinarySensorListener

namespace eval ::AllBinarySensorListener {
}


