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

if {[info object isa class ::ViewHelper]} {
    oo::define ::ViewHelper superclass ::JObject
} else {
oo::class create ::ViewHelper {
    superclass ::JObject
}
}

oo::define ::ViewHelper {
    method initDefaults_ViewHelper {} {
        my variable logUtil commonStrings abeClientInformation componentInterface NO_TYPE
        set logUtil {}
        set commonStrings {}
        set abeClientInformation {}
        set componentInterface {}
        set NO_TYPE 0
    }
    method initFields_ViewHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        my jset NO_TYPE 0
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_ViewHelper
        next
        my initFields_ViewHelper
        my jset componentInterface [[::TransformFactory::getInstance] getInstance [my jget abeClientInformation] $hashMap $pageContext]
    }
    

    method getTypeId {} {
        return [my jget NO_TYPE]
    }
    

    method view {} {
        my variable componentInterface
        try {
            return [$componentInterface view]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to View: "
            if {[expr {$componentInterface ne {}}]} {
                set error [string cat $error [jstr [jclassname $componentInterface]]]
            } else {
                set error [string cat $error [jstr "Unknown"]]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method toXmlDoc {} {
        my variable componentInterface
        try {
            ::error [jexception Exception [string cat "Hmm: " [jstr [[$componentInterface getTransformDocumentInterface] getDoc]]]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to View: "
            if {[expr {$componentInterface ne {}}]} {
                set error [string cat $error [jstr [jclassname $componentInterface]]]
            } else {
                set error [string cat $error [jstr "Unknown"]]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method getViewObject {} {
        return [my jget componentInterface]
    }
    

    method getTransformInfoInterface {} {
        return [[my jget componentInterface] getTransformInfoInterface]
    }
    

    method getTransformDocumentInterface {} {
        return {}
    }
    

    method setTransformDocumentInterface {viewDocumentInterface} {
        return
    }
}
jregisterclass {taghelpers.ViewHelper} ::ViewHelper {::TransformInterface}

namespace eval ::ViewHelper {
}


