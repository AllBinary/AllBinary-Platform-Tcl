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

if {[info object isa class ::EmailQueueFactory]} {
    oo::define ::EmailQueueFactory superclass ::JObject
} else {
oo::class create ::EmailQueueFactory {
    superclass ::JObject
}
}

oo::define ::EmailQueueFactory {
    method initDefaults_EmailQueueFactory {} {
    }
    method initFields_EmailQueueFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.communication.smtp.queue.EmailQueueFactory} ::EmailQueueFactory

namespace eval ::EmailQueueFactory {
    variable emailQueueInterfaceValue {}
    variable emailQueueInterfaceSet 0
    proc staticGet_emailQueueInterface {} {
        variable emailQueueInterfaceValue
        variable emailQueueInterfaceSet
        if {!$emailQueueInterfaceSet} {
            set emailQueueInterfaceSet 1
            set emailQueueInterfaceValue [::BasicEmailQueue::getInstance]
        }
        return $emailQueueInterfaceValue
    }
    proc staticSet_emailQueueInterface {value} {
        variable emailQueueInterfaceValue
        variable emailQueueInterfaceSet
        set emailQueueInterfaceSet 1
        set emailQueueInterfaceValue $value
    }
    proc getInstance {} {
        return [::EmailQueueFactory::staticGet_emailQueueInterface]
    }
}


