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
# package org.allbinary.logic.communication.http.file.upload

if {[info object isa class ::HttpFileUploadUtil]} {
    oo::define ::HttpFileUploadUtil superclass ::JObject
} else {
oo::class create ::HttpFileUploadUtil {
    superclass ::JObject
}
}

oo::define ::HttpFileUploadUtil {
    method initDefaults_HttpFileUploadUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_HttpFileUploadUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_HttpFileUploadUtil
        next
        my initFields_HttpFileUploadUtil
    }
    

    method isValid {anyType} {
        if {[expr {[expr {$anyType ne {}}] && [expr {![jinstanceof $anyType ::String]}]}]} {
            if {[jinstanceof $anyType ::FileItem]} {
                return true
            } else {
                ::error [jexception Exception [string cat "Object Not Instance Of FileItem but is: " [::ClassUtil::viewAll $anyType [[::CommonSeps::getInstance] jget NEW_LINE]]]]
            }
        }
        return false
    }
    
    
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil} ::HttpFileUploadUtil

namespace eval ::HttpFileUploadUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HttpFileUploadUtil new]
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
        return [::HttpFileUploadUtil::staticGet_instance]
    }
    proc log {args} {
        if {[llength $args] == 1 && [joverload $args {FileItemStream}]} {return [log_overload0 {*}$args]}
        if {[llength $args] == 1 && [joverload $args {FileItem}]} {return [log_overload1 {*}$args]}
        if {[llength $args] ni {1 1}} {::error [jexception NoSuchMethodError "log with [llength $args] arguments"]}
        ::error "No matching overload for log"
    }
    proc log_overload0 {fileItem} {
        set logUtil [::LogUtil::getInstance]
        set stringBuffer [::StringMaker new]
        set commonSeps [::CommonSeps::getInstance]
        $stringBuffer append "FileItem Log:"
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Content Type:"
        $stringBuffer append [$fileItem getContentType]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Field Name:"
        $stringBuffer append [$fileItem getFieldName]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Name:"
        $stringBuffer append [$fileItem getName]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Size:"
        $stringBuffer append " Not Calculated Yet"
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTP]]} {
            $logUtil putF [jstr $stringBuffer] [::HttpFileUploadUtil::getInstance] "log()"
        }
    }
    proc log_overload1 {fileItem} {
        set logUtil [::LogUtil::getInstance]
        set stringBuffer [::StringMaker new]
        set commonSeps [::CommonSeps::getInstance]
        $stringBuffer append "FileItem Log:"
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Content Type:"
        $stringBuffer append [$fileItem getContentType]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Field Name:"
        $stringBuffer append [$fileItem getFieldName]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Name:"
        $stringBuffer append [$fileItem getName]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append "Size:"
        $stringBuffer appendlong [$fileItem getSize]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            $logUtil putF [jstr $stringBuffer] [::HttpFileUploadUtil::getInstance] "log()"
        }
    }
}


