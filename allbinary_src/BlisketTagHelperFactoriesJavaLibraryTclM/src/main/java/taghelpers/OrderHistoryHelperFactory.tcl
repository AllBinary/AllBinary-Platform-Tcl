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

if {[info object isa class ::OrderHistoryHelperFactory]} {
    oo::define ::OrderHistoryHelperFactory superclass ::JObject
} else {
oo::class create ::OrderHistoryHelperFactory {
    superclass ::JObject
}
}

oo::define ::OrderHistoryHelperFactory {
    method initDefaults_OrderHistoryHelperFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_OrderHistoryHelperFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_OrderHistoryHelperFactory
        next
        my initFields_OrderHistoryHelperFactory
    }
    

    method getInstance {hashMap pageContext} {
        try {
            return [::OrderHistoryHelper new $hashMap $pageContext]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {taghelpers.OrderHistoryHelperFactory} ::OrderHistoryHelperFactory

namespace eval ::OrderHistoryHelperFactory {
}


