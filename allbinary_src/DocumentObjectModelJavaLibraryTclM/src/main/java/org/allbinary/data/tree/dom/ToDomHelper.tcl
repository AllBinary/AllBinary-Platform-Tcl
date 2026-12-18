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
# package org.allbinary.data.tree.dom

if {[info object isa class ::ToDomHelper]} {
    oo::define ::ToDomHelper superclass ::JObject
} else {
oo::class create ::ToDomHelper {
    superclass ::JObject
}
}

oo::define ::ToDomHelper {
    method initDefaults_ToDomHelper {} {
    }
    method initFields_ToDomHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tree.dom.ToDomHelper} ::ToDomHelper

namespace eval ::ToDomHelper {
    proc convertNull {value} {
        if {[expr {$value eq {}}]} {
            set value [[::StringUtil::getInstance] jget NULL_STRING]
        }
        return $value
    }
}


