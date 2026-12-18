# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::InputAutomationClientInformationFactory]} {
    oo::define ::InputAutomationClientInformationFactory superclass ::JObject
} else {
oo::class create ::InputAutomationClientInformationFactory {
    superclass ::JObject
}
}

oo::define ::InputAutomationClientInformationFactory {
    method initDefaults_InputAutomationClientInformationFactory {} {
    }
    method initFields_InputAutomationClientInformationFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory} ::InputAutomationClientInformationFactory

namespace eval ::InputAutomationClientInformationFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InputAutomationClientInformation new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::InputAutomationClientInformationFactory::staticGet_instance]
    }
}


