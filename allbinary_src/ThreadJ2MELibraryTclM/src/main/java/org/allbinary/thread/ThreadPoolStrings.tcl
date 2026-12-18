# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.thread

if {[info object isa class ::ThreadPoolStrings]} {
    oo::define ::ThreadPoolStrings superclass ::JObject
} else {
oo::class create ::ThreadPoolStrings {
    superclass ::JObject
}
}

oo::define ::ThreadPoolStrings {
    method initDefaults_ThreadPoolStrings {} {
        my variable ADD_TASK START_TASK COMPLETE_TASK
        set ADD_TASK {}
        set START_TASK {}
        set COMPLETE_TASK {}
    }
    method initFields_ThreadPoolStrings {} {
        my jset ADD_TASK "addTask"
        my jset START_TASK "Started Task: "
        my jset COMPLETE_TASK "Completed Task: "
        return
    }

    constructor {} {
        my initDefaults_ThreadPoolStrings
        next
        my initFields_ThreadPoolStrings
    }
    
}
jregisterclass {org.allbinary.thread.ThreadPoolStrings} ::ThreadPoolStrings

namespace eval ::ThreadPoolStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ThreadPoolStrings new]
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
        return [::ThreadPoolStrings::staticGet_instance]
    }
}


