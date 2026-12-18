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
# package org.allbinary.thirdparty.store

if {[info object isa class ::ThirdPartyMessageFactory]} {
    oo::define ::ThirdPartyMessageFactory superclass ::JObject
} else {
oo::class create ::ThirdPartyMessageFactory {
    superclass ::JObject
}
}

oo::define ::ThirdPartyMessageFactory {
    method initDefaults_ThirdPartyMessageFactory {} {
        my variable AUTHORIZED NOT_AUTHORIZED LINKAGE_ERROR
        set AUTHORIZED {}
        set NOT_AUTHORIZED {}
        set LINKAGE_ERROR {}
    }
    method initFields_ThirdPartyMessageFactory {} {
        my jset AUTHORIZED "Authorized"
        my jset NOT_AUTHORIZED "Not Authorized"
        my jset LINKAGE_ERROR "Linkage Error"
        return
    }

    constructor {} {
        my initDefaults_ThirdPartyMessageFactory
        next
        my initFields_ThirdPartyMessageFactory
    }
    
}
jregisterclass {org.allbinary.thirdparty.store.ThirdPartyMessageFactory} ::ThirdPartyMessageFactory

namespace eval ::ThirdPartyMessageFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ThirdPartyMessageFactory new]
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
        return [::ThirdPartyMessageFactory::staticGet_instance]
    }
}


