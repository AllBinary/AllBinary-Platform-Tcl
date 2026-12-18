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

if {[info object isa class ::ViewEditorWebStoreAdminUserFactory]} {
    oo::define ::ViewEditorWebStoreAdminUserFactory superclass ::JObject
} else {
oo::class create ::ViewEditorWebStoreAdminUserFactory {
    superclass ::JObject
}
}

oo::define ::ViewEditorWebStoreAdminUserFactory {
    method initDefaults_ViewEditorWebStoreAdminUserFactory {} {
    }
    method initFields_ViewEditorWebStoreAdminUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 0} {
        return [::ViewEditorWebStoreAdminUser new]
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        return [::ViewEditorWebStoreAdminUser new $hashMap]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory} ::ViewEditorWebStoreAdminUserFactory {::UserFactoryInterface}

namespace eval ::ViewEditorWebStoreAdminUserFactory {
}


