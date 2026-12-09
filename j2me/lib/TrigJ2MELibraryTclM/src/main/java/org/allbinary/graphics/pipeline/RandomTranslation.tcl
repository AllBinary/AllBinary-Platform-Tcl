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
# package org.allbinary.graphics.pipeline

if {[info object isa class ::RandomTranslation]} {
    oo::define ::RandomTranslation superclass ::JObject
} else {
oo::class create ::RandomTranslation {
    superclass ::JObject
}
}

oo::define ::RandomTranslation {
    method initDefaults_RandomTranslation {} {
    }
    method initFields_RandomTranslation {} {
        return
    }

    constructor {} {
        my initDefaults_RandomTranslation
        next
        my initFields_RandomTranslation
    }
    
}
jregisterclass {org.allbinary.graphics.pipeline.RandomTranslation} ::RandomTranslation

namespace eval ::RandomTranslation {
    proc getInstance {vector howMuch} {
        set myRandomFactory [::MyRandomFactory::getInstance]
        set x [expr {-[$myRandomFactory getNextInt $howMuch]}]
        set y [$myRandomFactory getNextInt $howMuch]
        set graphicsPipe [::BasicGraphicsPipeline new $vector]
        $graphicsPipe createMatrix
        $graphicsPipe translate $x $y
        return [$graphicsPipe getMatrix]
    }
}


