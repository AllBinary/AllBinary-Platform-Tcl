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
# package org.allbinary.business.context

if {[info object isa class ::AbContext]} {
    oo::define ::AbContext superclass ::JObject
} else {
oo::class create ::AbContext {
    superclass ::JObject
}
}

oo::define ::AbContext {
    method initDefaults_AbContext {} {
        my variable logUtil commonStrings propertiesHashMap pageContext
        set logUtil {}
        set commonStrings {}
        set propertiesHashMap {}
        set pageContext {}
    }
    method initFields_AbContext {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_AbContext
        next
        my initFields_AbContext
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset propertiesHashMap $propertiesHashMap
        my jset pageContext $pageContext
    }
    

    method getWeblisketSession {} {
        return [::WeblisketSession new [my jget propertiesHashMap] [my jget pageContext]]
    }
    

    method getPageContext {} {
        return [my jget pageContext]
    }
    

    method getPropertiesHashMap {} {
        return [my jget propertiesHashMap]
    }
}
jregisterclass {org.allbinary.business.context.AbContext} ::AbContext

namespace eval ::AbContext {
}


