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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

if {[info object isa class ::LogoData]} {
    oo::define ::LogoData superclass ::JObject
} else {
oo::class create ::LogoData {
    superclass ::JObject
}
}

oo::define ::LogoData {
    method initDefaults_LogoData {} {
        my variable NAME IMAGEPATH IMAGEFILENAME IMAGE
        set NAME {}
        set IMAGEPATH {}
        set IMAGEFILENAME {}
        set IMAGE {}
    }
    method initFields_LogoData {} {
        my jset NAME "LOGO_NAME"
        my jset IMAGEPATH "LOGO_IMAGE_PATH"
        my jset IMAGEFILENAME "LOGO_IMAGE_FILE_NAME"
        my jset IMAGE "LOGO_IMAGE"
        return
    }
    
    
    constructor {} {
        my initDefaults_LogoData
        next
        my initFields_LogoData
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData} ::LogoData

namespace eval ::LogoData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogoData new]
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
        return [::LogoData::staticGet_instance]
    }
}


