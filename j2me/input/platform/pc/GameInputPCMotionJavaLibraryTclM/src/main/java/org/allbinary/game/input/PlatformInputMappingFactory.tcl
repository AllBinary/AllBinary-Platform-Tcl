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
# package org.allbinary.game.input

if {[info object isa class ::PlatformInputMappingFactory]} {
    oo::define ::PlatformInputMappingFactory superclass ::JObject
} else {
oo::class create ::PlatformInputMappingFactory {
    superclass ::JObject
}
}

oo::define ::PlatformInputMappingFactory {
    method initDefaults_PlatformInputMappingFactory {} {
        my variable logUtil inputToGameKeyMapping
        set logUtil {}
        set inputToGameKeyMapping {}
    }
    method initFields_PlatformInputMappingFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset inputToGameKeyMapping [::PersistentInputMapping::getNullInstance]
        return
    }

    constructor {} {
        my initDefaults_PlatformInputMappingFactory
        next
        my initFields_PlatformInputMappingFactory
    }
    
    

    method getPersistentInputMappingInstance {} {
        my variable inputToGameKeyMapping
        try {
            if {[expr {$inputToGameKeyMapping eq [::PersistentInputMapping::getNullInstance]}]} {
                my jset inputToGameKeyMapping [::MotionLaptopGameInputMapping new]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
        }
        return $inputToGameKeyMapping
    }
}
jregisterclass {org.allbinary.game.input.PlatformInputMappingFactory} ::PlatformInputMappingFactory

namespace eval ::PlatformInputMappingFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PlatformInputMappingFactory new]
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
        return [::PlatformInputMappingFactory::staticGet_instance]
    }
}


