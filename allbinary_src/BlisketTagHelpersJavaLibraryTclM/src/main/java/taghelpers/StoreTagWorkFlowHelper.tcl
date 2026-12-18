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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::StoreTagWorkFlowHelper]} {
    oo::define ::StoreTagWorkFlowHelper superclass ::TagHelper
} else {
oo::class create ::StoreTagWorkFlowHelper {
    superclass ::TagHelper
}
}

oo::define ::StoreTagWorkFlowHelper {
    method initDefaults_StoreTagWorkFlowHelper {} {
        my variable logUtil abeClientInformation storeWorkFlowInterface
        set logUtil {}
        set abeClientInformation {}
        set storeWorkFlowInterface {}
    }
    method initFields_StoreTagWorkFlowHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_StoreTagWorkFlowHelper
        next
        my initFields_StoreTagWorkFlowHelper
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
            [my jget logUtil] putF [string cat "Properties: " [jstr $hashMap]] [self] "StoreTagWorkFlowHelper()"
        }
        my jset storeWorkFlowInterface [[::StoreTagWorkFlowFactory::getInstance] getInstance [my jget abeClientInformation] $hashMap $pageContext]
    }
    

    method process {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF "Process" [self] [[my jget commonStrings] jget PROCESS]
            }
            return [[my jget storeWorkFlowInterface] process]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to process workflow: "
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {taghelpers.StoreTagWorkFlowHelper} ::StoreTagWorkFlowHelper

namespace eval ::StoreTagWorkFlowHelper {
}


