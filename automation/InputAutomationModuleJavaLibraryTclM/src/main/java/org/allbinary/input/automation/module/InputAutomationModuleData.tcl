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

if {[info object isa class ::InputAutomationModuleData]} {
    oo::define ::InputAutomationModuleData superclass ::JObject
} else {
oo::class create ::InputAutomationModuleData {
    superclass ::JObject
}
}

oo::define ::InputAutomationModuleData {
    method initDefaults_InputAutomationModuleData {} {
    }
    method initFields_InputAutomationModuleData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.InputAutomationModuleData} ::InputAutomationModuleData

namespace eval ::InputAutomationModuleData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "INPUT_AUTOMATION_MODULE"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable MODULE_NAME_ENDValue {}
    variable MODULE_NAME_ENDSet 0
    proc staticGet_MODULE_NAME_END {} {
        variable MODULE_NAME_ENDValue
        variable MODULE_NAME_ENDSet
        if {!$MODULE_NAME_ENDSet} {
            set MODULE_NAME_ENDSet 1
            set MODULE_NAME_ENDValue " Module"
        }
        return $MODULE_NAME_ENDValue
    }
    proc staticSet_MODULE_NAME_END {value} {
        variable MODULE_NAME_ENDValue
        variable MODULE_NAME_ENDSet
        set MODULE_NAME_ENDSet 1
        set MODULE_NAME_ENDValue $value
    }
}


