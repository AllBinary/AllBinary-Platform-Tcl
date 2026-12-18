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
# package org.allbinary.midlet

if {[info object isa class ::MidletStrings]} {
    oo::define ::MidletStrings superclass ::JObject
} else {
oo::class create ::MidletStrings {
    superclass ::JObject
}
}

oo::define ::MidletStrings {
    method initDefaults_MidletStrings {} {
        my variable COMMAND_ACTION
        set COMMAND_ACTION {}
    }
    method initFields_MidletStrings {} {
        my jset COMMAND_ACTION "commandAction"
        return
    }

    constructor {} {
        my initDefaults_MidletStrings
        next
        my initFields_MidletStrings
    }
    
}
jregisterclass {org.allbinary.midlet.MidletStrings} ::MidletStrings

namespace eval ::MidletStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MidletStrings new]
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
        return [::MidletStrings::staticGet_instance]
    }
}


