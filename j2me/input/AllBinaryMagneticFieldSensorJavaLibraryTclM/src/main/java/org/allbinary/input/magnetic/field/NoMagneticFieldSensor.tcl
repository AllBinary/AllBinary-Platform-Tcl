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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryMagneticFieldSensor}

if {[info object isa class ::NoMagneticFieldSensor]} {
    oo::define ::NoMagneticFieldSensor superclass ::AllBinaryMagneticFieldSensor
} else {
oo::class create ::NoMagneticFieldSensor {
    superclass ::AllBinaryMagneticFieldSensor
}
}

oo::define ::NoMagneticFieldSensor {
    method initDefaults_NoMagneticFieldSensor {} {
    }
    method initFields_NoMagneticFieldSensor {} {
        return
    }

    constructor {} {
        next
    }
    

    method getOrientation {} {
        return [::Orientation::staticGet_NONE]
    }
    

    method onSensorChange {} {
    }
}
jregisterclass {org.allbinary.input.magnetic.field.NoMagneticFieldSensor} ::NoMagneticFieldSensor {::AllBinarySensorListener}

namespace eval ::NoMagneticFieldSensor {
}


