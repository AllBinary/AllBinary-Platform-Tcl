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

if {[info object isa class ::InputRobot]} {
    oo::define ::InputRobot superclass ::JObject
} else {
oo::class create ::InputRobot {
    superclass ::JObject
}
}

oo::define ::InputRobot {
    method initDefaults_InputRobot {} {
        my variable logUtil robot
        set logUtil {}
        set robot {}
    }
    method initFields_InputRobot {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {graphicsDevice} {
        my initDefaults_InputRobot
        next
        my initFields_InputRobot
        my jset robot [::Robot new $graphicsDevice]
    }
    

    method getName {} {
        return [::InputRobot::staticGet_NAME]
    }
    

    method getHelpSet {} {
        return {}
    }
    

    method getMousePoint {} {
        set point [[::MouseInfo::getPointerInfo] getLocation]
        return $point
    }
    
    method mouseMoveToTarget {args} {
        if {[llength $args] == 3} {
            lassign $args rectangle x y
        set point [::PointHelper::getCenterPoint $rectangle]
        [my jget robot] mouseMove [expr {[$point jget x] + $x}] [expr {[$point jget y] + $y}]
        set message [jstr [[[[[[[::StringMaker new] append "Moved Mouse To: x: "] appendint [$point jget x]] append " y: "] appendint [$point jget y]] append " in the middle of: "] append [[::StringUtil::getInstance] toString1 $rectangle]]]
        [my jget logUtil] putF $message [self] "moveMouseToTarget"
            return
        }
        if {[llength $args] == 1} {
            lassign $args rectangle
        my mouseMoveToTarget $rectangle 0 0
            return
        }
        return [next {*}$args]
    }
    
    method mouseMove {args} {
        if {[llength $args] == 1} {
            lassign $args point
        my mouseMove [$point jget x] [$point jget y]
            return
        }
        if {[llength $args] == 2 && [joverload $args {INT INT}]} {
            lassign $args x y
        [my jget robot] mouseMove $x $y
        set message [jstr [[[[[::StringMaker new] append "Moved Mouse To: x: "] appendint $x] append " y: "] appendint $y]]
        [my jget logUtil] putF $message [self] "moveMouse"
            return
        }
        if {[llength $args] == 2 && [joverload $args {Integer Integer}]} {
            lassign $args x y
        [my jget robot] mouseMove $x $y
            return
        }
        return [next {*}$args]
    }
    
    
    

    method createScreenCapture {screenRect} {
        return [[my jget robot] createScreenCapture $screenRect]
    }
    

    method delay {ms} {
        [my jget robot] delay $ms
    }
    

    method getAutoDelay {} {
        return [[my jget robot] getAutoDelay]
    }
    

    method getPixelColor {x y} {
        return [[my jget robot] getPixelColor $x $y]
    }
    

    method isAutoWaitForIdle {} {
        return [[my jget robot] isAutoWaitForIdle]
    }
    

    method keyPress {keycode} {
        [my jget robot] keyPress $keycode
    }
    

    method keyRelease {keycode} {
        [my jget robot] keyRelease $keycode
    }
    
    

    method mousePress {buttons} {
        [my jget robot] mousePress $buttons
    }
    

    method mouseRelease {buttons} {
        [my jget robot] mouseRelease $buttons
    }
    

    method mouseWheel {wheelAmt} {
        [my jget robot] mouseWheel $wheelAmt
    }
    

    method setAutoDelay {ms} {
        [my jget robot] setAutoDelay $ms
    }
    

    method setAutoWaitForIdle {isOn} {
        [my jget robot] setAutoWaitForIdle $isOn
    }
    

    method toString {} {
        return [jstr [my jget robot]]
    }
    

    method waitForIdle {} {
        [my jget robot] waitForIdle
    }
    

    method on {} {
    }
    

    method off {} {
    }
}
jregisterclass {org.allbinary.input.automation.robot.InputRobot} ::InputRobot {::InputRobotInterface}

namespace eval ::InputRobot {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Java Robot"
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


