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
# package org.allbinary.business.advertisement

if {[info object isa class ::AdConfiguration]} {
    oo::define ::AdConfiguration superclass ::JObject
} else {
oo::class create ::AdConfiguration {
    superclass ::JObject
}
}

oo::define ::AdConfiguration {
    method initDefaults_AdConfiguration {} {
        my jset INNERACTIVE {}
        my jset LEADBOLT {}
        my jset ADMOB {}
    }
    method initFields_AdConfiguration {} {
        
        
        
        return
    }
    
    constructor {advertIdArray} {
        my initDefaults_AdConfiguration
        next
        my initFields_AdConfiguration
        my jset INNERACTIVE [$advertIdArray get 0]
        my jset ADMOB [$advertIdArray get 1]
        my jset LEADBOLT [$advertIdArray get 2]
    }
    

    method getValidAdSpots {} {
        return [jarray 0 {} {ClassOrInterfaceType}]
    }
    

    method process {gameState} {
    }
    

    method processDemo {state} {
    }
    

    method setShowAds {} {
    }
    

    method setToggleAds {showAds} {
    }
    

    method isShowAds {} {
        return true
    }
}
jregisterclass {org.allbinary.business.advertisement.AdConfiguration} ::AdConfiguration

namespace eval ::AdConfiguration {
}


