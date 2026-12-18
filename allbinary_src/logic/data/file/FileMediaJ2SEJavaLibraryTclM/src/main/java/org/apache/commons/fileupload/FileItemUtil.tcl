# Generated Code Do Not Modify
# package org.apache.commons.fileupload

if {[info object isa class ::FileItemUtil]} {
    oo::define ::FileItemUtil superclass ::JObject
} else {
oo::class create ::FileItemUtil {
    superclass ::JObject
}
}

oo::define ::FileItemUtil {
    method initDefaults_FileItemUtil {} {
        my variable logUtil DEFAULT_CHARSET
        set logUtil {}
        set DEFAULT_CHARSET {}
    }
    method initFields_FileItemUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset DEFAULT_CHARSET "ISO-8859-1"
        return
    }

    constructor {} {
        my initDefaults_FileItemUtil
        next
        my initFields_FileItemUtil
    }
    
    
    method getString {args} {
        if {[llength $args] == 1 && [joverload $args {array_BYTE}]} {
            lassign $args byteArray
        return [jfromchars $byteArray [my jget DEFAULT_CHARSET]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {FileItemStream}]} {
            lassign $args fileItem
        return [jfromchars [my getBytes $fileItem] [my jget DEFAULT_CHARSET]]
            return
        }
        return [next {*}$args]
    }
    
    

    method getBytes {fileItem} {
        my variable logUtil
        set streamUtil [::StreamUtil::getInstance]
        set inputStream {}
        set outputStream {}
        try {
            set inputStream [$fileItem openStream]
            set outputStream [::ByteArrayOutputStream new]
            if {[$fileItem isFormField]} {
                $logUtil putF [string cat "FileItemStream FieldName: " [jstr [$fileItem getFieldName]]] [self] "write()"
            } else {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Uploaded File FieldName: "
                $stringBuffer append [$fileItem getFieldName]
                $stringBuffer append " name = "
                $stringBuffer append [$fileItem getName]
                $logUtil putF [jstr $stringBuffer] [self] "write()"
            }
            set outputStream [$streamUtil get $inputStream $outputStream [jarray 16384 0 {BYTE}]]
            return [$outputStream toByteArray]
        } finally {
            $streamUtil close $outputStream
            $streamUtil close $inputStream
        }
    }
    

    method write {fileItem file} {
        $fileItem write [::AbFileNativeUtil::get $file]
    }
}
jregisterclass {org.apache.commons.fileupload.FileItemUtil} ::FileItemUtil

namespace eval ::FileItemUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileItemUtil new]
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
        return [::FileItemUtil::staticGet_instance]
    }
}


