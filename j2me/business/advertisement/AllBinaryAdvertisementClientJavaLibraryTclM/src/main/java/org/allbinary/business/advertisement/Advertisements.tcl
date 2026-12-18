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

if {[info object isa class ::Advertisements]} {
    oo::define ::Advertisements superclass ::JObject
} else {
oo::class create ::Advertisements {
    superclass ::JObject
}
}

oo::define ::Advertisements {
    method initDefaults_Advertisements {} {
        my variable bannerList pageList myRandomFactory
        set bannerList {}
        set pageList {}
        set myRandomFactory {}
    }
    method initFields_Advertisements {} {
        my jset bannerList [::BasicArrayListD new]
        my jset pageList [::BasicArrayListD new]
        my jset myRandomFactory [::MyRandomFactory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_Advertisements
        next
        my initFields_Advertisements
    }
    

    method addPage {advertisementProcessorInterface} {
        my variable pageList
        if {[expr {![$pageList contains $advertisementProcessorInterface]}]} {
            $pageList add $advertisementProcessorInterface
        }
    }
    

    method startRandomPage {} {
        my variable pageList
        set size [$pageList size]
        if {[expr {$size > 0}]} {
            set random [[my jget myRandomFactory] getAbsoluteNextInt $size]
            set advertisementProcessorInterface [[$pageList jget objectArray] get $random]
            $advertisementProcessorInterface start
        }
    }
    

    method processRandomPage {} {
        my variable pageList
        if {[[::LockedUtil::getInstance] isLocked]} {
            set size [$pageList size]
            if {[expr {$size > 0}]} {
                set random [[my jget myRandomFactory] getAbsoluteNextInt $size]
                set advertisementProcessorInterface [[$pageList jget objectArray] get $random]
                $advertisementProcessorInterface process
            }
        }
    }
    

    method stopAllPage {} {
        my variable pageList
        for {set index [$pageList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set advertisementProcessorInterface [[$pageList jget objectArray] get $index]
            $advertisementProcessorInterface stop
        }
    }
    

    method addBanner {advertisementProcessorInterface} {
        my variable bannerList
        if {[expr {![$bannerList contains $advertisementProcessorInterface]}]} {
            $bannerList add $advertisementProcessorInterface
        }
    }
    

    method startAll {} {
        my variable bannerList
        for {set index [$bannerList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set advertisementProcessorInterface [[$bannerList jget objectArray] get $index]
            $advertisementProcessorInterface start
        }
    }
    

    method stopAllBanner {} {
        my variable bannerList
        for {set index [$bannerList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set advertisementProcessorInterface [[$bannerList jget objectArray] get $index]
            $advertisementProcessorInterface stop
        }
    }
    

    method getBanner {index} {
        set advertisementProcessorInterface [[[my jget bannerList] jget objectArray] get $index]
        return $advertisementProcessorInterface
    }
    

    method stopAll {} {
        my stopAllBanner
        my stopAllPage
    }
}
jregisterclass {org.allbinary.business.advertisement.Advertisements} ::Advertisements

namespace eval ::Advertisements {
}


