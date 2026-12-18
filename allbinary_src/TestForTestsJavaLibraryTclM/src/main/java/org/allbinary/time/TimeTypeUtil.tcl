# Generated Code Do Not Modify
# package org.allbinary.time

if {[info object isa class ::TimeTypeUtil]} {
    oo::define ::TimeTypeUtil superclass ::JObject
} else {
oo::class create ::TimeTypeUtil {
    superclass ::JObject
}
}

oo::define ::TimeTypeUtil {
    method initDefaults_TimeTypeUtil {} {
        my variable NIGHT DAY
        set NIGHT {}
        set DAY {}
    }
    method initFields_TimeTypeUtil {} {
        my jset NIGHT "Night"
        my jset DAY "Day"
        return
    }

    constructor {} {
        my initDefaults_TimeTypeUtil
        next
        my initFields_TimeTypeUtil
    }
    
    
    method isNight {args} {
        if {[llength $args] == 0} {
        set hoursOfDay [my getHourOfDay]
        return [expr {[expr {$hoursOfDay < 6}] || [expr {$hoursOfDay > 18}]}]
            return
        }
        if {[llength $args] == 1} {
            lassign $args timeInMillis
        set hoursOfDay [my getHourOfDay $timeInMillis]
        return [expr {[expr {$hoursOfDay < 6}] || [expr {$hoursOfDay > 18}]}]
            return
        }
        return [next {*}$args]
    }
    
    method getHourOfDay {args} {
        if {[llength $args] == 0} {
        set calendar [::Calendar::getInstance]
        return [$calendar get [::Calendar::staticGet_HOUR_OF_DAY]]
            return
        }
        if {[llength $args] == 1} {
            lassign $args timeInMillis
        set calendar [::Calendar::getInstance]
        $calendar setTimeInMillis $timeInMillis
        return [$calendar get [::Calendar::staticGet_HOUR_OF_DAY]]
            return
        }
        return [next {*}$args]
    }
    
    method getNightOrDay {args} {
        if {[llength $args] == 0} {
        return [expr {[my isNight] ? [my jget NIGHT] : [my jget DAY]}]
            return
        }
        if {[llength $args] == 1} {
            lassign $args timeInMillis
        return [expr {[my isNight $timeInMillis] ? [my jget NIGHT] : [my jget DAY]}]
            return
        }
        return [next {*}$args]
    }
    
    
    
}
jregisterclass {org.allbinary.time.TimeTypeUtil} ::TimeTypeUtil

namespace eval ::TimeTypeUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TimeTypeUtil new]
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
        return [::TimeTypeUtil::staticGet_instance]
    }
}


