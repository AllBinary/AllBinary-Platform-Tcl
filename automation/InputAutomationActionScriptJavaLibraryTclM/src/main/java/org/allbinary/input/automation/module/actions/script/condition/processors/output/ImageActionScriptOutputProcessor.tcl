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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

if {[info object isa class ::ImageActionScriptOutputProcessor]} {
    oo::define ::ImageActionScriptOutputProcessor superclass ::JObject
} else {
oo::class create ::ImageActionScriptOutputProcessor {
    superclass ::JObject
}
}

oo::define ::ImageActionScriptOutputProcessor {
    method initDefaults_ImageActionScriptOutputProcessor {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ImageActionScriptOutputProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_ImageActionScriptOutputProcessor
        next
        my initFields_ImageActionScriptOutputProcessor
    }
    
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor} ::ImageActionScriptOutputProcessor

namespace eval ::ImageActionScriptOutputProcessor {
    proc process {imageActionScriptOutputInterface frame} {
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        $logUtil putF [string cat "Start - Processing at: " [jstr $imageActionScriptOutputInterface]] "ImageActionScriptOutputProcessor" [$commonStrings jget PROCESS]
        set imageTypes [$imageActionScriptOutputInterface getImageTypes]
        set vector [$imageTypes getVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set imageType [$vector get $index]
            set imageIOInterface [::InputImageIOInterfaceFactory::getInstance $imageType]
            $imageIOInterface save $frame
        }
    }
}


