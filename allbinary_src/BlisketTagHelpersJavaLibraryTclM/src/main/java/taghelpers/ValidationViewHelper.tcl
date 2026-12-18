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
# package taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ViewHelper}

if {[info object isa class ::ValidationViewHelper]} {
    oo::define ::ValidationViewHelper superclass ::ViewHelper
} else {
oo::class create ::ValidationViewHelper {
    superclass ::ViewHelper
}
}

oo::define ::ValidationViewHelper {
    method initDefaults_ValidationViewHelper {} {
        my variable logUtil viewInterface
        set logUtil {}
        set viewInterface {}
    }
    method initFields_ValidationViewHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_ValidationViewHelper
        next $hashMap $pageContext
        my initFields_ValidationViewHelper
        my jset viewInterface [my getViewObject]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method isValid {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF "Started" [self] [[my jget commonStrings] jget IS_VALID]
            }
            return [[my jget viewInterface] isValid]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        try {
            return [[my jget viewInterface] validationInfo]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "validationInfo()" $e
            }
            return "Unknown Validation Error"
        }
    }
    

    method toValidationInfoDoc {} {
        try {
            return [[my jget viewInterface] toValidationInfoDoc]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toValidationInfoDoc()" $e
            }
            return {}
        }
    }
    

    method toValidationInfoNode {document} {
        try {
            return [[my jget viewInterface] toValidationInfoNode $document]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toValidationInfoNode()" $e
            }
            return {}
        }
    }
}
jregisterclass {taghelpers.ValidationViewHelper} ::ValidationViewHelper {::ValidationComponentInterface}

namespace eval ::ValidationViewHelper {
}


