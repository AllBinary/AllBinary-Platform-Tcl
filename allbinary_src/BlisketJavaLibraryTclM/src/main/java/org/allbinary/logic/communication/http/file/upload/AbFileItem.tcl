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

if {[info object isa class ::AbFileItem]} {
    oo::define ::AbFileItem superclass ::JObject
} else {
oo::class create ::AbFileItem {
    superclass ::JObject
}
}

oo::define ::AbFileItem {
    method initDefaults_AbFileItem {} {
        my variable logUtil commonStrings name fieldName byteArray
        set logUtil {}
        set commonStrings {}
        set name {}
        set fieldName {}
        set byteArray {}
    }
    method initFields_AbFileItem {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {name fieldName byteArray} {
        my initDefaults_AbFileItem
        next
        my initFields_AbFileItem
        my jset name $name
        my jset fieldName $fieldName
        my jset byteArray $byteArray
    }
    

    method getInputStream {} {
        ::error [jexception IOException [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method getContentType {} {
        return {}
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method isInMemory {} {
        return true
    }
    

    method getSize {} {
        return [[my jget byteArray] length]
    }
    

    method get {} {
        return [my jget byteArray]
    }
    
    method getString {args} {
        if {[llength $args] == 1} {
            lassign $args encoding
        return [jfromchars [my jget byteArray] $encoding]
            return
        }
        if {[llength $args] == 0} {
        try {
            return [[::FileItemUtil::getInstance] getString [my jget byteArray]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getString" $e
            }
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
            return
        }
        return [next {*}$args]
    }
    
    
    method write {args} {
        if {[llength $args] == 1 && [joverload $args {File}]} {
            lassign $args file
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbFile}]} {
            lassign $args file
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
            return
        }
        return [next {*}$args]
    }
    
    

    method delete {} {
        ::ForcedLogUtil::log [[my jget commonStrings] jget NOT_IMPLEMENTED] "delete()"
    }
    

    method getFieldName {} {
        return [my jget fieldName]
    }
    

    method setFieldName {name} {
        my jset fieldName $name
    }
    

    method isFormField {} {
        if {[[::StringValidationUtil::getInstance] isEmpty [my jget fieldName]]} {
            return false
        } else {
            return true
        }
    }
    

    method setFormField {state} {
    }
    

    method getOutputStream {} {
        ::error [jexception IOException [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method getHeaders {} {
        ::error [jexception RuntimeException [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method setHeaders {fih} {
        ::error [jexception RuntimeException [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.AbFileItem} ::AbFileItem {::FileItem}

namespace eval ::AbFileItem {
}


