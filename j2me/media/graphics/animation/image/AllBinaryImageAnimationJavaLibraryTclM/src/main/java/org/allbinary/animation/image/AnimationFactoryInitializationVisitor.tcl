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

if {[info object isa class ::AnimationFactoryInitializationVisitor]} {
    oo::define ::AnimationFactoryInitializationVisitor superclass ::JObject
} else {
oo::class create ::AnimationFactoryInitializationVisitor {
    superclass ::JObject
}
}

oo::define ::AnimationFactoryInitializationVisitor {
    method initDefaults_AnimationFactoryInitializationVisitor {} {
        my variable width height dx dy originalDx originalDy
        set width 0
        set height 0
        set dx 0
        set dy 0
        set originalDx 0
        set originalDy 0
    }
    method initFields_AnimationFactoryInitializationVisitor {} {
        
        
        
        
        
        
        return
    }

    constructor {} {
        my initDefaults_AnimationFactoryInitializationVisitor
        next
    }
    

    method visit {} {
    }
    

    method toString {} {
        set commonSeps [::CommonSeps::getInstance]
        set commonLabels [::CommonLabels::getInstance]
        set stringBuffer [::StringMaker new]
        [$stringBuffer append [[::PositionStrings::getInstance] jget DX_LABEL]] appendfloat [expr {double([my jget dx])}]
        [$stringBuffer append [[::PositionStrings::getInstance] jget DY_LABEL]] appendfloat [expr {double([my jget dy])}]
        $stringBuffer append [$commonLabels jget WIDTH_LABEL]
        $stringBuffer appendint [my jget width]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [$commonLabels jget HEIGHT_LABEL]
        $stringBuffer appendint [my jget height]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.animation.image.AnimationFactoryInitializationVisitor} ::AnimationFactoryInitializationVisitor

namespace eval ::AnimationFactoryInitializationVisitor {
}


