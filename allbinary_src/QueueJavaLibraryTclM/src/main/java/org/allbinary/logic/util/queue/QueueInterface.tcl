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
# package org.allbinary.logic.util.queue

if {[info object isa class ::QueueInterface]} {
    oo::define ::QueueInterface superclass ::JObject
} else {
oo::class create ::QueueInterface {
    superclass ::JObject
}
}

oo::define ::QueueInterface {
    method initDefaults_QueueInterface {} {
    }
    method initFields_QueueInterface {} {
        return
    }
    

    method offer {anyType} {
        ::error [jexception AbstractMethodError offer]
    }
    
    method remove {args} {
        if {[llength $args] == 1} {
            lassign $args anyType
        ::error [jexception AbstractMethodError remove]
            return
        }
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError remove]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.util.queue.QueueInterface} ::QueueInterface

namespace eval ::QueueInterface {
}


