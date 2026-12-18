# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

#import com.sun.imageio.plugins.common.ImageUtil;
if {[info object isa class ::MediaUtil]} {
    oo::define ::MediaUtil superclass ::JObject
} else {
oo::class create ::MediaUtil {
    superclass ::JObject
}
}

oo::define ::MediaUtil {
    method initDefaults_MediaUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_MediaUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_MediaUtil
        next
        my initFields_MediaUtil
    }
    

    method saveImageFile {originalImageFile newImageFileName category mediaData newWidth newHeight} {
        my variable logUtil
        if {[expr {[expr {$originalImageFile eq {}}] || [expr {![$originalImageFile isFile]}]}]} {
            ::error [jexception Exception "Original Image File Does Not Exist."]
        }
        set bufferedImage [::ImageIOUtil::read $originalImageFile]
        if {[expr {$bufferedImage eq {}}]} {
            ::error [jexception Exception "Unable to find ImageReader for this file."]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set hashMap [my getImageBufferPropertyHashMap $bufferedImage]
            $logUtil putF [string cat "Image Properties: " [jstr $hashMap]] [self] "saveImageFile()"
        }
        set imageFile [::AbFile::createAbFile [string cat $category $newImageFileName]]
        $imageFile createNewFile
        set imageUtil [::ImageUtil::getInstance]
        set newBufferedImage [$imageUtil createBufferedImageForSave $bufferedImage $newWidth $newHeight]
        set isWritten [::ImageIOUtil::write $newBufferedImage [$mediaData getName] $imageFile]
        if {[expr {!$isWritten}]} {
            ::error [jexception Exception "Unable to write."]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set commonLabels [::CommonLabels::getInstance]
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Get Path: "
            $stringBuffer append [$originalImageFile getPath]
            $stringBuffer append "\nNewImageFileName: "
            $stringBuffer append $newImageFileName
            $stringBuffer append "\nCategory: "
            $stringBuffer append $category
            $stringBuffer append "\nSave File Type: "
            $stringBuffer append [$mediaData getName]
            [$stringBuffer append "\nNew"] append [$commonLabels jget WIDTH_LABEL]
            $stringBuffer appendint $newWidth
            [$stringBuffer append "\nNew"] append [$commonLabels jget HEIGHT_LABEL]
            $stringBuffer appendint $newHeight
            $stringBuffer append "\nFile Length: "
            $stringBuffer appendlong [$originalImageFile length]
            $stringBuffer append "\nNew File Length: "
            $stringBuffer appendlong [$imageFile length]
            $logUtil putF [jstr $stringBuffer] [self] "saveImageFile()"
        }
    }
    
}
jregisterclass {org.allbinary.logic.visual.media.MediaUtil} ::MediaUtil

namespace eval ::MediaUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MediaUtil new]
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
        return [::MediaUtil::staticGet_instance]
    }
    proc getImageBufferPropertyHashMap {bufferedImage} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set propertyStringArray [$bufferedImage getPropertyNames]
        if {[expr {$propertyStringArray ne {}}]} {
            for {set index 0} {[expr {$index < [$propertyStringArray length]}]} {jpostincr index 1} {
                set propertyObject [$bufferedImage getProperty [$propertyStringArray get $index]]
                $hashMap put [$propertyStringArray get $index] [jstr $propertyObject]
            }
        }
        return $hashMap
    }
}


