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
# package views.admin.inventory

if {[info object isa class ::InventoryUploadMediaUtil]} {
    oo::define ::InventoryUploadMediaUtil superclass ::JObject
} else {
oo::class create ::InventoryUploadMediaUtil {
    superclass ::JObject
}
}

oo::define ::InventoryUploadMediaUtil {
    method initDefaults_InventoryUploadMediaUtil {} {
        my variable logUtil mediaUtil LARGEWIDTH LARGEHEIGHT MEDIUMWIDTH MEDIUMHEIGHT SMALLWIDTH SMALLHEIGHT SMALL MEDIUM LARGE storeFrontInterface itemInterface
        set logUtil {}
        set mediaUtil {}
        set LARGEWIDTH 0
        set LARGEHEIGHT 0
        set MEDIUMWIDTH 0
        set MEDIUMHEIGHT 0
        set SMALLWIDTH 0
        set SMALLHEIGHT 0
        set SMALL {}
        set MEDIUM {}
        set LARGE {}
        set storeFrontInterface {}
        set itemInterface {}
    }
    method initFields_InventoryUploadMediaUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset mediaUtil [::MediaUtil::getInstance]
        my jset LARGEWIDTH 1024
        my jset LARGEHEIGHT 1024
        my jset MEDIUMWIDTH 256
        my jset MEDIUMHEIGHT 256
        my jset SMALLWIDTH 128
        my jset SMALLHEIGHT 128
        my jset SMALL "Small"
        my jset MEDIUM "Medium"
        my jset LARGE "Large"
        
        
        return
    }
    
    constructor {storeFrontInterface itemInterface} {
        my initDefaults_InventoryUploadMediaUtil
        next
        my initFields_InventoryUploadMediaUtil
        my jset storeFrontInterface $storeFrontInterface
        my jset itemInterface $itemInterface
    }
    

    method saveFiles {byteArray fileName mediaData} {
        my variable logUtil mediaUtil LARGEWIDTH LARGEHEIGHT MEDIUMWIDTH MEDIUMHEIGHT SMALLWIDTH SMALLHEIGHT itemInterface
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            $logUtil putF [string cat "Start FileName: " $fileName] [self] "saveFiles()"
        }
        if {[[::StringValidationUtil::getInstance] isEmpty $fileName]} {
            ::error [jexception Exception "Image File Name Was Null"]
        }
        set fileUtil [::FileUtil::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getWebappPath]
        $stringBuffer append [[my jget storeFrontInterface] getCurrentHostNamePath]
        $stringBuffer append [$itemInterface getCategory]
        set fullPath [jstr $stringBuffer]
        set imageDirectoryFile [::AbFile::createAbFile $fullPath]
        if {[expr {![$imageDirectoryFile isDirectory]}]} {
            ::error [jexception Exception "Unable to save file to non existant directory"]
        }
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $fullPath
        $stringBuffer append $fileName
        $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
        $stringBuffer append [$mediaData getName]
        set originalImageFile [::AbFile::createAbFile [jstr $stringBuffer]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            $logUtil putF [string cat "Saving Original Image: " [jstr $originalImageFile]] [self] "saveFiles()"
        }
        $originalImageFile createNewFile
        $fileUtil write [::ByteArrayInputStream new $byteArray] $originalImageFile
        set uploadMedia [::UploadMediaSingleton::getInstance]
        set isMediaSupported [expr {[$uploadMedia isWriterSupported [$mediaData getName]] || [$uploadMedia isReaderSupported [$mediaData getName]]}]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append "Is Image Type: "
            $stringBuffer append [$mediaData getName]
            $stringBuffer append " supported: "
            $stringBuffer appendboolean $isMediaSupported
            $logUtil putF [jstr $stringBuffer] [self] "saveFiles()"
        }
        set defaultMediaData [::MediaData::getDefault]
        my setFileNames $fileName
        if {$isMediaSupported} {
            set isMediaResizable [$uploadMedia isWriterMedia [$mediaData getName] [[::MediaTypeData::getInstance] jget RESIZABLE_MEDIA]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append "Is "
                $stringBuffer append [jstr $mediaData]
                $stringBuffer append " Image Resize Supported:"
                $stringBuffer appendboolean [$uploadMedia isSupported [$mediaData getName]]
                $stringBuffer append " WriterMedia: "
                $stringBuffer appendboolean $isMediaResizable
                $logUtil putF [jstr $stringBuffer] [self] "saveFiles()"
            }
            if {$isMediaResizable} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                    $logUtil putF [string cat "Saving Small Image: " [$itemInterface getSmallImage]] [self] "saveFiles()"
                }
                $mediaUtil saveImageFile $originalImageFile [$itemInterface getSmallImage] $fullPath $mediaData $SMALLWIDTH $SMALLHEIGHT
                $mediaUtil saveImageFile $originalImageFile [$itemInterface getMediumImage] $fullPath $mediaData $MEDIUMWIDTH $MEDIUMHEIGHT
                $mediaUtil saveImageFile $originalImageFile [$itemInterface getLargeImage] $fullPath $mediaData $LARGEWIDTH $LARGEHEIGHT
            } else {
                set isConvertable [$mediaData isConvertableTo $defaultMediaData]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append "Converting: "
                    $stringBuffer append [$defaultMediaData getName]
                    $stringBuffer append " into "
                    $stringBuffer append [$mediaData getName]
                    $stringBuffer append " if Convertable is it: "
                    $stringBuffer appendboolean $isConvertable
                    $logUtil putF [jstr $stringBuffer] [self] "saveFiles()"
                }
                if {$isConvertable} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
                        $logUtil putF [string cat "Saving Small Image: " [$itemInterface getSmallImage]] [self] "saveFiles()"
                    }
                    $mediaUtil saveImageFile $originalImageFile [$itemInterface getSmallImage] $fullPath $defaultMediaData $SMALLWIDTH $SMALLHEIGHT
                    $mediaUtil saveImageFile $originalImageFile [$itemInterface getMediumImage] $fullPath $defaultMediaData $MEDIUMWIDTH $MEDIUMHEIGHT
                    $mediaUtil saveImageFile $originalImageFile [$itemInterface getLargeImage] $fullPath $defaultMediaData $LARGEWIDTH $LARGEHEIGHT
                } else {
                    set smallImageFile [::AbFile::createAbFile [$itemInterface getSmallImage]]
                    $smallImageFile createNewFile
                    $fileUtil write [::ByteArrayInputStream new $byteArray] $smallImageFile
                    set mediumImageFile [::AbFile::createAbFile [$itemInterface getMediumImage]]
                    $smallImageFile createNewFile
                    $fileUtil write [::ByteArrayInputStream new $byteArray] $mediumImageFile
                    set largeImageFile [::AbFile::createAbFile [$itemInterface getSmallImage]]
                    $largeImageFile createNewFile
                    $fileUtil write [::ByteArrayInputStream new $byteArray] $largeImageFile
                }
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            set commonStrings [::CommonStrings::getInstance]
            $logUtil putF [$commonStrings jget END] [self] "saveFiles()"
        }
        return $itemInterface
    }
    

    method setFileNames {fileName} {
        my variable itemInterface
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$itemInterface getId]
        $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
        $stringBuffer append [[::MediaData::getDefault] getName]
        set END [jstr $stringBuffer]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $fileName
        $stringBuffer append [my jget SMALL]
        $stringBuffer append $END
        set newImageFileName [jstr $stringBuffer]
        $itemInterface setSmallImage $newImageFileName
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $fileName
        $stringBuffer append [my jget MEDIUM]
        $stringBuffer append $END
        set newImageFileName [jstr $stringBuffer]
        $itemInterface setMediumImage $newImageFileName
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append $fileName
        $stringBuffer append [my jget LARGE]
        $stringBuffer append $END
        set newImageFileName [jstr $stringBuffer]
        $itemInterface setLargeImage $newImageFileName
    }
}
jregisterclass {views.admin.inventory.InventoryUploadMediaUtil} ::InventoryUploadMediaUtil

namespace eval ::InventoryUploadMediaUtil {
}


