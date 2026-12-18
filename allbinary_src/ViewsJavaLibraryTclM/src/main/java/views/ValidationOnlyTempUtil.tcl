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
# package views

#Replace when validation node is added
if {[info object isa class ::ValidationOnlyTempUtil]} {
    oo::define ::ValidationOnlyTempUtil superclass ::JObject
} else {
oo::class create ::ValidationOnlyTempUtil {
    superclass ::JObject
}
}

oo::define ::ValidationOnlyTempUtil {
    method initDefaults_ValidationOnlyTempUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ValidationOnlyTempUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ValidationOnlyTempUtil
        next
        my initFields_ValidationOnlyTempUtil
    }
    

    method view {validationComponentInterface} {
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "View Name: " [[$validationComponentInterface getTransformInfoInterface] getName]] [self] "view()"
            }
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.ValidationOnlyTempUtil} ::ValidationOnlyTempUtil

namespace eval ::ValidationOnlyTempUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ValidationOnlyTempUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ValidationOnlyTempUtil::staticGet_instance]
    }
}


