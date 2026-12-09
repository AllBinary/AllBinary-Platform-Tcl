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
# package org.allbinary.graphics.font

if {[info object isa class ::UpdateMyFontInterface]} {
    oo::define ::UpdateMyFontInterface superclass ::JObject
} else {
oo::class create ::UpdateMyFontInterface {
    superclass ::JObject
}
}

oo::define ::UpdateMyFontInterface {
    method initDefaults_UpdateMyFontInterface {} {
    }
    method initFields_UpdateMyFontInterface {} {
        return
    }
    

    method updateMeasurement {graphics} {
        ::error [jexception AbstractMethodError updateMeasurement]
    }
}
jregisterclass {org.allbinary.graphics.font.UpdateMyFontInterface} ::UpdateMyFontInterface

namespace eval ::UpdateMyFontInterface {
}


