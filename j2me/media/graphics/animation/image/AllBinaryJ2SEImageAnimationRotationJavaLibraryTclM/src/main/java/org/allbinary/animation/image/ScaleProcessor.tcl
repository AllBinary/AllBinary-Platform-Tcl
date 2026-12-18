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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ScaleBaseProcessor}

if {[info object isa class ::ScaleProcessor]} {
    oo::define ::ScaleProcessor superclass ::ScaleBaseProcessor
} else {
oo::class create ::ScaleProcessor {
    superclass ::ScaleBaseProcessor
}
}

oo::define ::ScaleProcessor {
    method initDefaults_ScaleProcessor {} {
        my variable logUtil commonStrings imageScaleUtil
        set logUtil {}
        set commonStrings {}
        set imageScaleUtil {}
    }
    method initFields_ScaleProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageScaleUtil [::ImageScaleUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ScaleProcessor
        next
        my initFields_ScaleProcessor
    }
    
    

    method update {originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY} {
        my variable commonStrings
        try {
            [my jget imageScaleUtil] scale2 $originalImage $originalImageArray $ximageToShowArray $unused $scaleX $scaleY $maxScaleX $maxScaleY
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget UPDATE] $e
        }
    }
}
jregisterclass {org.allbinary.animation.image.ScaleProcessor} ::ScaleProcessor

namespace eval ::ScaleProcessor {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::ScaleProcessor new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::ScaleProcessor::staticGet_instanceC]
    }
}


