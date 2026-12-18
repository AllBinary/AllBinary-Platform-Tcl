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
# package org.allbinary.logic.visual.dhtml.style.css.property

if {[info object isa class ::CssPropertyValidationFactory]} {
    oo::define ::CssPropertyValidationFactory superclass ::JObject
} else {
oo::class create ::CssPropertyValidationFactory {
    superclass ::JObject
}
}

oo::define ::CssPropertyValidationFactory {
    method initDefaults_CssPropertyValidationFactory {} {
    }
    method initFields_CssPropertyValidationFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValidationFactory} ::CssPropertyValidationFactory

namespace eval ::CssPropertyValidationFactory {
    proc getInstance {node} {
        return [::FontFamilyValidation new $node]
    }
}


