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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::StaticPagesTag]} {
    oo::define ::StaticPagesTag superclass ::TableTag
} else {
oo::class create ::StaticPagesTag {
    superclass ::TableTag
}
}

oo::define ::StaticPagesTag {
    method initDefaults_StaticPagesTag {} {
        my variable logUtil xslFile
        set logUtil {}
        set xslFile {}
    }
    method initFields_StaticPagesTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_StaticPagesTag
        next
        my initFields_StaticPagesTag
        my setTagHelperFactory [::StaticPagesHelperFactory new]
        my setTagRequestHelperFactory [::StaticPagesRequestHelperFactory new]
    }
    

    method setXsl {value} {
        my jset xslFile $value
    }
    

    method generateStaticPages {} {
        try {
            set anyType [[::StaticPagesRequestHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "generateStaticPages" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method makePublic {} {
        try {
            set anyType [[::StaticPagesRequestHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "makePublic" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[my isEnabled]} {
                if {[expr {[my getCommand] ne {}}]} {
                    if {[expr {[[my getCommand] compareTo [::SearchData::staticGet_GENERATESTATICPAGES]] == 0}]} {
                        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget TEMPLATEFILENAME] [my jget xslFile]
                        set output [my generateStaticPages]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print $output
                        }
                    } elseif {[expr {[[my getCommand] compareTo [::SearchData::staticGet_MAKEPUBLIC]] == 0}]} {
                        set output [my makePublic]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print $output
                        }
                    } else {
                        return [my [jsupermethod [self class] doStartTag]]
                    }
                }
            }
            return [::TableTag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::TableTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.StaticPagesTag} ::StaticPagesTag

namespace eval ::StaticPagesTag {
}


