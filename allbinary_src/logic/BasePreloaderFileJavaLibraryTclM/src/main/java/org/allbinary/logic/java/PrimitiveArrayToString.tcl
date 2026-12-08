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
# package org.allbinary.logic.java

if {[info object isa class ::PrimitiveArrayToString]} {
    oo::define ::PrimitiveArrayToString superclass ::JObject
} else {
oo::class create ::PrimitiveArrayToString {
    superclass ::JObject
}
}

oo::define ::PrimitiveArrayToString {
    method initDefaults_PrimitiveArrayToString {} {
    }
    method initFields_PrimitiveArrayToString {} {
        return
    }

    constructor {} {
        my initDefaults_PrimitiveArrayToString
        next
        my initFields_PrimitiveArrayToString
    }
    
}
jregisterclass {org.allbinary.logic.java.PrimitiveArrayToString} ::PrimitiveArrayToString

namespace eval ::PrimitiveArrayToString {
    proc toString1 {floats} {
        set stringBuffer [::StringMaker new]
        for {set index 0} {[expr {$index < [$floats length]}]} {jpostincr index 1} {
            $stringBuffer appendfloat [$floats get $index]
        }
        return [jstr $stringBuffer]
    }
}


