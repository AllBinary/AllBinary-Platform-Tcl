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
# package org.allbinary.logic.communication.smtp.info

if {[info object isa class ::BasicEmailInfo]} {
    oo::define ::BasicEmailInfo superclass ::JObject
} else {
oo::class create ::BasicEmailInfo {
    superclass ::JObject
}
}

oo::define ::BasicEmailInfo {
    method initDefaults_BasicEmailInfo {} {
        my variable logUtil subject textBody emailServerConfigurationInterface
        set logUtil {}
        set subject {}
        set textBody {}
        set emailServerConfigurationInterface {}
    }
    method initFields_BasicEmailInfo {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {subject textBody} {
        my initDefaults_BasicEmailInfo
        next
        my initFields_BasicEmailInfo
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        }
        my jset subject $subject
        my jset textBody $textBody
    }
    

    method getSubject {} {
        return [my jget subject]
    }
    

    method getTextBody {} {
        return [my jget textBody]
    }
    

    method getEmailServerConfigurationInterface {} {
        return [my jget emailServerConfigurationInterface]
    }
    

    method setEmailServerConfigurationInterface {emailServerConfigurationInterface} {
        my jset emailServerConfigurationInterface $emailServerConfigurationInterface
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jstr [my getEmailServerConfigurationInterface]]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "Subject: \n"
        $stringBuffer append [my getSubject]
        $stringBuffer append "\nText Body: \n"
        $stringBuffer append [my getTextBody]
        return [jstr $stringBuffer]
    }
    

    method init {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.info.BasicEmailInfo} ::BasicEmailInfo

namespace eval ::BasicEmailInfo {
}


