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
# package org.allbinary.data.tables.workflow

if {[info object isa class ::WorkFlowEntityInterface]} {
    oo::define ::WorkFlowEntityInterface superclass ::JObject
} else {
oo::class create ::WorkFlowEntityInterface {
    superclass ::JObject
}
}

oo::define ::WorkFlowEntityInterface {
    method initDefaults_WorkFlowEntityInterface {} {
    }
    method initFields_WorkFlowEntityInterface {} {
        return
    }
    
    method get {args} {
        if {[llength $args] == 1} {
            lassign $args storeName
        ::error [jexception AbstractMethodError get]
            return
        }
        if {[llength $args] == 2} {
            lassign $args name storeName
        ::error [jexception AbstractMethodError get]
            return
        }
        return [next {*}$args]
    }
    
    

    method delete {name storeName} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.workflow.WorkFlowEntityInterface} ::WorkFlowEntityInterface {::BasicDataTableInterface}

namespace eval ::WorkFlowEntityInterface {
}


