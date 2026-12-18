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
# package org.allbinary.logic.java.characters

if {[info object isa class ::CharacterSetData]} {
    oo::define ::CharacterSetData superclass ::JObject
} else {
oo::class create ::CharacterSetData {
    superclass ::JObject
}
}

oo::define ::CharacterSetData {
    method initDefaults_CharacterSetData {} {
        my variable US_ASCII ISO_8859_1 UTF_8 UTF_16 UTF_16BE UTF_16LE
        set US_ASCII {}
        set ISO_8859_1 {}
        set UTF_8 {}
        set UTF_16 {}
        set UTF_16BE {}
        set UTF_16LE {}
    }
    method initFields_CharacterSetData {} {
        my jset US_ASCII "US-ASCII"
        my jset ISO_8859_1 "ISO-8859-1"
        my jset UTF_8 "UTF-8"
        my jset UTF_16 "UTF-16"
        my jset UTF_16BE "UTF-16BE"
        my jset UTF_16LE "UTF-16LE"
        return
    }
    
    
    constructor {} {
        my initDefaults_CharacterSetData
        next
        my initFields_CharacterSetData
    }
}
jregisterclass {org.allbinary.logic.java.characters.CharacterSetData} ::CharacterSetData

namespace eval ::CharacterSetData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CharacterSetData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::CharacterSetData::staticGet_instance]
    }
}


