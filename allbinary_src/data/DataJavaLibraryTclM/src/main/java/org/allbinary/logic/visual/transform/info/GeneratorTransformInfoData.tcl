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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::GeneratorTransformInfoData]} {
    oo::define ::GeneratorTransformInfoData superclass ::JObject
} else {
oo::class create ::GeneratorTransformInfoData {
    superclass ::JObject
}
}

oo::define ::GeneratorTransformInfoData {
    method initDefaults_GeneratorTransformInfoData {} {
    }
    method initFields_GeneratorTransformInfoData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData} ::GeneratorTransformInfoData

namespace eval ::GeneratorTransformInfoData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERATOR_TRANSFORM_INFO_NAME"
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


