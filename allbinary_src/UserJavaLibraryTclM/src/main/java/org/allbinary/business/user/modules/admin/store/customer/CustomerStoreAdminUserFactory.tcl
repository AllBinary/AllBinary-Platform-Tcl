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
# package org.allbinary.business.user.modules.admin.store.customer

if {[info object isa class ::CustomerStoreAdminUserFactory]} {
    oo::define ::CustomerStoreAdminUserFactory superclass ::JObject
} else {
oo::class create ::CustomerStoreAdminUserFactory {
    superclass ::JObject
}
}

oo::define ::CustomerStoreAdminUserFactory {
    method initDefaults_CustomerStoreAdminUserFactory {} {
    }
    method initFields_CustomerStoreAdminUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::CustomerStoreAdminUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::CustomerStoreAdminUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory} ::CustomerStoreAdminUserFactory {::UserFactoryInterface}

namespace eval ::CustomerStoreAdminUserFactory {
}


