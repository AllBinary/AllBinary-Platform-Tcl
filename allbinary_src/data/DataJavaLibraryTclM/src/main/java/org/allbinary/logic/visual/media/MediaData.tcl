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
# package org.allbinary.logic.visual.media

if {[info object isa class ::MediaData]} {
    oo::define ::MediaData superclass ::JObject
} else {
oo::class create ::MediaData {
    superclass ::JObject
}
}

oo::define ::MediaData {
    method initDefaults_MediaData {} {
        my variable name type extension
        set name {}
        set type {}
        set extension {}
    }
    method initFields_MediaData {} {
        
        
        
        return
    }
    
    constructor {a_Name} {
        my initDefaults_MediaData
        next
        my jset name $a_Name
        my jset extension [string cat "." [my jget name]]
        my jset type [[::MediaTypeData::getInstance] jget NOT_RESIZABLE_MEDIA]
        [::MediaData::staticGet_hashMap] put $a_Name [self]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method getExtension {} {
        return [my jget extension]
    }
    

    method isConvertableTo {mediaData} {
        if {[expr {[expr {[self] == [[::MediaDataFactory::getInstance] jget GIF]}] && [expr {$mediaData eq [[::MediaDataFactory::getInstance] jget JPG]}]}]} {
            return true
        }
        return false
    }
    

    method toString {} {
        return [my getName]
    }
    
    
    
}
jregisterclass {org.allbinary.logic.visual.media.MediaData} ::MediaData

namespace eval ::MediaData {
    variable hashMapValue {}
    variable hashMapSet 0
    proc staticGet_hashMap {} {
        variable hashMapValue
        variable hashMapSet
        if {!$hashMapSet} {
            set hashMapSet 1
            set hashMapValue [[::StdUtil::getInstance] createHashMap]
        }
        return $hashMapValue
    }
    proc staticSet_hashMap {value} {
        variable hashMapValue
        variable hashMapSet
        set hashMapSet 1
        set hashMapValue $value
    }
    proc get {a_Name} {
        set mediaData [[::MediaData::staticGet_hashMap] get $a_Name]
        if {[expr {$mediaData ne {}}]} {
            return $mediaData
        } else {
            ::error [jexception Exception "No Such MediaData"]
        }
    }
    proc getDefault {} {
        return [[::MediaDataFactory::getInstance] jget JPG]
    }
    proc toHashMap {} {
        return [::MediaData::staticGet_hashMap]
    }
}


