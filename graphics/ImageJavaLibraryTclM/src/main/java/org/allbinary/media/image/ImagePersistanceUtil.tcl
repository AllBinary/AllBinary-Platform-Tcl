# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.media.image

if {[info object isa class ::ImagePersistanceUtil]} {
    oo::define ::ImagePersistanceUtil superclass ::JObject
} else {
oo::class create ::ImagePersistanceUtil {
    superclass ::JObject
}
}

oo::define ::ImagePersistanceUtil {
    method initDefaults_ImagePersistanceUtil {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_ImagePersistanceUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ImagePersistanceUtil
        next
        my initFields_ImagePersistanceUtil
    }
    
    

    method saveWithBatik {file bufferedImage} {
        set batikPNGImageWriter [::PNGImageWriter new]
        set fileOutputStream [::AbFileOutputStream::createFromAbFile $file]
        try {
            $batikPNGImageWriter writeImage $bufferedImage $fileOutputStream
        } finally {
            $fileOutputStream flush
            [::StreamUtil::getInstance] close $fileOutputStream
        }
        [my jget logUtil] putF [string cat "Wrote Image: " [$file getAbsolutePath]] [self] [[my jget commonStrings] jget SAVE]
    }
    
    method saveWithImageIO {args} {
        if {[llength $args] == 2 && [joverload $args {String BufferedImage}]} {
            lassign $args filePath bufferedImage
        my saveWithImageIO [::File new $filePath] $bufferedImage
            return
        }
        if {[llength $args] == 2 && [joverload $args {File BufferedImage}]} {
            lassign $args file bufferedImage
        my variable logUtil commonStrings
        set writer {}
        set ios {}
        try {
            set iter [::ImageIO::getImageWritersByFormatName "jpeg"]
            if {[expr {![$iter hasNext]}]} {
                $logUtil putF "Unable to save image to jpeg file type." [self] [$commonStrings jget SAVE]
                return
            }
            set writer [$iter next]
            set ios [::ImageIO::createImageOutputStream $file]
            $writer setOutput $ios
            set iwp [$writer getDefaultWriteParam]
            $iwp setCompressionMode [::ImageWriteParam::staticGet_MODE_EXPLICIT]
            $iwp setCompressionQuality 0.95
            $writer write {} [::IIOImage new $bufferedImage {} {}] $iwp
            $logUtil putF [string cat "Wrote Image: " [$file getAbsolutePath]] [self] [$commonStrings jget SAVE]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget SAVE] $e
        } finally {
            try {
                if {[expr {$ios ne {}}]} {
                    $ios flush
                    try {
                        if {[expr {$ios ne {}}]} {
                            $logUtil putF [jstr $ios] $ios [$commonStrings jget CLOSE]
                            $ios close
                        }
                    } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                        $logUtil put [$commonStrings jget EXCEPTION] $ios [$commonStrings jget CLOSE] $e
                    }
                }
                if {[expr {$writer ne {}}]} {
                    $writer dispose
                }
            } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget SAVE] $e2
            }
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.media.image.ImagePersistanceUtil} ::ImagePersistanceUtil

namespace eval ::ImagePersistanceUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ImagePersistanceUtil new]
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
        return [::ImagePersistanceUtil::staticGet_instance]
    }
}


