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

if {[info object isa class ::BasicUserRole]} {
    oo::define ::BasicUserRole superclass ::JObject
} else {
oo::class create ::BasicUserRole {
    superclass ::JObject
}
}

oo::define ::BasicUserRole {
    method initDefaults_BasicUserRole {} {
        my variable m_int_RoleId role displayValue sessionTimeout sessionInactivityTimeout
        set m_int_RoleId 0
        set role {}
        set displayValue {}
        set sessionTimeout 0
        set sessionInactivityTimeout 0
    }
    method initFields_BasicUserRole {} {
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicUserRole
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs aRole a_int_RoleId aSessionTimeout aSessionInactivityTimeout
                lappend jctorCalls [list jctor_BasicUserRole_1 {*}$jctorArgs]
                set jctorArgs [list $aRole $aRole $a_int_RoleId $aSessionTimeout $aSessionInactivityTimeout]
                continue
            }
            if {[llength $jctorArgs] == 5} {
                lassign $jctorArgs aRole aDisplayValue a_int_RoleId aSessionTimeout aSessionInactivityTimeout
                lappend jctorCalls [list jctor_BasicUserRole_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicUserRole constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicUserRole_1 {aRole a_int_RoleId aSessionTimeout aSessionInactivityTimeout} {
        
    }
    
    method jctor_BasicUserRole_2 {aRole aDisplayValue a_int_RoleId aSessionTimeout aSessionInactivityTimeout} {
        my jset m_int_RoleId $a_int_RoleId
        my jset role $aRole
        my jset displayValue $aDisplayValue
        my jset sessionTimeout $aSessionTimeout
        my jset sessionInactivityTimeout $aSessionInactivityTimeout
        [[::BasicUserRoles::getInstance] jget roleVector] add [self]
    }
    

    method getRoleId {} {
        return [my jget m_int_RoleId]
    }
    

    method getRole {} {
        return [my jget role]
    }
    

    method getSessionTimeout {} {
        return [my jget sessionTimeout]
    }
    

    method getSessionInactivityTimeout {} {
        return [my jget sessionInactivityTimeout]
    }
    

    method equals {basicUserRole} {
        if {[expr {[my getRoleId] == [$basicUserRole getRoleId]}]} {
            return true
        }
        return false
    }
    

    method toString {} {
        return [my getRole]
    }
}
jregisterclass {org.allbinary.business.user.role.BasicUserRole} ::BasicUserRole {::Serializable}

namespace eval ::BasicUserRole {
}


