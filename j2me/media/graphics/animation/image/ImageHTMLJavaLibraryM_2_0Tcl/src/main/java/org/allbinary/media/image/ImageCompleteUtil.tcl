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
        my variable ISREADY COMPLETE
        set ISREADY {}
        set COMPLETE {}
    }
    method initFields_ImageCompleteUtil {} {
        my jset ISREADY "isReady"
        my jset COMPLETE "Image loading complete for: "
        return
    }

    constructor {} {
        my initDefaults_ImageCompleteUtil
        next
        my initFields_ImageCompleteUtil
    }
    
    

    method waitForImage {image name} {
    }
    

    method isReady {image name timeDelayHelper} {
        set playnImage $image
        set playnCoreImage [$playnImage getImage]
        if {[expr {[expr {![$playnCoreImage isReady]}] || [expr {[expr {[$playnCoreImage width] + [$playnCoreImage height]}] <= 0}]}]} {
            my handleTimeout $name
            return false
        }
        if {[expr {![$image isReady]}]} {
            $image init [$image getImage]
            if {[expr {![$image isReady]}]} {
                ::PreLogUtil::put [string cat "Waiting for Not Ready Image: " [$image getName]] [self] [my jget ISREADY]
            }
        }
        set commonStrings [::CommonStrings::getInstance]
        ::PreLogUtil::put [string cat [my jget COMPLETE] [$image getName]] [self] [$commonStrings jget SUCCESS]
        return true
    }
    

    method handleTimeout {name} {
    }
    

    method waitForAll {} {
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


