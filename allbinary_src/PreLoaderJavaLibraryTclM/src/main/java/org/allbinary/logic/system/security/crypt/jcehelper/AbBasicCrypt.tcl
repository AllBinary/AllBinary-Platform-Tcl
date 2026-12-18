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

if {[info object isa class ::AbBasicCrypt]} {
    oo::define ::AbBasicCrypt superclass ::JObject
} else {
oo::class create ::AbBasicCrypt {
    superclass ::JObject
}
}

oo::define ::AbBasicCrypt {
    method initDefaults_AbBasicCrypt {} {
        my variable cipher secretKey algorithm key
        set cipher {}
        set secretKey {}
        set algorithm {}
        set key {}
    }
    method initFields_AbBasicCrypt {} {
        
        
        
        
        return
    }
    
    constructor {algorithm key} {
        my initDefaults_AbBasicCrypt
        next
        try {
            my jset algorithm $algorithm
            my jset key [jgetbytes $key]
            my init
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] "AbCrypt(alg,key)" $e
        }
    }
    

    method init {} {
        my variable algorithm
        try {
            set sunJce [::SunJCE new]
            ::Security::addProvider $sunJce
            set keySpec [[::KeySpecFactory::getInstance] getInstance $algorithm [my jget key]]
            set keyFactory [::SecretKeyFactory::getInstance $algorithm]
            my jset secretKey [$keyFactory generateSecret $keySpec]
            my jset cipher [::Cipher::getInstance $algorithm]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE "init Failed" [self] [$commonStrings jget INIT] $e
        }
    }
    

    method encrypt {array} {
        my variable cipher secretKey
        try {
            $cipher init [::Cipher::staticGet_ENCRYPT_MODE] $secretKey
            set ivArray [$secretKey getEncoded]
            set encrypted [$cipher doFinal $array]
            set result [jarray [jint [expr {[$ivArray length] + [$encrypted length]}]] 0 {BYTE}]
            ::PreLogUtil::put [string cat "ivArray Length: " [jstr [$ivArray length]]] [self] "encrypt"
            for {set index 0} {[expr {$index < [$ivArray length]}]} {jpostincr index 1} {
                $result set $index [$ivArray get $index]
            }
            for {set index 0} {[expr {$index < [$encrypted length]}]} {jpostincr index 1} {
                $result set [jint [expr {$index + [$ivArray length]}]] [$encrypted get $index]
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "Encrypt Failed" [self] "encrypt" $e
            return {}
        }
    }
    

    method decrypt {array} {
        my variable cipher
        try {
            $cipher init [::Cipher::staticGet_DECRYPT_MODE] [my jget secretKey]
            set ivArray [jarray 8 0 {BYTE}]
            for {set index 0} {[expr {$index < 8}]} {jpostincr index 1} {
                $ivArray set $index [$array get $index]
            }
            ::PreLogUtil::put [string cat "ivArray Length: " [jstr [$ivArray length]]] [self] "encrypt"
            set result [jarray [jint [expr {[$array length] - [$ivArray length]}]] 0 {BYTE}]
            for {set index [$ivArray length]} {[expr {$index < [$array length]}]} {jpostincr index 1} {
                $result set [jint [expr {$index - [$ivArray length]}]] [$array get $index]
            }
            set decrypted [$cipher doFinal $result]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "decrypt Failed" [self] "decrypt" $e
            return {}
        }
    }
}
jregisterclass {org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt} ::AbBasicCrypt {::CryptInterface}

namespace eval ::AbBasicCrypt {
}


