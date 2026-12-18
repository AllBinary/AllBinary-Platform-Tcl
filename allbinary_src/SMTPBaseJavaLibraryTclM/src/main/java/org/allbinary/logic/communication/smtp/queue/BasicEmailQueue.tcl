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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicQueue}

if {[info object isa class ::BasicEmailQueue]} {
    oo::define ::BasicEmailQueue superclass ::BasicQueue
} else {
oo::class create ::BasicEmailQueue {
    superclass ::BasicQueue
}
}

oo::define ::BasicEmailQueue {
    method initDefaults_BasicEmailQueue {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicEmailQueue {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_BasicEmailQueue
        next
        my initFields_BasicEmailQueue
    }
    
    
    method offer {args} {
        if {[llength $args] == 1 && [joverload $args {EmailInterface}]} {
            lassign $args emailInterface
        my offer $emailInterface
        my post $emailInterface
        return true
            return
        }
        return [next {*}$args]
    }
    
    method remove {args} {
        if {[llength $args] == 1} {
            lassign $args emailInterface
        my remove $emailInterface
            return
        }
        if {[llength $args] == 0} {
        return {}
            return
        }
        return [next {*}$args]
    }
    
    

    method post {emailInterface} {
        if {[my send $emailInterface]} {
            my remove $emailInterface
            my processAllUnsent
        }
    }
    

    method processAllUnsent {} {
        set size [[my jget queueVector] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set emailInterface [[my jget queueVector] get $index]
            if {[my send $emailInterface]} {
                my remove $emailInterface
                my processAllUnsent
            }
        }
    }
    

    method send {emailInterface} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF [string cat "Sending: " [$emailInterface log]] [self] "send"
            }
            ::Transport::send [$emailInterface getMimeMessage]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF [string cat "Email Send Debug: " [$emailInterface getDebugInfo]] [self] "send"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil put [string cat "Failed Email Send Debug: " [$emailInterface getDebugInfo]] [self] "send" $e
            }
            return false
        }
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.queue.BasicEmailQueue} ::BasicEmailQueue {::EmailQueueInterface}

namespace eval ::BasicEmailQueue {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicEmailQueue new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable basicEmailQueueValue {}
    variable basicEmailQueueSet 0
    proc staticGet_basicEmailQueue {} {
        variable basicEmailQueueValue
        variable basicEmailQueueSet
        if {!$basicEmailQueueSet} {
            set basicEmailQueueSet 1
            set basicEmailQueueValue {}
        }
        return $basicEmailQueueValue
    }
    proc staticSet_basicEmailQueue {value} {
        variable basicEmailQueueValue
        variable basicEmailQueueSet
        set basicEmailQueueSet 1
        set basicEmailQueueValue $value
    }
    proc getInstance {} {
        if {[expr {[::BasicEmailQueue::staticGet_basicEmailQueue] eq {}}]} {
            ::BasicEmailQueue::staticSet_basicEmailQueue [::BasicEmailQueue new]
        }
        return [::BasicEmailQueue::staticGet_basicEmailQueue]
    }
}


