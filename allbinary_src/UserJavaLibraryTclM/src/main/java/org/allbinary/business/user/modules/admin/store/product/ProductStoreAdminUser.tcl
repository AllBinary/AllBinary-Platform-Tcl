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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::User}

if {[info object isa class ::ProductStoreAdminUser]} {
    oo::define ::ProductStoreAdminUser superclass ::User
} else {
oo::class create ::ProductStoreAdminUser {
    superclass ::User
}
}

oo::define ::ProductStoreAdminUser {
    method initDefaults_ProductStoreAdminUser {} {
    }
    method initFields_ProductStoreAdminUser {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ProductStoreAdminUser_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_ProductStoreAdminUser_2 {*}$jctorArgs]
                next $userHashMap
                break
            }
            ::error "No matching ProductStoreAdminUser constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ProductStoreAdminUser_1 {} {
        
    }
    
    method jctor_ProductStoreAdminUser_2 {userHashMap} {
        
    }
    

    method validateSession {weblisketSession} {
        my [jsupermethod [self class] validateSession] $weblisketSession
        my updateSession $weblisketSession
    }
    

    method updateSession {weblisketSession} {
        $weblisketSession setStoreName [my getPermissions]
    }
}
jregisterclass {org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUser} ::ProductStoreAdminUser

namespace eval ::ProductStoreAdminUser {
}


