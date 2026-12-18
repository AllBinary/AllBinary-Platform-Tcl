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
# package org.allbinary.business.user.subscription

if {[info object isa class ::Subscription]} {
    oo::define ::Subscription superclass ::JObject
} else {
oo::class create ::Subscription {
    superclass ::JObject
}
}

oo::define ::Subscription {
    method initDefaults_Subscription {} {
    }
    method initFields_Subscription {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method isSubscribed {} {
        return true
    }
}
jregisterclass {org.allbinary.business.user.subscription.Subscription} ::Subscription

namespace eval ::Subscription {
}


