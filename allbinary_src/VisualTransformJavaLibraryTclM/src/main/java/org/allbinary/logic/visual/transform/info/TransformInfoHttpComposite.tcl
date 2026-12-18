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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::TransformInfoHttpComposite]} {
    oo::define ::TransformInfoHttpComposite superclass ::JObject
} else {
oo::class create ::TransformInfoHttpComposite {
    superclass ::JObject
}
}

oo::define ::TransformInfoHttpComposite {
    method initDefaults_TransformInfoHttpComposite {} {
        my variable logUtil commonStrings transformInfoInterface
        set logUtil {}
        set commonStrings {}
        set transformInfoInterface {}
    }
    method initFields_TransformInfoHttpComposite {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_TransformInfoHttpComposite
        next
        my initFields_TransformInfoHttpComposite
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset transformInfoInterface $transformInfoInterface
    }
    

    method getTransformInfoInterface {} {
        return [my jget transformInfoInterface]
    }
    

    method getWeblisketSession {} {
        return [::WeblisketSession new [my getPropertiesHashMap] [my getPageContext]]
    }
    

    method getPageContext {} {
        return [[my jget transformInfoInterface] getPageContext]
    }
    

    method getPropertiesHashMap {} {
        return [[my jget transformInfoInterface] getPropertiesHashMap]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite} ::TransformInfoHttpComposite

namespace eval ::TransformInfoHttpComposite {
}


