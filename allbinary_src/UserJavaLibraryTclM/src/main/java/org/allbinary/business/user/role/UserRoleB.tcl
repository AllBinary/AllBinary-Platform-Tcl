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
# package org.allbinary.business.user.role
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UserRole}

if {[info object isa class ::UserRoleB]} {
    oo::define ::UserRoleB superclass ::UserRole
} else {
oo::class create ::UserRoleB {
    superclass ::UserRole
}
}

oo::define ::UserRoleB {
    method initDefaults_UserRoleB {} {
    }
    method initFields_UserRoleB {} {
        return
    }
    
    constructor {aBasicUserRole aUserFactoryInterface} {
        next $aBasicUserRole $aUserFactoryInterface
        [::UserRoleB::staticGet_roleVector] add [self]
    }
    
    
}
jregisterclass {org.allbinary.business.user.role.UserRoleB} ::UserRoleB

namespace eval ::UserRoleB {
    variable roleVectorValue {}
    variable roleVectorSet 0
    proc staticGet_roleVector {} {
        variable roleVectorValue
        variable roleVectorSet
        if {!$roleVectorSet} {
            set roleVectorSet 1
            set roleVectorValue [::BasicArrayListD new]
        }
        return $roleVectorValue
    }
    proc staticSet_roleVector {value} {
        variable roleVectorValue
        variable roleVectorSet
        set roleVectorSet 1
        set roleVectorValue $value
    }
    proc getRole {role} {
        ::UserRoleFactory::getInstance
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $role]}]} {
            set roleVector [::UserRoleB::getAll]
            set size [$roleVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set userRole [$roleVector get $index]
                if {[expr {[jcompareto $role [jstr $userRole]] == 0}]} {
                    return $userRole
                }
            }
        }
        ::error [jexception Exception [string cat "Unable to get role - Unknown Role = " $role]]
    }
    proc getAll {} {
        ::UserRoleFactory::getInstance
        return [::UserRoleB::staticGet_roleVector]
    }
}


