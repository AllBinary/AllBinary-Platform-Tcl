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
# package org.allbinary.logic.system.security

if {[info object isa class ::AbCryptUtil]} {
    oo::define ::AbCryptUtil superclass ::JObject
} else {
oo::class create ::AbCryptUtil {
    superclass ::JObject
}
}

oo::define ::AbCryptUtil {
    method initDefaults_AbCryptUtil {} {
        my variable streamUtil
        set streamUtil {}
    }
    method initFields_AbCryptUtil {} {
        my jset streamUtil [::StreamUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_AbCryptUtil
        next
        my initFields_AbCryptUtil
    }
    

    method decrypt {inputStream key} {
        my variable streamUtil
        set outputStream {}
        try {
            set outputStream [$streamUtil get $inputStream [::ByteArrayOutputStream new] [jarray 16384 0 {BYTE}]]
            set abCrypt [::AbCrypt new [[::KeySpecFactory::getInstance] jget DESEDE]]
            $abCrypt init $key
            return [$abCrypt decrypt [$outputStream toByteArray]]
        } finally {
            $streamUtil close $outputStream
            $streamUtil close $inputStream
        }
    }
}
jregisterclass {org.allbinary.logic.system.security.AbCryptUtil} ::AbCryptUtil

namespace eval ::AbCryptUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbCryptUtil new]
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
        return [::AbCryptUtil::staticGet_instance]
    }
}


