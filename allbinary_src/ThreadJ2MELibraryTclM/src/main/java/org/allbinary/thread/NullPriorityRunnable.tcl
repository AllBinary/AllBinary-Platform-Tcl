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
# package org.allbinary.thread

if {[info object isa class ::NullPriorityRunnable]} {
    oo::define ::NullPriorityRunnable superclass ::JObject
} else {
oo::class create ::NullPriorityRunnable {
    superclass ::JObject
}
}

oo::define ::NullPriorityRunnable {
    method initDefaults_NullPriorityRunnable {} {
    }
    method initFields_NullPriorityRunnable {} {
        return
    }

    constructor {} {
        my initDefaults_NullPriorityRunnable
        next
        my initFields_NullPriorityRunnable
    }
    

    method getPriority {} {
        return 0
    }
    

    method isDone {} {
        return true
    }
    

    method reset {} {
    }
    

    method run {} {
    }
}
jregisterclass {org.allbinary.thread.NullPriorityRunnable} ::NullPriorityRunnable {::PriorityRunnable}

namespace eval ::NullPriorityRunnable {
}


