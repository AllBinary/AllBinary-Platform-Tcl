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
# package org.allbinary.input.automation

if {[info object isa class ::InputAutomationData]} {
    oo::define ::InputAutomationData superclass ::JObject
} else {
oo::class create ::InputAutomationData {
    superclass ::JObject
}
}

oo::define ::InputAutomationData {
    method initDefaults_InputAutomationData {} {
    }
    method initFields_InputAutomationData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.InputAutomationData} ::InputAutomationData

namespace eval ::InputAutomationData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "INPUT_AUTOMATION"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable INSTALLATIONValue {}
    variable INSTALLATIONSet 0
    proc staticGet_INSTALLATION {} {
        variable INSTALLATIONValue
        variable INSTALLATIONSet
        if {!$INSTALLATIONSet} {
            set INSTALLATIONSet 1
            set INSTALLATIONValue "INPUT_AUTOMATION_INSTALLATION"
        }
        return $INSTALLATIONValue
    }
    proc staticSet_INSTALLATION {value} {
        variable INSTALLATIONValue
        variable INSTALLATIONSet
        set INSTALLATIONSet 1
        set INSTALLATIONValue $value
    }
}


