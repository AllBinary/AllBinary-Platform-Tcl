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

if {[info object isa class ::MediaDataFactory]} {
    oo::define ::MediaDataFactory superclass ::JObject
} else {
oo::class create ::MediaDataFactory {
    superclass ::JObject
}
}

oo::define ::MediaDataFactory {
    method initDefaults_MediaDataFactory {} {
        my variable AVI BMP CEL FITS FLI GBR GIF GIH JPG PIX PNG PNM PSD PSP PS SGI SWF TGA TIFF WMF
        set AVI {}
        set BMP {}
        set CEL {}
        set FITS {}
        set FLI {}
        set GBR {}
        set GIF {}
        set GIH {}
        set JPG {}
        set PIX {}
        set PNG {}
        set PNM {}
        set PSD {}
        set PSP {}
        set PS {}
        set SGI {}
        set SWF {}
        set TGA {}
        set TIFF {}
        set WMF {}
    }
    method initFields_MediaDataFactory {} {
        my jset AVI [::MediaData new "avi"]
        my jset BMP [::MediaData new "bmp"]
        my jset CEL [::MediaData new "cel"]
        my jset FITS [::MediaData new "fits"]
        my jset FLI [::MediaData new "fli"]
        my jset GBR [::MediaData new "gbr"]
        my jset GIF [::MediaData new "gif"]
        my jset GIH [::MediaData new "gih"]
        my jset JPG [::MediaData new "jpg"]
        my jset PIX [::MediaData new "pix"]
        my jset PNG [::MediaData new "png"]
        my jset PNM [::MediaData new "pnm"]
        my jset PSD [::MediaData new "psd"]
        my jset PSP [::MediaData new "psp"]
        my jset PS [::MediaData new "ps"]
        my jset SGI [::MediaData new "SGI"]
        my jset SWF [::MediaData new "swf"]
        my jset TGA [::MediaData new "tga"]
        my jset TIFF [::MediaData new "tiff"]
        my jset WMF [::MediaData new "wmf"]
        return
    }

    constructor {} {
        my initDefaults_MediaDataFactory
        next
        my initFields_MediaDataFactory
    }
    
}
jregisterclass {org.allbinary.logic.visual.media.MediaDataFactory} ::MediaDataFactory

namespace eval ::MediaDataFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MediaDataFactory new]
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
        return [::MediaDataFactory::staticGet_instance]
    }
}


