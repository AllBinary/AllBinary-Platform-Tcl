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
# package org.allbinary.android.api5
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ActivityFractureUtilAPI1}

if {[info object isa class ::ActivityFractureUtilAPI5]} {
    oo::define ::ActivityFractureUtilAPI5 superclass ::ActivityFractureUtilAPI1
} else {
oo::class create ::ActivityFractureUtilAPI5 {
    superclass ::ActivityFractureUtilAPI1
}
}

oo::define ::ActivityFractureUtilAPI5 {
    method initDefaults_ActivityFractureUtilAPI5 {} {
        my variable FEATURE_TOUCHSCREEN_MULTITOUCH FEATURE_TOUCHSCREEN FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT
        set FEATURE_TOUCHSCREEN_MULTITOUCH {}
        set FEATURE_TOUCHSCREEN {}
        set FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT {}
    }
    method initFields_ActivityFractureUtilAPI5 {} {
        my jset FEATURE_TOUCHSCREEN_MULTITOUCH "android.hardware.touchscreen.multitouch"
        my jset FEATURE_TOUCHSCREEN "android.hardware.touchscreen"
        my jset FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT "android.hardware.touchscreen.multitouch.distinct"
        return
    }

    constructor {} {
        my initDefaults_ActivityFractureUtilAPI5
        next
        my initFields_ActivityFractureUtilAPI5
    }
    
    

    method process {activity} {
        set touchScreenFactory [::TouchScreenFactory::getInstance]
        set touchScreenTypeFactory [::TouchScreenTypeFactory::getInstance]
        $touchScreenFactory setTouch [my isTouch $activity]
        $touchScreenFactory setMultiTouch [my isMultiTouch $activity]
        $touchScreenFactory setMultiTouchDistinct [my isMultiTouchDistinct $activity]
        $touchScreenTypeFactory update $activity
        set commonStrings [::CommonStrings::getInstance]
        ::PreLogUtil::put [jstr $touchScreenFactory] [self] [$commonStrings jget PROCESS]
    }
    
    method isTouch {args} {
        if {[llength $args] == 1} {
            lassign $args activity
        return [my isFeature $activity [my jget FEATURE_TOUCHSCREEN]]
            return
        }
        return [next {*}$args]
    }
    
    method isMultiTouch {args} {
        if {[llength $args] == 1} {
            lassign $args activity
        return [my isFeature $activity [my jget FEATURE_TOUCHSCREEN_MULTITOUCH]]
            return
        }
        return [next {*}$args]
    }
    
    method isMultiTouchDistinct {args} {
        if {[llength $args] == 1} {
            lassign $args activity
        return [my isFeature $activity [my jget FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT]]
            return
        }
        return [next {*}$args]
    }
    

    method isFeature {activity property} {
        return [[$activity getPackageManager] hasSystemFeature $property]
    }
}
jregisterclass {org.allbinary.android.api5.ActivityFractureUtilAPI5} ::ActivityFractureUtilAPI5

namespace eval ::ActivityFractureUtilAPI5 {
    variable instance5Value {}
    variable instance5Set 0
    proc staticGet_instance5 {} {
        variable instance5Value
        variable instance5Set
        if {!$instance5Set} {
            set instance5Set 1
            set instance5Value [::ActivityFractureUtilAPI5 new]
        }
        return $instance5Value
    }
    proc staticSet_instance5 {value} {
        variable instance5Value
        variable instance5Set
        set instance5Set 1
        set instance5Value $value
    }
    proc getInstance {} {
        return [::ActivityFractureUtilAPI5::staticGet_instance5]
    }
}


