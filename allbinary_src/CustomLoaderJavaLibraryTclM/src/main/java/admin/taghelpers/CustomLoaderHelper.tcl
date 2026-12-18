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
# package admin.taghelpers

if {[info object isa class ::CustomLoaderHelper]} {
    oo::define ::CustomLoaderHelper superclass ::JObject
} else {
oo::class create ::CustomLoaderHelper {
    superclass ::JObject
}
}

oo::define ::CustomLoaderHelper {
    method initDefaults_CustomLoaderHelper {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_CustomLoaderHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_CustomLoaderHelper
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs hashMap pageContext
                lappend jctorCalls [list jctor_CustomLoaderHelper_1 {*}$jctorArgs]
                next 
                my initFields_CustomLoaderHelper
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_CustomLoaderHelper_2 {*}$jctorArgs]
                next 
                my initFields_CustomLoaderHelper
                break
            }
            ::error "No matching CustomLoaderHelper constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CustomLoaderHelper_1 {hashMap pageContext} {
    }
    
    method jctor_CustomLoaderHelper_2 {} {
    }
    

    method getWebappPath {} {
        try {
            return [::URLGLOBALS::getWebappPath]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return {}
        }
    }
    

    method setWebappPath {path} {
        try {
            set urlGlobals [::AppUrlGlobals new]
            $urlGlobals setWebappPath $path
            ::URLGLOBALS::init $urlGlobals
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setWebappPath()" $e
            }
        }
    }
}
jregisterclass {admin.taghelpers.CustomLoaderHelper} ::CustomLoaderHelper

namespace eval ::CustomLoaderHelper {
}


