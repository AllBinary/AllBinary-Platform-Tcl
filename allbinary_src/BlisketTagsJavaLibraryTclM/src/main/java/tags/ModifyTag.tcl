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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HelperTag}

if {[info object isa class ::ModifyTag]} {
    oo::define ::ModifyTag superclass ::HelperTag
} else {
oo::class create ::ModifyTag {
    superclass ::HelperTag
}
}

oo::define ::ModifyTag {
    method initDefaults_ModifyTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ModifyTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {tagHelperFactoryInterface} {
        my initDefaults_ModifyTag
        next $tagHelperFactoryInterface
        my initFields_ModifyTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method insert {} {
        try {
            set helperClass [jclassname [my getHelper]]
            set method [$helperClass getMethod "insert" {}]
            set result [$method invoke [my getHelper] {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to insert"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        try {
            set helperClass [jclassname [my getHelper]]
            set method [$helperClass getMethod [[my jget commonStrings] jget delete] {}]
            set result [$method invoke [my getHelper] {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method update {} {
        try {
            set helperClass [jclassname [my getHelper]]
            set method [$helperClass getMethod "update" {}]
            set result [$method invoke [my getHelper] {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
    }
    

    method doStartTag {} {
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                set request [[my jget pageContext] getRequest]
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Command: "
                $stringBuffer append [my getCommand]
                $stringBuffer append " Request URI: "
                $stringBuffer append [$request getRequestURI]
                [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            }
            if {[expr {[my getCommand] ne {}}]} {
                my setHelper
                set commonStrings [::CommonStrings::getInstance]
                if {[expr {[[my getCommand] compareTo [$commonStrings jget INSERT]] == 0}]} {
                    set output [my insert]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                        [[my jget pageContext] getOut] print [string cat $output "<br />"]
                    }
                } elseif {[expr {[[my getCommand] compareTo [$commonStrings jget DELETE]] == 0}]} {
                    set output [my delete]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                        [[my jget pageContext] getOut] print [string cat $output "<br />"]
                    }
                } elseif {[expr {[[my getCommand] compareTo [$commonStrings jget UPDATE]] == 0}]} {
                    set output [my update]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                        [[my jget pageContext] getOut] print [string cat $output "<br />"]
                    }
                }
            }
            return [my jget EVAL_BODY_INCLUDE]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::HelperTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.ModifyTag} ::ModifyTag

namespace eval ::ModifyTag {
}


