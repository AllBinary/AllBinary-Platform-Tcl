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

if {[info object isa class ::KeySpecFactory]} {
    oo::define ::KeySpecFactory superclass ::JObject
} else {
oo::class create ::KeySpecFactory {
    superclass ::JObject
}
}

oo::define ::KeySpecFactory {
    method initDefaults_KeySpecFactory {} {
        my variable DES DESEDE BLOWFISH
        set DES {}
        set DESEDE {}
        set BLOWFISH {}
    }
    method initFields_KeySpecFactory {} {
        my jset DES "DES"
        my jset DESEDE "DESede"
        my jset BLOWFISH "Blowfish"
        return
    }
    
    
    constructor {} {
        my initDefaults_KeySpecFactory
        next
        my initFields_KeySpecFactory
    }
    

    method getInstance {algorithm keyData} {
        try {
            set tsUtil [::TsUtil::getInstance]
            if {[expr {[$tsUtil compareTo $algorithm [my jget DES]] == 0}]} {
                return [::DESKeySpec new $keyData]
            } elseif {[expr {[$tsUtil compareTo $algorithm [my jget DESEDE]] == 0}]} {
                return [::DESedeKeySpec new $keyData]
            } else {
                ::error [jexception RuntimeException {}]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            ::error [jexception RuntimeException {}]
        }
    }
}
jregisterclass {org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory} ::KeySpecFactory

namespace eval ::KeySpecFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::KeySpecFactory new]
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
        return [::KeySpecFactory::staticGet_instance]
    }
}


