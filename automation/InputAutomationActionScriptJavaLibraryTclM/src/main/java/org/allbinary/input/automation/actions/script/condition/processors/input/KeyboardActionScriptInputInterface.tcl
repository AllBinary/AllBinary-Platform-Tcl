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
# package org.allbinary.input.automation.actions.script.condition.processors.input

if {[info object isa class ::KeyboardActionScriptInputInterface]} {
    oo::define ::KeyboardActionScriptInputInterface superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputInterface {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputInterface {
    method initDefaults_KeyboardActionScriptInputInterface {} {
    }
    method initFields_KeyboardActionScriptInputInterface {} {
        return
    }
    

    method getDelayBetweenKeys {} {
        ::error [jexception AbstractMethodError getDelayBetweenKeys]
    }
    

    method getKeyArray {} {
        ::error [jexception AbstractMethodError getKeyArray]
    }
    

    method isPress {} {
        ::error [jexception AbstractMethodError isPress]
    }
    

    method isRelease {} {
        ::error [jexception AbstractMethodError isRelease]
    }
    

    method isNormal {} {
        ::error [jexception AbstractMethodError isNormal]
    }
    

    method setPress {press} {
        ::error [jexception AbstractMethodError setPress]
    }
    

    method setRelease {release} {
        ::error [jexception AbstractMethodError setRelease]
    }
    

    method setNormal {} {
        ::error [jexception AbstractMethodError setNormal]
    }
    
    method getText {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError getText]
            return
        }
        return [next {*}$args]
    }
    

    method setText {text} {
        ::error [jexception AbstractMethodError setText]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface} ::KeyboardActionScriptInputInterface {::ProfileActionScriptInputInterface}

namespace eval ::KeyboardActionScriptInputInterface {
}


