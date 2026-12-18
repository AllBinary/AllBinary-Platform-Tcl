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
# package org.allbinary.android.input.motion

if {[info object isa class ::AnalogControllerConfigurationFactory]} {
    oo::define ::AnalogControllerConfigurationFactory superclass ::JObject
} else {
oo::class create ::AnalogControllerConfigurationFactory {
    superclass ::JObject
}
}

oo::define ::AnalogControllerConfigurationFactory {
    method initDefaults_AnalogControllerConfigurationFactory {} {
        my variable SCALE_FACTOR SCALE_VALUE available analogControllerConfigurationEvent
        set SCALE_FACTOR 0
        set SCALE_VALUE 0
        set available false
        set analogControllerConfigurationEvent {}
    }
    method initFields_AnalogControllerConfigurationFactory {} {
        my jset SCALE_FACTOR [[::ScaleFactorFactory::getInstance] jget DEFAULT_SCALE_FACTOR]
        my jset SCALE_VALUE [[::ScaleFactorFactory::getInstance] jget DEFAULT_SCALE_VALUE]
        
        my jset analogControllerConfigurationEvent [::AnalogControllerConfigurationEvent new [self]]
        return
    }
    
    
    constructor {} {
        my initDefaults_AnalogControllerConfigurationFactory
        next
        my initFields_AnalogControllerConfigurationFactory
    }
    

    method isAvailable {} {
        return [my jget available]
    }
    

    method setAvailable {available} {
        my jset available $available
        [::AnalogControllerConfigurationEventHandler::getInstance] fireEvent [my jget analogControllerConfigurationEvent]
    }
}
jregisterclass {org.allbinary.android.input.motion.AnalogControllerConfigurationFactory} ::AnalogControllerConfigurationFactory

namespace eval ::AnalogControllerConfigurationFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AnalogControllerConfigurationFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AnalogControllerConfigurationFactory::staticGet_instance]
    }
}


