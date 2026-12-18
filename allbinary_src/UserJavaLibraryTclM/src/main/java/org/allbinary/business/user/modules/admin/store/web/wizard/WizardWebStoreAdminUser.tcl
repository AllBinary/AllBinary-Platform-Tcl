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
# package org.allbinary.business.user.modules.admin.store.web.wizard
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::User}

if {[info object isa class ::WizardWebStoreAdminUser]} {
    oo::define ::WizardWebStoreAdminUser superclass ::User
} else {
oo::class create ::WizardWebStoreAdminUser {
    superclass ::User
}
}

oo::define ::WizardWebStoreAdminUser {
    method initDefaults_WizardWebStoreAdminUser {} {
    }
    method initFields_WizardWebStoreAdminUser {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_WizardWebStoreAdminUser_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_WizardWebStoreAdminUser_2 {*}$jctorArgs]
                next $userHashMap
                break
            }
            ::error "No matching WizardWebStoreAdminUser constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_WizardWebStoreAdminUser_1 {} {
        
    }
    
    method jctor_WizardWebStoreAdminUser_2 {userHashMap} {
        
    }
    

    method validateSession {weblisketSession} {
        my [jsupermethod [self class] validateSession] $weblisketSession
        my updateSession $weblisketSession
    }
    

    method updateSession {weblisketSession} {
        $weblisketSession setStoreName [my getPermissions]
    }
}
jregisterclass {org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUser} ::WizardWebStoreAdminUser

namespace eval ::WizardWebStoreAdminUser {
}


