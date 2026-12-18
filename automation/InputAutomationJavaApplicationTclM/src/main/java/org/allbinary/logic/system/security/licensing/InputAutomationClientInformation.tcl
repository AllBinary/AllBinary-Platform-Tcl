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
# package org.allbinary.logic.system.security.licensing
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbeClientInformation}

if {[info object isa class ::InputAutomationClientInformation]} {
    oo::define ::InputAutomationClientInformation superclass ::AbeClientInformation
} else {
oo::class create ::InputAutomationClientInformation {
    superclass ::AbeClientInformation
}
}

oo::define ::InputAutomationClientInformation {
    method initDefaults_InputAutomationClientInformation {} {
    }
    method initFields_InputAutomationClientInformation {} {
        return
    }
    
    constructor {} {
        next "InputAutomationTool" "0.0.1" "InputAutomationTool 0.0.1" "IA"
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.InputAutomationClientInformation} ::InputAutomationClientInformation

namespace eval ::InputAutomationClientInformation {
}


