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
# package views.compound
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::CompoundComponentView]} {
    oo::define ::CompoundComponentView superclass ::HttpStoreComponentView
} else {
oo::class create ::CompoundComponentView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::CompoundComponentView {
    method initDefaults_CompoundComponentView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CompoundComponentView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_CompoundComponentView
        next $transformInfoInterface
        my initFields_CompoundComponentView
    }
    

    method view {} {
        try {
            set success [::XmlDocumentHelper::toString1 [my getDoc]]
            set result [[::CompoundTransform new [my getTransformInfoInterface]] translate $success]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.compound.CompoundComponentView} ::CompoundComponentView

namespace eval ::CompoundComponentView {
}


