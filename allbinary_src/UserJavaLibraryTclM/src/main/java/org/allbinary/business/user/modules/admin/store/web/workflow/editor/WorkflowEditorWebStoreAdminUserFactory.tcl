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
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor

if {[info object isa class ::WorkflowEditorWebStoreAdminUserFactory]} {
    oo::define ::WorkflowEditorWebStoreAdminUserFactory superclass ::JObject
} else {
oo::class create ::WorkflowEditorWebStoreAdminUserFactory {
    superclass ::JObject
}
}

oo::define ::WorkflowEditorWebStoreAdminUserFactory {
    method initDefaults_WorkflowEditorWebStoreAdminUserFactory {} {
    }
    method initFields_WorkflowEditorWebStoreAdminUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::WorkflowEditorWebStoreAdminUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::WorkflowEditorWebStoreAdminUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory} ::WorkflowEditorWebStoreAdminUserFactory {::UserFactoryInterface}

namespace eval ::WorkflowEditorWebStoreAdminUserFactory {
}


