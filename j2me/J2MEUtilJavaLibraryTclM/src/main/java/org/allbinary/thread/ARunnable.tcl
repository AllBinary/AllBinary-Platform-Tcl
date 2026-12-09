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

if {[info object isa class ::ARunnable]} {
    oo::define ::ARunnable superclass ::JObject
} else {
oo::class create ::ARunnable {
    superclass ::JObject
}
}

oo::define ::ARunnable {
    method initDefaults_ARunnable {} {
    }
    method initFields_ARunnable {} {
        return
    }

    constructor {} {
        my initDefaults_ARunnable
        next
        my initFields_ARunnable
    }
    

    method run {} {
    }
}
jregisterclass {org.allbinary.thread.ARunnable} ::ARunnable {::Runnable}

namespace eval ::ARunnable {
}


