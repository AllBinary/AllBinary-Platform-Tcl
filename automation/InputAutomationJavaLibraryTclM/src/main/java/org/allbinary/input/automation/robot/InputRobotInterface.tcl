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

if {[info object isa class ::InputRobotInterface]} {
    oo::define ::InputRobotInterface superclass ::JObject
} else {
oo::class create ::InputRobotInterface {
    superclass ::JObject
}
}

oo::define ::InputRobotInterface {
    method initDefaults_InputRobotInterface {} {
    }
    method initFields_InputRobotInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getHelpSet {} {
        ::error [jexception AbstractMethodError getHelpSet]
    }
    

    method createScreenCapture {screenRect} {
        ::error [jexception AbstractMethodError createScreenCapture]
    }
    

    method delay {ms} {
        ::error [jexception AbstractMethodError delay]
    }
    

    method getAutoDelay {} {
        ::error [jexception AbstractMethodError getAutoDelay]
    }
    

    method getPixelColor {x y} {
        ::error [jexception AbstractMethodError getPixelColor]
    }
    

    method isAutoWaitForIdle {} {
        ::error [jexception AbstractMethodError isAutoWaitForIdle]
    }
    

    method keyPress {keycode} {
        ::error [jexception AbstractMethodError keyPress]
    }
    

    method keyRelease {keycode} {
        ::error [jexception AbstractMethodError keyRelease]
    }
    

    method getMousePoint {} {
        ::error [jexception AbstractMethodError getMousePoint]
    }
    
    method mouseMove {args} {
        if {[llength $args] == 2} {
            lassign $args x y
        ::error [jexception AbstractMethodError mouseMove]
            return
        }
        if {[llength $args] == 1} {
            lassign $args point
        ::error [jexception AbstractMethodError mouseMove]
            return
        }
        return [next {*}$args]
    }
    

    method mousePress {buttons} {
        ::error [jexception AbstractMethodError mousePress]
    }
    

    method mouseRelease {buttons} {
        ::error [jexception AbstractMethodError mouseRelease]
    }
    

    method mouseWheel {wheelAmt} {
        ::error [jexception AbstractMethodError mouseWheel]
    }
    

    method setAutoDelay {ms} {
        ::error [jexception AbstractMethodError setAutoDelay]
    }
    

    method setAutoWaitForIdle {isOn} {
        ::error [jexception AbstractMethodError setAutoWaitForIdle]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
    

    method waitForIdle {} {
        ::error [jexception AbstractMethodError waitForIdle]
    }
    
    
    method mouseMoveToTarget {args} {
        if {[llength $args] == 1} {
            lassign $args rectangle
        ::error [jexception AbstractMethodError mouseMoveToTarget]
            return
        }
        if {[llength $args] == 3} {
            lassign $args rectangle x y
        ::error [jexception AbstractMethodError mouseMoveToTarget]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.input.automation.robot.InputRobotInterface} ::InputRobotInterface

namespace eval ::InputRobotInterface {
}


