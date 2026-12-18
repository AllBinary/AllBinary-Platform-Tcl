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
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchScreenTypeFactory]} {
    oo::define ::TouchScreenTypeFactory superclass ::JObject
} else {
oo::class create ::TouchScreenTypeFactory {
    superclass ::JObject
}
}

oo::define ::TouchScreenTypeFactory {
    method initDefaults_TouchScreenTypeFactory {} {
    }
    method initFields_TouchScreenTypeFactory {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method update {activity} {
        set commonStrings [::CommonStrings::getInstance]
        set touchScreenFactory [::TouchScreenFactory::getInstance]
        set touchScreenTypesFactory [::TouchScreenTypesFactory::getInstance]
        set configuration [[$activity getResources] getConfiguration]
        set touchScreen [$configuration jget touchscreen]
        if {[expr {$touchScreen == [::Configuration::staticGet_TOUCHSCREEN_FINGER]}]} {
            $touchScreenFactory setTouchScreenType [$touchScreenTypesFactory jget FINGER]
            if {[expr {![$touchScreenFactory isTouch]}]} {
                ::PreLogUtil::put "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" [self] [$commonStrings jget PROCESS]
                $touchScreenFactory setTouch true
            }
        } elseif {[expr {$touchScreen == [::Configuration::staticGet_TOUCHSCREEN_STYLUS]}]} {
            $touchScreenFactory setTouchScreenType [$touchScreenTypesFactory jget STYLUS]
            if {[expr {![$touchScreenFactory isTouch]}]} {
                ::PreLogUtil::put "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" [self] [$commonStrings jget PROCESS]
                $touchScreenFactory setTouch true
            }
        } elseif {[expr {$touchScreen == [::Configuration::staticGet_TOUCHSCREEN_NOTOUCH]}]} {
            $touchScreenFactory setTouchScreenType [$touchScreenTypesFactory jget NOTOUCH]
        } elseif {[expr {$touchScreen == [::Configuration::staticGet_TOUCHSCREEN_UNDEFINED]}]} {
            $touchScreenFactory setTouchScreenType [$touchScreenTypesFactory jget UNDEFINED]
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchScreenTypeFactory} ::TouchScreenTypeFactory

namespace eval ::TouchScreenTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TouchScreenTypeFactory new]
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
        return [::TouchScreenTypeFactory::staticGet_instance]
    }
}


