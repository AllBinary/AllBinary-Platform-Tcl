# Generated Code Do Not Modify
# package javax.microedition.lcdui
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Canvas}

if {[info object isa class ::NullCanvas]} {
    oo::define ::NullCanvas superclass ::Canvas
} else {
oo::class create ::NullCanvas {
    superclass ::Canvas
}
}

oo::define ::NullCanvas {
    method initDefaults_NullCanvas {} {
    }
    method initFields_NullCanvas {} {
        return
    }
    
    constructor {} {
        my initDefaults_NullCanvas
        next
        my initFields_NullCanvas
    }
    

    method setFullScreenMode {mode} {
    }
    
    method sizeChanged {args} {
        if {[llength $args] == 2} {
            lassign $args w h
            return
        }
        return [next {*}$args]
    }
    

    method getCommandStack {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isCommand {command} {
        ::error [jexception RuntimeException {}]
    }
    

    method addCommand {command} {
    }
    

    method removeCommand {command} {
    }
    

    method removeAllCommands {} {
    }
    

    method setCommandListener {l} {
    }
    

    method getCustomCommandListener {} {
        ::error [jexception RuntimeException {}]
    }
    

    method isPaused {} {
        ::error [jexception RuntimeException {}]
    }
    

    method removePauseCommand {} {
    }
    

    method pause {} {
    }
    

    method unPause {} {
    }
    

    method process {} {
    }
    

    method paint {graphics} {
    }
    

    method destroy {} {
    }
    

    method setPaused {isPaused} {
        ::error [jexception RuntimeException {}]
    }
    

    method pointerDragged {x y} {
    }
    

    method pointerPressed {x y} {
    }
    

    method pointerReleased {x y} {
    }
}
jregisterclass {javax.microedition.lcdui.NullCanvas} ::NullCanvas

namespace eval ::NullCanvas {
    variable NULL_CANVASValue {}
    variable NULL_CANVASSet 0
    proc staticGet_NULL_CANVAS {} {
        variable NULL_CANVASValue
        variable NULL_CANVASSet
        if {!$NULL_CANVASSet} {
            set NULL_CANVASSet 1
            set NULL_CANVASValue [::NullCanvas new]
        }
        return $NULL_CANVASValue
    }
    proc staticSet_NULL_CANVAS {value} {
        variable NULL_CANVASValue
        variable NULL_CANVASSet
        set NULL_CANVASSet 1
        set NULL_CANVASValue $value
    }
}


