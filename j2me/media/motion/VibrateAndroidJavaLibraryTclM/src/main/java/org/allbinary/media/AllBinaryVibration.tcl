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
# package org.allbinary.media
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryVibrationME}

if {[info object isa class ::AllBinaryVibration]} {
    oo::define ::AllBinaryVibration superclass ::AllBinaryVibrationME
} else {
oo::class create ::AllBinaryVibration {
    superclass ::AllBinaryVibrationME
}
}

oo::define ::AllBinaryVibration {
    method initDefaults_AllBinaryVibration {} {
        my variable vibrator
        set vibrator {}
    }
    method initFields_AllBinaryVibration {} {
        my jset vibrator [[[::ResourceUtil::getInstance] getContext] getSystemService [::Context::staticGet_VIBRATOR_SERVICE]]
        return
    }
    
    constructor {} {
        my initDefaults_AllBinaryVibration
        next
        my initFields_AllBinaryVibration
    }
    
    
    

    method vibrate {duration type volume} {
        [my jget vibrator] vibrate $duration
    }
}
jregisterclass {org.allbinary.media.AllBinaryVibration} ::AllBinaryVibration

namespace eval ::AllBinaryVibration {
    variable VIBRATIONValue {}
    variable VIBRATIONSet 0
    proc staticGet_VIBRATION {} {
        variable VIBRATIONValue
        variable VIBRATIONSet
        if {!$VIBRATIONSet} {
            set VIBRATIONSet 1
            set VIBRATIONValue [::AllBinaryNoVibration::staticGet_NO_VIBRATION]
        }
        return $VIBRATIONValue
    }
    proc staticSet_VIBRATION {value} {
        variable VIBRATIONValue
        variable VIBRATIONSet
        set VIBRATIONSet 1
        set VIBRATIONValue $value
    }
    proc getInstance {} {
        return [::AllBinaryVibration::staticGet_VIBRATION]
    }
    proc init {} {
        if {[expr {[junbox [[[::GameConfigurationCentral::getInstance] jget VIBRATION] getValue] intValue] == 0}]} {
            ::AllBinaryVibration::staticSet_VIBRATION [::AllBinaryNoVibration::staticGet_NO_VIBRATION]
        } else {
            ::AllBinaryVibration::staticSet_VIBRATION [::AllBinaryVibration new]
        }
    }
}


