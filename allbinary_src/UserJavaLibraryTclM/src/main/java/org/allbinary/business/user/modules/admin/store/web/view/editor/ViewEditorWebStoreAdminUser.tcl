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
# package org.allbinary.business.user.modules.admin.store.web.view.editor
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::User}

if {[info object isa class ::ViewEditorWebStoreAdminUser]} {
    oo::define ::ViewEditorWebStoreAdminUser superclass ::User
} else {
oo::class create ::ViewEditorWebStoreAdminUser {
    superclass ::User
}
}

oo::define ::ViewEditorWebStoreAdminUser {
    method initDefaults_ViewEditorWebStoreAdminUser {} {
    }
    method initFields_ViewEditorWebStoreAdminUser {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ViewEditorWebStoreAdminUser_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_ViewEditorWebStoreAdminUser_2 {*}$jctorArgs]
                next $userHashMap
                break
            }
            ::error "No matching ViewEditorWebStoreAdminUser constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ViewEditorWebStoreAdminUser_1 {} {
        
    }
    
    method jctor_ViewEditorWebStoreAdminUser_2 {userHashMap} {
        
    }
    

    method validateSession {weblisketSession} {
        my [jsupermethod [self class] validateSession] $weblisketSession
        my updateSession $weblisketSession
    }
    

    method updateSession {weblisketSession} {
        $weblisketSession setStoreName [my getPermissions]
    }
}
jregisterclass {org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUser} ::ViewEditorWebStoreAdminUser

namespace eval ::ViewEditorWebStoreAdminUser {
}


