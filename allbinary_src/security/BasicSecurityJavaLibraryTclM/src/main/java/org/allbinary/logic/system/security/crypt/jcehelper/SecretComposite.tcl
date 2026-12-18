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
# package org.allbinary.logic.system.security.crypt.jcehelper
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseSecretComposite}

if {[info object isa class ::SecretComposite]} {
    oo::define ::SecretComposite superclass ::BaseSecretComposite
} else {
oo::class create ::SecretComposite {
    superclass ::BaseSecretComposite
}
}

oo::define ::SecretComposite {
    method initDefaults_SecretComposite {} {
        my variable byteUtil cipher secretKey key
        set byteUtil {}
        set cipher {}
        set secretKey {}
        set key {}
    }
    method initFields_SecretComposite {} {
        my jset byteUtil [::ByteUtil::getInstance]
        
        
        
        return
    }
    
    constructor {secretKey cipher key} {
        my initDefaults_SecretComposite
        next
        my initFields_SecretComposite
        my jset secretKey $secretKey
        my jset cipher $cipher
        my jset key $key
    }
    

    method encrypt {array} {
        my variable cipher
        set array [my mutilate $array]
        $cipher init [::Cipher::staticGet_ENCRYPT_MODE] [my jget secretKey]
        return [$cipher doFinal $array]
    }
    

    method decrypt {array} {
        my variable cipher
        $cipher init [::Cipher::staticGet_DECRYPT_MODE] [my jget secretKey]
        return [my mutilate [$cipher doFinal $array]]
    }
    

    method mutilate {array} {
        my variable key
        for {set index 0} {[expr {$index < [$key length]}]} {jpostincr index 1} {
            set value [$key get $index]
            if {[expr {[expr {[jint $value] < 8}] && [expr {[jint $value] > 0}]}]} {
                set array [[my jget byteUtil] xorByte $array [jint $value]]
            }
        }
        return $array
    }
}
jregisterclass {org.allbinary.logic.system.security.crypt.jcehelper.SecretComposite} ::SecretComposite

namespace eval ::SecretComposite {
}


