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
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals

if {[info object isa class ::GlobalsData]} {
    oo::define ::GlobalsData superclass ::JObject
} else {
oo::class create ::GlobalsData {
    superclass ::JObject
}
}

oo::define ::GlobalsData {
    method initDefaults_GlobalsData {} {
    }
    method initFields_GlobalsData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsData} ::GlobalsData

namespace eval ::GlobalsData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GLOBALS_NAME"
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


