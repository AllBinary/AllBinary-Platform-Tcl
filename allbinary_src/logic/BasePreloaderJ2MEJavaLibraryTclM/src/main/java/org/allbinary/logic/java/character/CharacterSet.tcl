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
# package org.allbinary.logic.java.character

#import java.nio.charset.Charset;
if {[info object isa class ::CharacterSet]} {
    oo::define ::CharacterSet superclass ::JObject
} else {
oo::class create ::CharacterSet {
    superclass ::JObject
}
}

oo::define ::CharacterSet {
    method initDefaults_CharacterSet {} {
    }
    method initFields_CharacterSet {} {
        return
    }
    
    constructor {} {
        my initDefaults_CharacterSet
        next
        my initFields_CharacterSet
    }
    

    method toString {} {
        return "Default Character Set: Empty Implementation"
    }
}
jregisterclass {org.allbinary.logic.java.character.CharacterSet} ::CharacterSet

namespace eval ::CharacterSet {
}


