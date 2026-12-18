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
# package org.allbinary.business.user.modules.admin.store.product

if {[info object isa class ::ProductStoreAdminUserFactory]} {
    oo::define ::ProductStoreAdminUserFactory superclass ::JObject
} else {
oo::class create ::ProductStoreAdminUserFactory {
    superclass ::JObject
}
}

oo::define ::ProductStoreAdminUserFactory {
    method initDefaults_ProductStoreAdminUserFactory {} {
    }
    method initFields_ProductStoreAdminUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::ProductStoreAdminUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::ProductStoreAdminUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory} ::ProductStoreAdminUserFactory {::UserFactoryInterface}

namespace eval ::ProductStoreAdminUserFactory {
}


