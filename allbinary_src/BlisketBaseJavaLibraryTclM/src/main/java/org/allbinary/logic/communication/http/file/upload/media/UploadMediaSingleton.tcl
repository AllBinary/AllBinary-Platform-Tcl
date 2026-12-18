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
# package org.allbinary.logic.communication.http.file.upload.media

if {[info object isa class ::UploadMediaSingleton]} {
    oo::define ::UploadMediaSingleton superclass ::JObject
} else {
oo::class create ::UploadMediaSingleton {
    superclass ::JObject
}
}

oo::define ::UploadMediaSingleton {
    method initDefaults_UploadMediaSingleton {} {
        my variable logUtil commonStrings readerFileTypesHashMap writerFileTypesHashMap
        set logUtil {}
        set commonStrings {}
        set readerFileTypesHashMap {}
        set writerFileTypesHashMap {}
    }
    method initFields_UploadMediaSingleton {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_UploadMediaSingleton
        next
        my initFields_UploadMediaSingleton
        my jset readerFileTypesHashMap [[::StdUtil::getInstance] createHashMap]
        my jset writerFileTypesHashMap [[::StdUtil::getInstance] createHashMap]
        set hashMap [::MediaData::toHashMap]
        set set [$hashMap keySet]
        set mediaDataNameArray [$set toArray]
        set size [$mediaDataNameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set mediaDataName [$mediaDataNameArray get $index]
            set mediaData [$hashMap get $mediaDataName]
            [my jget readerFileTypesHashMap] put [$mediaData getName] [$mediaData getType]
        }
        set mediaIOUtil [::MediaIOUtil::getInstance]
        set RESIZABLE_MEDIA [[::MediaTypeData::getInstance] jget RESIZABLE_MEDIA]
        set readerFileTypes [$mediaIOUtil getReaderFormatNames]
        for {set index 0} {[expr {$index < [$readerFileTypes length]}]} {jpostincr index 1} {
            [my jget readerFileTypesHashMap] put [$readerFileTypes get $index] $RESIZABLE_MEDIA
        }
        set writerFileTypes [$mediaIOUtil getWriterFormatNames]
        for {set index 0} {[expr {$index < [$writerFileTypes length]}]} {jpostincr index 1} {
            [my jget writerFileTypesHashMap] put [$writerFileTypes get $index] $RESIZABLE_MEDIA
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Supported Media Readers: "
            $stringBuffer append [jstr [my jget readerFileTypesHashMap]]
            $stringBuffer append " Writers: "
            $stringBuffer append [jstr [my jget writerFileTypesHashMap]]
            [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    

    method isReaderSupported {mediaFileType} {
        return [[my jget readerFileTypesHashMap] containsKey $mediaFileType]
    }
    

    method isWriterSupported {mediaFileType} {
        return [[my jget readerFileTypesHashMap] containsKey $mediaFileType]
    }
    

    method isSupported {mediaFileType} {
        return [expr {[my isReaderSupported $mediaFileType] && [my isWriterSupported $mediaFileType]}]
    }
    
    method isMedia {args} {
        if {[llength $args] == 2} {
            lassign $args mediaFileType aMediaType
        return [expr {[my isReaderMedia $mediaFileType $aMediaType] && [my isWriterMedia $mediaFileType $aMediaType]}]
            return
        }
        if {[llength $args] == 3} {
            lassign $args mediaFileType aMediaType hashMap
        if {[$hashMap containsKey $mediaFileType]} {
            set mediaType [$hashMap get $mediaFileType]
            if {[expr {[jcompareto $mediaType $aMediaType] == 0}]} {
                return true
            } else {
                return false
            }
        } else {
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method isReaderMedia {mediaFileType aMediaType} {
        return [my isMedia $mediaFileType $aMediaType [my jget readerFileTypesHashMap]]
    }
    

    method isWriterMedia {mediaFileType aMediaType} {
        return [my isMedia $mediaFileType $aMediaType [my jget writerFileTypesHashMap]]
    }
    
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton} ::UploadMediaSingleton

namespace eval ::UploadMediaSingleton {
    variable uploadMediaValue {}
    variable uploadMediaSet 0
    proc staticGet_uploadMedia {} {
        variable uploadMediaValue
        variable uploadMediaSet
        if {!$uploadMediaSet} {
            set uploadMediaSet 1
            set uploadMediaValue {}
        }
        return $uploadMediaValue
    }
    proc staticSet_uploadMedia {value} {
        variable uploadMediaValue
        variable uploadMediaSet
        set uploadMediaSet 1
        set uploadMediaValue $value
    }
    proc getInstance {} {
        if {[expr {[::UploadMediaSingleton::staticGet_uploadMedia] eq {}}]} {
            ::UploadMediaSingleton::staticSet_uploadMedia [::UploadMediaSingleton new]
        }
        return [::UploadMediaSingleton::staticGet_uploadMedia]
    }
}


