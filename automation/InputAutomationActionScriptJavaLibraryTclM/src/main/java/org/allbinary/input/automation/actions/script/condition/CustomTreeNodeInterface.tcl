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
# package org.allbinary.input.automation.actions.script.condition

if {[info object isa class ::CustomTreeNodeInterface]} {
    oo::define ::CustomTreeNodeInterface superclass ::JObject
} else {
oo::class create ::CustomTreeNodeInterface {
    superclass ::JObject
}
}

oo::define ::CustomTreeNodeInterface {
    method initDefaults_CustomTreeNodeInterface {} {
    }
    method initFields_CustomTreeNodeInterface {} {
        return
    }
    

    method getJPopupMenu {} {
        ::error [jexception AbstractMethodError getJPopupMenu]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface} ::CustomTreeNodeInterface {::MutableTreeNode}

namespace eval ::CustomTreeNodeInterface {
}


