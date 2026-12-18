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
# package tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoTag}

if {[info object isa class ::TransformTag]} {
    oo::define ::TransformTag superclass ::TransformInfoTag
} else {
oo::class create ::TransformTag {
    superclass ::TransformInfoTag
}
}

oo::define ::TransformTag {
    method initDefaults_TransformTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_TransformTag
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TransformTag_1 {*}$jctorArgs]
                next [::ViewHelperFactory new]
                my initFields_TransformTag
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs tagHelperFactoryInterface
                lappend jctorCalls [list jctor_TransformTag_2 {*}$jctorArgs]
                next $tagHelperFactoryInterface
                my initFields_TransformTag
                break
            }
            ::error "No matching TransformTag constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformTag_1 {} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method jctor_TransformTag_2 {tagHelperFactoryInterface} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method view {} {
        try {
            set result [[[jclassname [my getHelper]] getMethod "view" {}] invoke [my getHelper] {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                $logUtil putF [string cat "Creating with: \n" [jstr [my getPropertiesHashMap]]] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "ViewTag Start For: "
                $stringBuffer append [my getName]
                $stringBuffer append "\nViewFile: "
                $stringBuffer append [my getObjectFile]
                $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            my setHelper
            [[my jget pageContext] getOut] print [my view]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                $logUtil putF "Tag End" [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            return [::TransformInfoTag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::TransformInfoTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.TransformTag} ::TransformTag

namespace eval ::TransformTag {
}


