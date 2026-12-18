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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTagSupport}

if {[info object isa class ::StoreFrontTag]} {
    oo::define ::StoreFrontTag superclass ::CustomTagSupport
} else {
oo::class create ::StoreFrontTag {
    superclass ::CustomTagSupport
}
}

oo::define ::StoreFrontTag {
    method initDefaults_StoreFrontTag {} {
        my variable logUtil command storeName propertiesHashMap
        set logUtil {}
        set command {}
        set storeName {}
        set propertiesHashMap {}
    }
    method initFields_StoreFrontTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_StoreFrontTag
        next
        my initFields_StoreFrontTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method getCurrentLocation {} {
        try {
            set anyType [[::StoreFrontHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "getCurrentLocation" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method getCurrentHomeLocation {} {
        try {
            set anyType [[::StoreFrontHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "getCurrentHomeLocation" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable command propertiesHashMap
        try {
            if {[expr {$command ne {}}]} {
                my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
                $propertiesHashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
                if {[expr {[jcompareto $command [::GLOBALS2::staticGet_GETCURRENTLOCATION]] == 0}]} {
                    [[my jget pageContext] getOut] print [my getCurrentLocation]
                } elseif {[expr {[jcompareto $command [::GLOBALS2::staticGet_GETCURRENTHOMELOCATION]] == 0}]} {
                    [[my jget pageContext] getOut] print [my getCurrentHomeLocation]
                }
            }
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.StoreFrontTag} ::StoreFrontTag

namespace eval ::StoreFrontTag {
}


