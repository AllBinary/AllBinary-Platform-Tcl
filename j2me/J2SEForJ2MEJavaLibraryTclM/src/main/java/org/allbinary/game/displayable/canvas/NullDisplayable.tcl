# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Canvas}

#J2SEForJ2ME
if {[info object isa class ::NullDisplayable]} {
    oo::define ::NullDisplayable superclass ::Canvas
} else {
oo::class create ::NullDisplayable {
    superclass ::Canvas
}
}

oo::define ::NullDisplayable {
    method initDefaults_NullDisplayable {} {
        my variable baseGameStatistics
        set baseGameStatistics {}
    }
    method initFields_NullDisplayable {} {
        my jset baseGameStatistics [::GameStatisticsFactory::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_NullDisplayable
        next
        my initFields_NullDisplayable
    }
    

    method paint {graphics} {
        [my jget baseGameStatistics] nextRefresh
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.NullDisplayable} ::NullDisplayable

namespace eval ::NullDisplayable {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NullDisplayable new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::NullDisplayable::staticGet_SINGLETON]
    }
}


