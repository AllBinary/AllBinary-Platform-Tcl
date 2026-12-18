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
# package org.allbinary.logic.communication.smtp.queue

if {[info object isa class ::FileEmailQueue]} {
    oo::define ::FileEmailQueue superclass ::JObject
} else {
oo::class create ::FileEmailQueue {
    superclass ::JObject
}
}

oo::define ::FileEmailQueue {
    method initDefaults_FileEmailQueue {} {
        my variable domDocumentQueueInterface
        set domDocumentQueueInterface {}
    }
    method initFields_FileEmailQueue {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_FileEmailQueue
        next
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.queue.FileEmailQueue} ::FileEmailQueue

namespace eval ::FileEmailQueue {
}


