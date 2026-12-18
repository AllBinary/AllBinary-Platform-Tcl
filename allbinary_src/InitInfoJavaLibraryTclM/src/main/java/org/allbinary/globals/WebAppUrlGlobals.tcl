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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UrlGlobalsInterface}

if {[info object isa class ::WebAppUrlGlobals]} {
    oo::define ::WebAppUrlGlobals superclass ::UrlGlobalsInterface
} else {
oo::class create ::WebAppUrlGlobals {
    superclass ::UrlGlobalsInterface
}
}

oo::define ::WebAppUrlGlobals {
    method initDefaults_WebAppUrlGlobals {} {
        my variable path isWebappPathSet
        set path {}
        set isWebappPathSet false
    }
    method initFields_WebAppUrlGlobals {} {
        
        my jset isWebappPathSet false
        return
    }

    constructor {} {
        my initDefaults_WebAppUrlGlobals
        next
        my initFields_WebAppUrlGlobals
    }
    

    method isTestingMode {} {
        return [[::InitInfo::getInstance] isTesting]
    }
    

    method getWebappPath {} {
        return [my jget path]
    }
    

    method setWebappPath {path} {
        set path $path
        my jset isWebappPathSet true
    }
    

    method getTestHtmlPath {} {
        return [[::InitInfo::getInstance] getTestHtmlPath]
    }
    

    method getMainPath {} {
        set mainPath [[::InitInfo::getInstance] getMainPath]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $mainPath]}]} {
            return $mainPath
        } elseif {[my jget isWebappPathSet]} {
            return [my getWebappPath]
        } else {
            ::error [jexception Exception "Webapp Path is not set"]
        }
    }
}
jregisterclass {org.allbinary.globals.WebAppUrlGlobals} ::WebAppUrlGlobals

namespace eval ::WebAppUrlGlobals {
}


