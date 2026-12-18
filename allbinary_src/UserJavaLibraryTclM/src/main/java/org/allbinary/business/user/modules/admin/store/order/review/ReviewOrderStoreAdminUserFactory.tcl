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
# package org.allbinary.business.user.modules.admin.store.order.review

if {[info object isa class ::ReviewOrderStoreAdminUserFactory]} {
    oo::define ::ReviewOrderStoreAdminUserFactory superclass ::JObject
} else {
oo::class create ::ReviewOrderStoreAdminUserFactory {
    superclass ::JObject
}
}

oo::define ::ReviewOrderStoreAdminUserFactory {
    method initDefaults_ReviewOrderStoreAdminUserFactory {} {
    }
    method initFields_ReviewOrderStoreAdminUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::ReviewOrderStoreAdminUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::ReviewOrderStoreAdminUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory} ::ReviewOrderStoreAdminUserFactory {::UserFactoryInterface}

namespace eval ::ReviewOrderStoreAdminUserFactory {
}


