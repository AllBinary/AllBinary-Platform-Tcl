# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.health

if {[info object isa class ::NullHealthListener]} {
    oo::define ::NullHealthListener superclass ::JObject
} else {
oo::class create ::NullHealthListener {
    superclass ::JObject
}
}

oo::define ::NullHealthListener {
    method initDefaults_NullHealthListener {} {
    }
    method initFields_NullHealthListener {} {
        return
    }

    constructor {} {
        my initDefaults_NullHealthListener
        next
        my initFields_NullHealthListener
    }
    

    method onHealthChange {} {
    }
}
jregisterclass {org.allbinary.game.health.NullHealthListener} ::NullHealthListener {::HealthListenerInterface}

namespace eval ::NullHealthListener {
    variable NULL_HEALTH_LISTENERValue {}
    variable NULL_HEALTH_LISTENERSet 0
    proc staticGet_NULL_HEALTH_LISTENER {} {
        variable NULL_HEALTH_LISTENERValue
        variable NULL_HEALTH_LISTENERSet
        if {!$NULL_HEALTH_LISTENERSet} {
            set NULL_HEALTH_LISTENERSet 1
            set NULL_HEALTH_LISTENERValue [::NullHealthListener new]
        }
        return $NULL_HEALTH_LISTENERValue
    }
    proc staticSet_NULL_HEALTH_LISTENER {value} {
        variable NULL_HEALTH_LISTENERValue
        variable NULL_HEALTH_LISTENERSet
        set NULL_HEALTH_LISTENERSet 1
        set NULL_HEALTH_LISTENERValue $value
    }
}


