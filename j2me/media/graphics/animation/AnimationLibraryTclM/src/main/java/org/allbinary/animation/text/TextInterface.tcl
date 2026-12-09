# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.animation.text

if {[info object isa class ::TextInterface]} {
    oo::define ::TextInterface superclass ::JObject
} else {
oo::class create ::TextInterface {
    superclass ::JObject
}
}

oo::define ::TextInterface {
    method initDefaults_TextInterface {} {
    }
    method initFields_TextInterface {} {
        return
    }
    

    method setTextWithOnMeasure {text textChangeListener} {
        ::error [jexception AbstractMethodError setTextWithOnMeasure]
    }
    

    method getText {} {
        ::error [jexception AbstractMethodError getText]
    }
    

    method setText {text} {
        ::error [jexception AbstractMethodError setText]
    }
    

    method getFontHeight {} {
        ::error [jexception AbstractMethodError getFontHeight]
    }
    

    method getWidth {} {
        ::error [jexception AbstractMethodError getWidth]
    }
}
jregisterclass {org.allbinary.animation.text.TextInterface} ::TextInterface

namespace eval ::TextInterface {
}


