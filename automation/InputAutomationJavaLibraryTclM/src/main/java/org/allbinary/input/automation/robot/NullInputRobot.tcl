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
# package org.allbinary.input.automation.robot
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractInputRobot}

if {[info object isa class ::NullInputRobot]} {
    oo::define ::NullInputRobot superclass ::AbstractInputRobot
} else {
oo::class create ::NullInputRobot {
    superclass ::AbstractInputRobot
}
}

oo::define ::NullInputRobot {
    method initDefaults_NullInputRobot {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NullInputRobot {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_NullInputRobot
        next {}
        my initFields_NullInputRobot
    }
    

    method getName {} {
        return [::NullInputRobot::staticGet_NAME]
    }
    

    method getHelpSet {} {
        return {}
    }
    

    method getMousePoint {} {
        return [::PointFactory::getInstance 0 0]
    }
    

    method keyPress {keycode} {
        [my jget logUtil] putF [string cat "KeyCode: " [jstr $keycode]] [self] "keyPress"
    }
    

    method keyRelease {keycode} {
        [my jget logUtil] putF [string cat "KeyCode: " [jstr $keycode]] [self] "keyRelease"
    }
    
    method mouseMove {args} {
        if {[llength $args] == 2} {
            lassign $args x y
        [my jget logUtil] putF [string cat [string cat [string cat "X: " [jstr $x]] " Y: "] [jstr $y]] [self] "mouseMove"
            return
        }
        if {[llength $args] == 1} {
            lassign $args point
        my [jsupermethod [self class] mouseMove] $point
            return
        }
        return [next {*}$args]
    }
    

    method mousePress {buttons} {
        [my jget logUtil] putF [string cat "Buttons: " [jstr $buttons]] [self] "mousePress"
    }
    

    method mouseRelease {buttons} {
        [my jget logUtil] putF [string cat "Buttons: " [jstr $buttons]] [self] "mouseRelease"
    }
    

    method createScreenCapture {screenRect} {
        return {}
    }
    

    method delay {ms} {
    }
    

    method getAutoDelay {} {
        return [expr {-1}]
    }
    

    method getPixelColor {x y} {
        return {}
    }
    

    method isAutoWaitForIdle {} {
        return false
    }
    

    method mouseWheel {wheelAmt} {
    }
    

    method setAutoDelay {ms} {
    }
    

    method setAutoWaitForIdle {isOn} {
    }
    

    method toString {} {
        return "DirectXWindowsInputRobot"
    }
    

    method waitForIdle {} {
    }
    
    
    method mouseMoveToTarget {args} {
        if {[llength $args] == 1} {
            lassign $args rectangle
        my [jsupermethod [self class] mouseMoveToTarget] $rectangle
            return
        }
        if {[llength $args] == 3} {
            lassign $args rectangle x y
        my [jsupermethod [self class] mouseMoveToTarget] $rectangle $x $y
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.input.automation.robot.NullInputRobot} ::NullInputRobot {::InputRobotInterface}

namespace eval ::NullInputRobot {
    variable LIBRARY_NAMEValue {}
    variable LIBRARY_NAMESet 0
    proc staticGet_LIBRARY_NAME {} {
        variable LIBRARY_NAMEValue
        variable LIBRARY_NAMESet
        if {!$LIBRARY_NAMESet} {
            set LIBRARY_NAMESet 1
            set LIBRARY_NAMEValue "null"
        }
        return $LIBRARY_NAMEValue
    }
    proc staticSet_LIBRARY_NAME {value} {
        variable LIBRARY_NAMEValue
        variable LIBRARY_NAMESet
        set LIBRARY_NAMESet 1
        set LIBRARY_NAMEValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "NULL"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


