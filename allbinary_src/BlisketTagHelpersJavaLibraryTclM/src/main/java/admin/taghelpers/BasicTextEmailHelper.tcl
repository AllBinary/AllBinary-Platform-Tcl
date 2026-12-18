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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::BasicTextEmailHelper]} {
    oo::define ::BasicTextEmailHelper superclass ::TagHelper
} else {
oo::class create ::BasicTextEmailHelper {
    superclass ::TagHelper
}
}

oo::define ::BasicTextEmailHelper {
    method initDefaults_BasicTextEmailHelper {} {
        my variable abeClientInformation hashMap pageContext
        set abeClientInformation {}
        set hashMap {}
        set pageContext {}
    }
    method initFields_BasicTextEmailHelper {} {
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_BasicTextEmailHelper
        next
        my initFields_BasicTextEmailHelper
        my jset pageContext $pageContext
        my jset hashMap $hashMap
    }
    

    method send {} {
        my variable hashMap
        set adminEmailSubject [$hashMap get "Subject"]
        set adminEmailTextBody [$hashMap get "Body"]
        set adminBasicEmailInfo [::AdminEmailInfo new $adminEmailSubject $adminEmailTextBody]
        set adminEmailInfo [::EmailInfo new $adminBasicEmailInfo]
        set adminUserEmailEventHandler [[::AdminUserEmailEventHandlerSingletons::getInstance] getInstance [my jget abeClientInformation] [::UserEmailEventNameData::staticGet_INSTALLER]]
        $adminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_INSTALLER] $adminEmailInfo
    }
}
jregisterclass {admin.taghelpers.BasicTextEmailHelper} ::BasicTextEmailHelper

namespace eval ::BasicTextEmailHelper {
}


