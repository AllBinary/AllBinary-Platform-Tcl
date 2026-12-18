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
# package org.allbinary.logic.system.security.crypt.jcehelper

if {[info object isa class ::BasicCrypt]} {
    oo::define ::BasicCrypt superclass ::JObject
} else {
oo::class create ::BasicCrypt {
    superclass ::JObject
}
}

oo::define ::BasicCrypt {
    method initDefaults_BasicCrypt {} {
        my variable byteUtil key
        set byteUtil {}
        set key {}
    }
    method initFields_BasicCrypt {} {
        my jset byteUtil [::ByteUtil::getInstance]
        
        return
    }
    
    constructor {keyAsString} {
        my initDefaults_BasicCrypt
        next
        my initFields_BasicCrypt
        set key [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]
        try {
            set key [[::TsUtil::getInstance] getByteArray $keyAsString]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] "AbCrypt(alg,key)" $e
        }
        my jset key $key
    }
    

    method encrypt {array} {
        try {
            return [my mutilate $array]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "Encrypt Failed" [self] "encrypt" $e
            return [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]
        }
    }
    

    method decrypt {array} {
        try {
            return [my mutilate $array]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "decrypt Failed" [self] "decrypt" $e
            return [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]
        }
    }
    

    method mutilate {array} {
        my variable key
        set value 0
        for {set index 0} {[expr {$index < [$key length]}]} {jpostincr index 1} {
            set value [$key get $index]
            set array [[my jget byteUtil] xor $array $value]
        }
        return $array
    }
}
jregisterclass {org.allbinary.logic.system.security.crypt.jcehelper.BasicCrypt} ::BasicCrypt {::CryptInterface}

namespace eval ::BasicCrypt {
}


