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
# package org.allbinary.business.user.modules.customer.affiliate

if {[info object isa class ::AffiliateUserFactory]} {
    oo::define ::AffiliateUserFactory superclass ::JObject
} else {
oo::class create ::AffiliateUserFactory {
    superclass ::JObject
}
}

oo::define ::AffiliateUserFactory {
    method initDefaults_AffiliateUserFactory {} {
    }
    method initFields_AffiliateUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::AffiliateUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::AffiliateUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.customer.affiliate.AffiliateUserFactory} ::AffiliateUserFactory {::UserFactoryInterface}

namespace eval ::AffiliateUserFactory {
}


