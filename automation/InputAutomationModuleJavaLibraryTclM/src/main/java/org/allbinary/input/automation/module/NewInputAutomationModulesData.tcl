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
# package org.allbinary.input.automation.module

if {[info object isa class ::NewInputAutomationModulesData]} {
    oo::define ::NewInputAutomationModulesData superclass ::JObject
} else {
oo::class create ::NewInputAutomationModulesData {
    superclass ::JObject
}
}

oo::define ::NewInputAutomationModulesData {
    method initDefaults_NewInputAutomationModulesData {} {
    }
    method initFields_NewInputAutomationModulesData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.NewInputAutomationModulesData} ::NewInputAutomationModulesData

namespace eval ::NewInputAutomationModulesData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "NEW_INPUT_AUTOMATION_MODULES"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


