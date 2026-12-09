# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util

if {[info object isa class ::ABCharacter]} {
    oo::define ::ABCharacter superclass ::JObject
} else {
oo::class create ::ABCharacter {
    superclass ::JObject
}
}

oo::define ::ABCharacter {
    method initDefaults_ABCharacter {} {
    }
    method initFields_ABCharacter {} {
        return
    }

    constructor {} {
        my initDefaults_ABCharacter
        next
        my initFields_ABCharacter
    }
    
}
jregisterclass {org.allbinary.util.ABCharacter} ::ABCharacter

namespace eval ::ABCharacter {
    proc toString1 {ch} {
        return [jchar $ch]
    }
}


