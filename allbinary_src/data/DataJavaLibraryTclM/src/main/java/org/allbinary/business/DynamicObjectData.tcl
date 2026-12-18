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
# package org.allbinary.business

if {[info object isa class ::DynamicObjectData]} {
    oo::define ::DynamicObjectData superclass ::JObject
} else {
oo::class create ::DynamicObjectData {
    superclass ::JObject
}
}

oo::define ::DynamicObjectData {
    method initDefaults_DynamicObjectData {} {
    }
    method initFields_DynamicObjectData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.DynamicObjectData} ::DynamicObjectData

namespace eval ::DynamicObjectData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "DYNAMICCOMPONENT_NAME"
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


