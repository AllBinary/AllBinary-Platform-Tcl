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
# package org.allbinary.emulator.device

if {[info object isa class ::TrueTypeFontUtilBase]} {
    oo::define ::TrueTypeFontUtilBase superclass ::JObject
} else {
oo::class create ::TrueTypeFontUtilBase {
    superclass ::JObject
}
}

oo::define ::TrueTypeFontUtilBase {
    method initDefaults_TrueTypeFontUtilBase {} {
    }
    method initFields_TrueTypeFontUtilBase {} {
        return
    }
    
    constructor {scale} {
        my initDefaults_TrueTypeFontUtilBase
        next
        my initFields_TrueTypeFontUtilBase
    }
    

    method getAsTextureSize {textureSize} {
        return [expr {-1}]
    }
    

    method getCellSize {cellSize} {
        return [expr {-1}]
    }
}
jregisterclass {org.allbinary.emulator.device.TrueTypeFontUtilBase} ::TrueTypeFontUtilBase

namespace eval ::TrueTypeFontUtilBase {
}


