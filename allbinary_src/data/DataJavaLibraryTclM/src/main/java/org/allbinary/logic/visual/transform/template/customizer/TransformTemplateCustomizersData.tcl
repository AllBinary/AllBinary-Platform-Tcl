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
# package org.allbinary.logic.visual.transform.template.customizer

if {[info object isa class ::TransformTemplateCustomizersData]} {
    oo::define ::TransformTemplateCustomizersData superclass ::JObject
} else {
oo::class create ::TransformTemplateCustomizersData {
    superclass ::JObject
}
}

oo::define ::TransformTemplateCustomizersData {
    method initDefaults_TransformTemplateCustomizersData {} {
    }
    method initFields_TransformTemplateCustomizersData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData} ::TransformTemplateCustomizersData

namespace eval ::TransformTemplateCustomizersData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "TEMPLATE_CUSTOMIZERS_NAME"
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


