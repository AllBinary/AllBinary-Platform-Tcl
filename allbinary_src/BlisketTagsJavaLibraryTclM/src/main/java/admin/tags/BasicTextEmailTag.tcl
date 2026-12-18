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

if {[info object isa class ::BasicTextEmailTag]} {
    oo::define ::BasicTextEmailTag superclass ::CustomTagSupport
} else {
oo::class create ::BasicTextEmailTag {
    superclass ::CustomTagSupport
}
}

oo::define ::BasicTextEmailTag {
    method initDefaults_BasicTextEmailTag {} {
        my variable logUtil subject body
        set logUtil {}
        set subject {}
        set body {}
    }
    method initFields_BasicTextEmailTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_BasicTextEmailTag
        next
        my initFields_BasicTextEmailTag
    }
    

    method setSubject {value} {
        my jset subject $value
    }
    

    method setBody {value} {
        my jset body $value
    }
    

    method send {} {
        try {
            set propertiesHashMap [[::StdUtil::getInstance] createHashMap]
            $propertiesHashMap put "Subject" [my jget subject]
            $propertiesHashMap put "Body" [my jget body]
            set anyType [[::BasicTextEmailHelperFactory new] getInstance $propertiesHashMap [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "send" {}]
            $method invoke $anyType {}
            return "Email Sent"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to Send Email."
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "send()" $e
            }
            return $error
        }
    }
    

    method doStartTag {} {
        try {
            [[my jget pageContext] getOut] print [my send]
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.BasicTextEmailTag} ::BasicTextEmailTag

namespace eval ::BasicTextEmailTag {
}


