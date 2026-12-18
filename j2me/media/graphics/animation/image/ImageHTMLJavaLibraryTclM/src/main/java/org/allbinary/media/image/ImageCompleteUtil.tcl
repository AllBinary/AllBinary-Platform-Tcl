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
# package org.allbinary.media.image

if {[info object isa class ::ImageCompleteUtil]} {
    oo::define ::ImageCompleteUtil superclass ::JObject
} else {
oo::class create ::ImageCompleteUtil {
    superclass ::JObject
}
}

oo::define ::ImageCompleteUtil {
    method initDefaults_ImageCompleteUtil {} {
        my variable timeDelayHelper allTimeDelayHelper
        set timeDelayHelper {}
        set allTimeDelayHelper {}
    }
    method initFields_ImageCompleteUtil {} {
        my jset timeDelayHelper [::TimeDelayHelper new 18000]
        my jset allTimeDelayHelper [::TimeDelayHelper new 120000]
        return
    }

    constructor {} {
        my initDefaults_ImageCompleteUtil
        next
        my initFields_ImageCompleteUtil
    }
    
    

    method waitForImage {image name} {
        my variable timeDelayHelper
        $timeDelayHelper setStartTime
        my waitForATime $image $name $timeDelayHelper
    }
    

    method isReady {image name timeDelayHelper} {
        set playnImage $image
        if {[expr {[expr {![[$playnImage getImage] isReady]}] && [expr {[expr {[[$playnImage getImage] width] + [[$playnImage getImage] height]}] == 0}]}]} {
            if {[$timeDelayHelper isTime]} {
                ::error [jexception Exception [string cat "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " $name]]
            }
            return false
        }
        return true
    }
    

    method waitForATime {image name timeDelayHelper} {
        set playnImage $image
        while {[expr {[expr {![[$playnImage getImage] isReady]}] && [expr {[expr {[[$playnImage getImage] width] + [[$playnImage getImage] height]}] == 0}]}]} {
            if {[$timeDelayHelper isTime]} {
                ::error [jexception Exception [string cat "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " $name]]
            }
        }
    }
    

    method waitForAll {} {
        my variable allTimeDelayHelper
        $allTimeDelayHelper setStartTime
        set hashtable [[::GameFeatureImageCacheFactory::getInstance] getHashtable]
        set objectArray [[::HashtableUtil::getInstance] getKeysAsArray $hashtable]
        set size [$objectArray length]
        ::PreLogUtil::put [string cat "Total: " [jstr $size]] [self] "waitForAll"
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            my waitForATime [$hashtable get [$objectArray get $index]] [$objectArray get $index] $allTimeDelayHelper
        }
    }
}
jregisterclass {org.allbinary.media.image.ImageCompleteUtil} ::ImageCompleteUtil

namespace eval ::ImageCompleteUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImageCompleteUtil new]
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
        return [::ImageCompleteUtil::staticGet_instance]
    }
}


