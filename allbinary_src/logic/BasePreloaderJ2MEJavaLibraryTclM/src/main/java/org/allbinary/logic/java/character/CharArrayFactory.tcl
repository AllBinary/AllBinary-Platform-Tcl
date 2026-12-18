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

if {[info object isa class ::CharArrayFactory]} {
    oo::define ::CharArrayFactory superclass ::JObject
} else {
oo::class create ::CharArrayFactory {
    superclass ::JObject
}
}

oo::define ::CharArrayFactory {
    method initDefaults_CharArrayFactory {} {
        my variable zeroCharArray
        set zeroCharArray {}
    }
    method initFields_CharArrayFactory {} {
        my jset zeroCharArray [jarray 0 0 {CHAR}]
        return
    }

    constructor {} {
        my initDefaults_CharArrayFactory
        next
        my initFields_CharArrayFactory
    }
    
    

    method getZeroCharArray {} {
        return [my jget zeroCharArray]
    }
}
jregisterclass {org.allbinary.logic.java.character.CharArrayFactory} ::CharArrayFactory

namespace eval ::CharArrayFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CharArrayFactory new]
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
        return [::CharArrayFactory::staticGet_instance]
    }
}


