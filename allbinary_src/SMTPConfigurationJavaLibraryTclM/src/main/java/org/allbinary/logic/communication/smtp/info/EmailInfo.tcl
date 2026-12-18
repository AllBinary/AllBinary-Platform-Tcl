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

if {[info object isa class ::EmailInfo]} {
    oo::define ::EmailInfo superclass ::JObject
} else {
oo::class create ::EmailInfo {
    superclass ::JObject
}
}

oo::define ::EmailInfo {
    method initDefaults_EmailInfo {} {
        my variable logUtil basicEmailInfo htmlAttachment contentBase
        set logUtil {}
        set basicEmailInfo {}
        set htmlAttachment {}
        set contentBase {}
    }
    method initFields_EmailInfo {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_EmailInfo
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs basicEmailInfo
                lappend jctorCalls [list jctor_EmailInfo_1 {*}$jctorArgs]
                next 
                my initFields_EmailInfo
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs basicEmailInfo htmlAttachment contentBase
                lappend jctorCalls [list jctor_EmailInfo_2 {*}$jctorArgs]
                next 
                my initFields_EmailInfo
                break
            }
            ::error "No matching EmailInfo constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_EmailInfo_1 {basicEmailInfo} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        }
        my init $basicEmailInfo {} {}
    }
    
    method jctor_EmailInfo_2 {basicEmailInfo htmlAttachment contentBase} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget CONSTRUCTOR]
        }
        my init $basicEmailInfo {} {}
    }
    

    method init {basicEmailInfo htmlAttachment contentBase} {
        my jset basicEmailInfo $basicEmailInfo
        my jset htmlAttachment $htmlAttachment
        my jset contentBase $contentBase
    }
    

    method getBasicEmailInfo {} {
        return [my jget basicEmailInfo]
    }
    

    method getHtmlAttachment {} {
        return [my jget htmlAttachment]
    }
    

    method getContentBase {} {
        return [my jget contentBase]
    }
    

    method toString {} {
        return [string cat "Email Info: \n " [jstr [my getBasicEmailInfo]]]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.info.EmailInfo} ::EmailInfo

namespace eval ::EmailInfo {
}


