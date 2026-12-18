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

if {[info object isa class ::EmailQueueInterface]} {
    oo::define ::EmailQueueInterface superclass ::JObject
} else {
oo::class create ::EmailQueueInterface {
    superclass ::JObject
}
}

oo::define ::EmailQueueInterface {
    method initDefaults_EmailQueueInterface {} {
    }
    method initFields_EmailQueueInterface {} {
        return
    }
    

    method offer {emailInterface} {
        ::error [jexception AbstractMethodError offer]
    }
    

    method remove {} {
        ::error [jexception AbstractMethodError remove]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.queue.EmailQueueInterface} ::EmailQueueInterface

namespace eval ::EmailQueueInterface {
}


