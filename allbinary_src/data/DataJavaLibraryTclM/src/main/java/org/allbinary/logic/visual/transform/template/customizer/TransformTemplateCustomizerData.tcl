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

if {[info object isa class ::TransformTemplateCustomizerData]} {
    oo::define ::TransformTemplateCustomizerData superclass ::JObject
} else {
oo::class create ::TransformTemplateCustomizerData {
    superclass ::JObject
}
}

oo::define ::TransformTemplateCustomizerData {
    method initDefaults_TransformTemplateCustomizerData {} {
    }
    method initFields_TransformTemplateCustomizerData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData} ::TransformTemplateCustomizerData

namespace eval ::TransformTemplateCustomizerData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "TEMPLATE_CUSTOMIZER_NAME"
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


