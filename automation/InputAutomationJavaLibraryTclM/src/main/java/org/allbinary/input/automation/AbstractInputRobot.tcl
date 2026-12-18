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
# package org.allbinary.input.automation

if {[info object isa class ::AbstractInputRobot]} {
    oo::define ::AbstractInputRobot superclass ::JObject
} else {
oo::class create ::AbstractInputRobot {
    superclass ::JObject
}
}

oo::define ::AbstractInputRobot {
    method initDefaults_AbstractInputRobot {} {
        my variable logUtil helpSet
        set logUtil {}
        set helpSet {}
    }
    method initFields_AbstractInputRobot {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {helpSet} {
        my initDefaults_AbstractInputRobot
        next
        my initFields_AbstractInputRobot
        my setHelpSet $helpSet
    }
    

    method getHelpSet {} {
        return [my jget helpSet]
    }
    
    method mouseMove {args} {
        if {[llength $args] == 1} {
            lassign $args point
        my mouseMove [$point jget x] [$point jget y]
        [my jget logUtil] putF [string cat [string cat [string cat "Moved Mouse To: x: " [jstr [$point jget x]]] " y: "] [jstr [$point jget y]]] [self] "moveMouse"
            return
        }
        if {[llength $args] == 2} {
            lassign $args x y
        ::error [jexception RuntimeException {}]
            return
        }
        return [next {*}$args]
    }
    
    method mouseMoveToTarget {args} {
        if {[llength $args] == 3} {
            lassign $args rectangle x y
        set point [::PointHelper::getCenterPoint $rectangle]
        my mouseMove [expr {[$point jget x] + $x}] [expr {[$point jget y] + $y}]
        [my jget logUtil] putF [string cat [string cat [string cat [string cat [string cat "Moved Mouse To: x: " [jstr [$point jget x]]] " y: "] [jstr [$point jget y]]] " in the middle of: "] [jstr $rectangle]] [self] "moveMouseToTarget"
            return
        }
        if {[llength $args] == 1} {
            lassign $args rectangle
        my mouseMoveToTarget $rectangle 0 0
            return
        }
        return [next {*}$args]
    }
    
    
    

    method setHelpSet {helpSet} {
        my jset helpSet $helpSet
    }
}
jregisterclass {org.allbinary.input.automation.AbstractInputRobot} ::AbstractInputRobot

namespace eval ::AbstractInputRobot {
}


