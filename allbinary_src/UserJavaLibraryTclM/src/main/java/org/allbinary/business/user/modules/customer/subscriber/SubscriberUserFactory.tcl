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
# package org.allbinary.business.user.modules.customer.subscriber

if {[info object isa class ::SubscriberUserFactory]} {
    oo::define ::SubscriberUserFactory superclass ::JObject
} else {
oo::class create ::SubscriberUserFactory {
    superclass ::JObject
}
}

oo::define ::SubscriberUserFactory {
    method initDefaults_SubscriberUserFactory {} {
    }
    method initFields_SubscriberUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::SubscriberUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::SubscriberUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory} ::SubscriberUserFactory {::UserFactoryInterface}

namespace eval ::SubscriberUserFactory {
}


