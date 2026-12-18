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

if {[info object isa class ::TransformInfoProperties]} {
    oo::define ::TransformInfoProperties superclass ::JObject
} else {
oo::class create ::TransformInfoProperties {
    superclass ::JObject
}
}

oo::define ::TransformInfoProperties {
    method initDefaults_TransformInfoProperties {} {
        my variable name label description objectFileName objectConfigFileName templateFileName
        set name {}
        set label {}
        set description {}
        set objectFileName {}
        set objectConfigFileName {}
        set templateFileName {}
    }
    method initFields_TransformInfoProperties {} {
        
        
        
        
        
        
        return
    }
    
    constructor {name label description objectFileName objectConfigFileName templateFileName} {
        my initDefaults_TransformInfoProperties
        next
        my jset name $name
        my jset label $label
        my jset description $description
        my jset objectFileName $objectFileName
        my jset templateFileName $templateFileName
        my jset objectConfigFileName $objectConfigFileName
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setDescription {value} {
        my jset description $value
    }
    

    method setViewFile {value} {
        my jset objectFileName $value
    }
    

    method setTemplateFile {value} {
        my jset templateFileName $value
    }
    

    method setObjectConfigFile {value} {
        my jset objectConfigFileName $value
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getLabel {} {
        return [my jget label]
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method getViewFile {} {
        return [my jget objectFileName]
    }
    

    method getTemplateFile {} {
        return [my jget templateFileName]
    }
    

    method getObjectConfigFile {} {
        return [my jget objectConfigFileName]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoProperties} ::TransformInfoProperties

namespace eval ::TransformInfoProperties {
}


