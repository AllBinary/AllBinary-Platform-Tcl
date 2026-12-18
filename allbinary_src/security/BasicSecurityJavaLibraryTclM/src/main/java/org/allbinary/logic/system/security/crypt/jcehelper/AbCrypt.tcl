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

if {[info object isa class ::AbCrypt]} {
    oo::define ::AbCrypt superclass ::JObject
} else {
oo::class create ::AbCrypt {
    superclass ::JObject
}
}

oo::define ::AbCrypt {
    method initDefaults_AbCrypt {} {
        my variable tsUtil secretComposite algorithm
        set tsUtil {}
        set secretComposite {}
        set algorithm {}
    }
    method initFields_AbCrypt {} {
        my jset tsUtil [::TsUtil::getInstance]
        my jset secretComposite [::BaseSecretComposite::staticGet_NULL_SECRET_COMPOSITE]
        
        return
    }
    
    constructor {algorithm} {
        my initDefaults_AbCrypt
        next
        my initFields_AbCrypt
        my jset algorithm $algorithm
    }
    

    method init {keyAsString} {
        my variable algorithm
        set commonStrings [::CommonStrings::getInstance]
        try {
            try {
                ::Security::addProvider [::BouncyCastleProvider new]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e
            }
            set key [[my jget tsUtil] getByteArray $keyAsString]
            set keySpec [[::KeySpecFactory::getInstance] getInstance $algorithm $key]
            set keyFactory [::SecretKeyFactory::getInstance $algorithm]
            set secretKey [$keyFactory generateSecret $keySpec]
            set cipher [::Cipher::getInstance $algorithm]
            my jset secretComposite [::SecretComposite new $secretKey $cipher $key]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "init Failed" [self] [$commonStrings jget INIT] $e
        }
    }
    

    method encrypt {array} {
        try {
            return [[my jget secretComposite] encrypt $array]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "Encrypt Failed" [self] "encrypt" $e
            return [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]
        }
    }
    

    method decrypt {array} {
        try {
            return [[my jget secretComposite] decrypt $array]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "decrypt Failed" [self] "decrypt" $e
            return [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]
        }
    }
}
jregisterclass {org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt} ::AbCrypt {::CryptInterface}

namespace eval ::AbCrypt {
}


