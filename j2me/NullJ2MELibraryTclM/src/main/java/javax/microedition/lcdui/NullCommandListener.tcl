# Generated Code Do Not Modify
# package javax.microedition.lcdui

if {[info object isa class ::NullCommandListener]} {
    oo::define ::NullCommandListener superclass ::JObject
} else {
oo::class create ::NullCommandListener {
    superclass ::JObject
}
}

oo::define ::NullCommandListener {
    method initDefaults_NullCommandListener {} {
    }
    method initFields_NullCommandListener {} {
        return
    }

    constructor {} {
        my initDefaults_NullCommandListener
        next
        my initFields_NullCommandListener
    }
    

    method commandAction {c d} {
    }
}
jregisterclass {javax.microedition.lcdui.NullCommandListener} ::NullCommandListener {::CommandListener}

namespace eval ::NullCommandListener {
    variable NULL_COMMAND_LISTENERValue {}
    variable NULL_COMMAND_LISTENERSet 0
    proc staticGet_NULL_COMMAND_LISTENER {} {
        variable NULL_COMMAND_LISTENERValue
        variable NULL_COMMAND_LISTENERSet
        if {!$NULL_COMMAND_LISTENERSet} {
            set NULL_COMMAND_LISTENERSet 1
            set NULL_COMMAND_LISTENERValue [::NullCommandListener new]
        }
        return $NULL_COMMAND_LISTENERValue
    }
    proc staticSet_NULL_COMMAND_LISTENER {value} {
        variable NULL_COMMAND_LISTENERValue
        variable NULL_COMMAND_LISTENERSet
        set NULL_COMMAND_LISTENERSet 1
        set NULL_COMMAND_LISTENERValue $value
    }
}


