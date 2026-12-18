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
# package org.allbinary.logic.visual.dhtml.style.css

if {[info object isa class ::CssElementValidationFactory]} {
    oo::define ::CssElementValidationFactory superclass ::JObject
} else {
oo::class create ::CssElementValidationFactory {
    superclass ::JObject
}
}

oo::define ::CssElementValidationFactory {
    method initDefaults_CssElementValidationFactory {} {
    }
    method initFields_CssElementValidationFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.CssElementValidationFactory} ::CssElementValidationFactory

namespace eval ::CssElementValidationFactory {
    proc getInstance {node} {
        return [::CssElementValidation new $node]
    }
}


