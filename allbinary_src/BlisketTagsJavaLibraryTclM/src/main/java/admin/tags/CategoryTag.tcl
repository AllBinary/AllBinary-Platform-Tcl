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

if {[info object isa class ::CategoryTag]} {
    oo::define ::CategoryTag superclass ::TableTag
} else {
oo::class create ::CategoryTag {
    superclass ::TableTag
}
}

oo::define ::CategoryTag {
    method initDefaults_CategoryTag {} {
        my variable logUtil xsl
        set logUtil {}
        set xsl {}
    }
    method initFields_CategoryTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_CategoryTag
        next
        my initFields_CategoryTag
        my setTagHelperFactory [::CategoryHelperFactory new]
        my setTagRequestHelperFactory [::CategoryRequestHelperFactory new]
    }
    

    method setXsl {value} {
        my jset xsl $value
    }
    

    method viewCategory {} {
        try {
            set anyType [[::CategoryRequestHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "viewCategory" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method viewCategories {} {
        try {
            set anyType [[::CategoryRequestHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "viewCategories" {}]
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
                    [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget TEMPLATEFILENAME] [my jget xsl]
                    if {[expr {[[my getCommand] compareTo [[::CategoryData::getInstance] jget VIEW]] == 0}]} {
                        set output [my viewCategory]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print $output
                        }
                    } elseif {[expr {[[my getCommand] compareTo [[::CategoryData::getInstance] jget VIEW]] == 0}]} {
                        set output [my viewCategories]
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
jregisterclass {admin.tags.CategoryTag} ::CategoryTag

namespace eval ::CategoryTag {
}


