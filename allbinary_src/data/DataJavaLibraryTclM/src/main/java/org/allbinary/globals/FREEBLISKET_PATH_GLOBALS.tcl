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
# package org.allbinary.globals

if {[info object isa class ::FREEBLISKET_PATH_GLOBALS]} {
    oo::define ::FREEBLISKET_PATH_GLOBALS superclass ::JObject
} else {
oo::class create ::FREEBLISKET_PATH_GLOBALS {
    superclass ::JObject
}
}

oo::define ::FREEBLISKET_PATH_GLOBALS {
    method initDefaults_FREEBLISKET_PATH_GLOBALS {} {
        my variable INSTALLPATH XSLPATH TEMPLATEPATH STYLEPATH THEMEPATH DBINITPATH LINEDATAPATH CONFIGURATIONPATH USERCONFIGURATIONPATH CONTEXTCONFIGURATIONPATH LICENSEERRORPAGE ERRORPAGE
        set INSTALLPATH {}
        set XSLPATH {}
        set TEMPLATEPATH {}
        set STYLEPATH {}
        set THEMEPATH {}
        set DBINITPATH {}
        set LINEDATAPATH {}
        set CONFIGURATIONPATH {}
        set USERCONFIGURATIONPATH {}
        set CONTEXTCONFIGURATIONPATH {}
        set LICENSEERRORPAGE {}
        set ERRORPAGE {}
    }
    method initFields_FREEBLISKET_PATH_GLOBALS {} {
        
        
        my jset TEMPLATEPATH [string cat "template" [[::AbPathData::getInstance] jget SEPARATOR]]
        my jset STYLEPATH [string cat [string cat [my jget TEMPLATEPATH] "style"] [[::AbPathData::getInstance] jget SEPARATOR]]
        my jset THEMEPATH [string cat [string cat [my jget STYLEPATH] "theme"] [[::AbPathData::getInstance] jget SEPARATOR]]
        my jset DBINITPATH [string cat [string cat [[::PATH_GLOBALS::getInstance] jget INIT_PATH] "db"] [[::AbPathData::getInstance] jget SEPARATOR]]
        my jset LINEDATAPATH [string cat [string cat [[::PATH_GLOBALS::getInstance] jget INIT_PATH] "lineData"] [[::AbPathData::getInstance] jget SEPARATOR]]
        
        
        
        my jset LICENSEERRORPAGE "LicensingError.jsp"
        my jset ERRORPAGE "Error.jsp"
        return
    }
    
    
    constructor {} {
        my initDefaults_FREEBLISKET_PATH_GLOBALS
        next
        my initFields_FREEBLISKET_PATH_GLOBALS
        set stringBuffer [::StringMaker new]
        $stringBuffer append "install"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        my jset INSTALLPATH [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        $stringBuffer append "views"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        my jset XSLPATH [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [my jget XSLPATH]
        $stringBuffer append "configuration"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        my jset CONFIGURATIONPATH [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [my jget CONFIGURATIONPATH]
        $stringBuffer append "user"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        my jset USERCONFIGURATIONPATH [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [my jget CONFIGURATIONPATH]
        $stringBuffer append "context"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        my jset CONTEXTCONFIGURATIONPATH [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
    }
}
jregisterclass {org.allbinary.globals.FREEBLISKET_PATH_GLOBALS} ::FREEBLISKET_PATH_GLOBALS

namespace eval ::FREEBLISKET_PATH_GLOBALS {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FREEBLISKET_PATH_GLOBALS new]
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
        return [::FREEBLISKET_PATH_GLOBALS::staticGet_instance]
    }
}


