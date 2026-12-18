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
# package org.allbinary.input.magnetic.field
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinarySensor}

if {[info object isa class ::AllBinaryMagneticFieldSensor]} {
    oo::define ::AllBinaryMagneticFieldSensor superclass ::AllBinarySensor
} else {
oo::class create ::AllBinaryMagneticFieldSensor {
    superclass ::AllBinarySensor
}
}

oo::define ::AllBinaryMagneticFieldSensor {
    method initDefaults_AllBinaryMagneticFieldSensor {} {
    }
    method initFields_AllBinaryMagneticFieldSensor {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.magnetic.field.AllBinaryMagneticFieldSensor} ::AllBinaryMagneticFieldSensor

namespace eval ::AllBinaryMagneticFieldSensor {
}


