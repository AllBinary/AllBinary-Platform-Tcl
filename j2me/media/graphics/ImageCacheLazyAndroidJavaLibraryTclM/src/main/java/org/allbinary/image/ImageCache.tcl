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
# package org.allbinary.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageCacheBase}

if {[info object isa class ::ImageCache]} {
    oo::define ::ImageCache superclass ::ImageCacheBase
} else {
oo::class create ::ImageCache {
    superclass ::ImageCacheBase
}
}

oo::define ::ImageCache {
    method initDefaults_ImageCache {} {
        my variable logUtil commonStrings systemWrapper tsUtil
        set logUtil {}
        set commonStrings {}
        set systemWrapper {}
        set tsUtil {}
    }
    method initFields_ImageCache {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset systemWrapper [::ABSystemWrapper::getInstance]
        my jset tsUtil [::TsUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_ImageCache
        next
        my initFields_ImageCache
    }
    
    method get {args} {
        if {[llength $args] == 3} {
            lassign $args caller width height
        set foundIndex [my getIndexWH $width $height]
        set image [my getFromAvailable $foundIndex $width $height]
        if {[expr {$image eq [::NullImage::staticGet_NULL_IMAGE]}]} {
            my jset volume [expr {[my jget volume] + [jint [expr {$width * $height}]]}]
            if {[expr {[my jget volume] > 32000}]} {
                [my jget tsUtil] gc
                my jset volume 0
            }
            set image [my createImage $caller $width $height]
            if {[expr {$foundIndex == [expr {-1}]}]} {
                set foundIndex [my jget nextIndex]
                [my jget widths] set [my jget nextIndex] $width
                [my jget heights] set [my jget nextIndex] $height
                my jpostinc nextIndex 1
            }
            [[my jget listOfList] get $foundIndex] add $image
        }
        return $image
            return
        }
        if {[llength $args] == 1} {
            lassign $args key
        my variable logUtil commonStrings tsUtil
        set resourceUtil [::ResourceUtil::getInstance]
        set resourceId [$resourceUtil getResourceId $key]
        set image [my getImage $resourceId]
        if {[expr {$image eq [::NullImage::staticGet_NULL_IMAGE]}]} {
            set inputStream {}
            try {
                $logUtil putF [::Memory::getInfo] [self] [$commonStrings jget GET]
                set image [my createImage $key $inputStream]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put "Exception: Trying Again After GC" [self] [$commonStrings jget GET] $e
                $logUtil putF [jstr [[[::StringMaker new] append "InputStream: "] append [jstr $inputStream]]] [self] [$commonStrings jget GET]
                $tsUtil gc
                $tsUtil gc
                $logUtil putF [::Memory::getInfo] [self] [$commonStrings jget GET]
                ::Thread::sleep 100
                set image [my createImage $key $inputStream]
            }
            [my jget hashtable] put $resourceId $image
        }
        return $image
            return
        }
        return [next {*}$args]
    }
    
    

    method getIndex {key} {
        set gdResources [::GDResources::getInstance]
        set resourceStringArray [$gdResources jget resourceStringArray]
        set size [$resourceStringArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[$resourceStringArray get $index] eq $key}]} {
                return $index
            }
        }
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "unable to find key: "] append [[::StringUtil::getInstance] toString1 $key]]] [self] [[my jget commonStrings] jget RUN]
        ::error [jexception RuntimeException {}]
    }
    
    method createImage {args} {
        if {[llength $args] == 2} {
            lassign $args key inputStream
        return [::Image::createImageLater $key [expr {-1}] [expr {-1}]]
            return
        }
        return [next {*}$args]
    }
    

    method isLazy {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.image.ImageCache} ::ImageCache

namespace eval ::ImageCache {
    variable NULL_IMAGE_CACHEValue {}
    variable NULL_IMAGE_CACHESet 0
    proc staticGet_NULL_IMAGE_CACHE {} {
        variable NULL_IMAGE_CACHEValue
        variable NULL_IMAGE_CACHESet
        if {!$NULL_IMAGE_CACHESet} {
            set NULL_IMAGE_CACHESet 1
            set NULL_IMAGE_CACHEValue [::ImageCache new]
        }
        return $NULL_IMAGE_CACHEValue
    }
    proc staticSet_NULL_IMAGE_CACHE {value} {
        variable NULL_IMAGE_CACHEValue
        variable NULL_IMAGE_CACHESet
        set NULL_IMAGE_CACHESet 1
        set NULL_IMAGE_CACHEValue $value
    }
}


