# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageCompleteUtil}

if {[info object isa class ::ImageWaitCompleteUtil]} {
    oo::define ::ImageWaitCompleteUtil superclass ::ImageCompleteUtil
} else {
oo::class create ::ImageWaitCompleteUtil {
    superclass ::ImageCompleteUtil
}
}

oo::define ::ImageWaitCompleteUtil {
    method initDefaults_ImageWaitCompleteUtil {} {
        my variable logUtil timeDelayHelper allTimeDelayHelper
        set logUtil {}
        set timeDelayHelper {}
        set allTimeDelayHelper {}
    }
    method initFields_ImageWaitCompleteUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset timeDelayHelper [::TimeDelayHelper new 18000]
        my jset allTimeDelayHelper [::TimeDelayHelper new 120000]
        return
    }
    
    constructor {} {
        my initDefaults_ImageWaitCompleteUtil
        next
        my initFields_ImageWaitCompleteUtil
    }
    

    method waitForImage {image name} {
        my variable timeDelayHelper
        $timeDelayHelper setStartTimeTNT
        my waitForATime $image $name $timeDelayHelper
    }
    

    method handleTimeout {name} {
        if {[[my jget timeDelayHelper] isTimeTNT]} {
            ::error [jexception Exception [string cat "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " $name]]
        }
    }
    

    method waitForATime {image name timeDelayHelper} {
        set playnImage $image
        set playnCoreImage [$playnImage getImage]
        while {[expr {[expr {![$playnCoreImage isReady]}] || [expr {[expr {[$playnCoreImage width] + [$playnCoreImage height]}] <= 0}]}]} {
            if {[$timeDelayHelper isTimeTNT]} {
                ::error [jexception Exception [string cat "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " $name]]
            }
        }
        if {[expr {![$image isReady]}]} {
            $image init [$image getImage]
        }
    }
    

    method waitForAll {} {
        my variable allTimeDelayHelper
        $allTimeDelayHelper setStartTimeTNT
        set hashtable [[::GameFeatureImageCacheFactory::getInstance] getHashtableP]
        set objectArray [[::HashtableUtil::getInstance] getKeysAsArray $hashtable]
        set size [$objectArray length]
        ::PreLogUtil::put [string cat "Image Total: " [jstr $size]] [self] "waitForAll"
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            my waitForATime [$hashtable get [$objectArray get $index]] [$objectArray get $index] $allTimeDelayHelper
        }
    }
}
jregisterclass {org.allbinary.media.image.ImageWaitCompleteUtil} ::ImageWaitCompleteUtil

namespace eval ::ImageWaitCompleteUtil {
}


