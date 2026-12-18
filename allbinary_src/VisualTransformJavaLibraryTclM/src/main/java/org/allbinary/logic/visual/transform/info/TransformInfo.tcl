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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::TransformInfo]} {
    oo::define ::TransformInfo superclass ::JObject
} else {
oo::class create ::TransformInfo {
    superclass ::JObject
}
}

oo::define ::TransformInfo {
    method initDefaults_TransformInfo {} {
        my variable logUtil commonStrings abeClientInformation isChild name storeName objectFileName anyType objectConfigFileName objectConfigInterface template templateFileName dataFileName data
        set logUtil {}
        set commonStrings {}
        set abeClientInformation {}
        set isChild false
        set name {}
        set storeName {}
        set objectFileName {}
        set anyType {}
        set objectConfigFileName {}
        set objectConfigInterface {}
        set template {}
        set templateFileName {}
        set dataFileName {}
        set data {}
    }
    method initFields_TransformInfo {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        my jset isChild false
        
        
        
        
        
        
        
        
        
        my jset data [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfo
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TransformInfo_1 {*}$jctorArgs]
                next 
                my initFields_TransformInfo
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_TransformInfo_2 {*}$jctorArgs]
                next 
                my initFields_TransformInfo
                break
            }
            if {[llength $jctorArgs] == 5} {
                lassign $jctorArgs name objectFileName objectConfigFileName templateFileName dataFileName
                lappend jctorCalls [list jctor_TransformInfo_3 {*}$jctorArgs]
                next 
                my initFields_TransformInfo
                break
            }
            ::error "No matching TransformInfo constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfo_1 {} {
    }
    
    method jctor_TransformInfo_2 {name} {
        my setName $name
    }
    
    method jctor_TransformInfo_3 {name objectFileName objectConfigFileName templateFileName dataFileName} {
        my setName $name
        my setObjectFile $objectFileName
        my setObjectConfigFile $objectConfigFileName
        my setTemplateFile $templateFileName
        my setDataFile $dataFileName
    }
    

    method override {hashMap} {
        my variable logUtil storeName
        set transformInfoData [::TransformInfoData::getInstance]
        set stringValidationUtil [::StringValidationUtil::getInstance]
        set aName [$hashMap get [$transformInfoData jget NAME]]
        if {[expr {![$stringValidationUtil isEmpty $aName]}]} {
            my jset name $aName
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "TransformInfo properties overridden for: "
            $stringBuffer append [my getName]
            $stringBuffer append "\n properties: "
            $stringBuffer append [jstr $hashMap]
            $logUtil putF [jstr $stringBuffer] [self] "override(HashMap hashMap)"
        }
        set aStoreName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {![$stringValidationUtil isEmpty $aStoreName]}]} {
            my jset storeName $aStoreName
        }
        set aObjectFileName [$hashMap get [$transformInfoData jget OBJECTFILENAME]]
        if {[expr {![$stringValidationUtil isEmpty $aObjectFileName]}]} {
            my jset objectFileName $aObjectFileName
        }
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append $storeName
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        set fileAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set aObject [$hashMap get [$transformInfoData jget OBJECT]]
        if {[expr {![$stringValidationUtil isEmpty $aObject]}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TransformInfo override view Object for: " [my getName]] [self] "override(HashMap hashMap)"
            }
            set fileDataString [[::CryptFileReader new [[::TransformInfoObjectData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoObjectData::getInstance] jget ENCRYPTED_EXTENSION]] get [::AbPath new [jstr $fileAbPath] $aObject]]
            if {[expr {$fileDataString ne {}}]} {
                my jset anyType $fileDataString
            }
        }
        if {[expr {![$stringValidationUtil isEmpty [$hashMap get [$transformInfoData jget OBJECTCONFIG]]]}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TransformInfo override ObjectConfig for: " [my getName]] [self] "override(HashMap hashMap)"
            }
            my setObjectConfig [$hashMap get [$transformInfoData jget OBJECTCONFIG]]
        }
        set objectConfigFileName [$hashMap get [$transformInfoData jget OBJECTCONFIGFILENAME]]
        if {[expr {![$stringValidationUtil isEmpty $objectConfigFileName]}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TransformInfo override ObjectConfig File for: " [my getName]] [self] "override(HashMap hashMap)"
            }
            my setObjectConfigFile $objectConfigFileName
        }
        set type [$hashMap get [[::OutputTypeData::getInstance] jget NAME]]
        if {[expr {![$stringValidationUtil isEmpty $type]}]} {
            if {[expr {[my getObjectConfigInterface] eq {}}]} {
                my setObjectConfigInterface [::TransformInfoObjectConfig new [self]]
            }
            [my getObjectConfigInterface] setOutputTypeName $type
        }
        set aTemplateFileName [$hashMap get [$transformInfoData jget TEMPLATEFILENAME]]
        if {[expr {![$stringValidationUtil isEmpty $aTemplateFileName]}]} {
            my jset templateFileName $aTemplateFileName
        }
        set aTemplate [$hashMap get [$transformInfoData jget TEMPLATE]]
        if {[expr {![$stringValidationUtil isEmpty $aTemplate]}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TransformInfo override Template for: " [my getName]] [self] "override(HashMap hashMap)"
            }
            set fileDataString [[::CryptFileReader new [[::TransformInfoTemplateData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoTemplateData::getInstance] jget ENCRYPTED_EXTENSION]] get [::AbPath new [jstr $fileAbPath] $aTemplate]]
            if {[expr {![$stringValidationUtil isEmpty $fileDataString]}]} {
                my jset template $fileDataString
            }
        }
        set aDataFileName [$hashMap get [$transformInfoData jget DATAFILENAME]]
        if {[expr {![$stringValidationUtil isEmpty $aDataFileName]}]} {
            my jset dataFileName $aDataFileName
        }
        set aData [$hashMap get [$transformInfoData jget DATA]]
        if {[expr {![$stringValidationUtil isEmpty $aData]}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "TransformInfo override Data for: " [my getName]] [self] "override(HashMap hashMap)"
            }
            set fileDataString [[::CryptFileReader new [[::TransformInfoDataData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoDataData::getInstance] jget ENCRYPTED_EXTENSION]] get [::AbPath new [jstr $fileAbPath] $aData]]
            if {[expr {![$stringValidationUtil isEmpty $fileDataString]}]} {
                my jset data $fileDataString
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Name: "
            $stringBuffer append $aName
            $stringBuffer append "\nTemp Object File: "
            $stringBuffer append $aObject
            $stringBuffer append "\nTemp Object Config File: "
            $stringBuffer append [jstr [my getObjectConfigFilePath]]
            $stringBuffer append "\nTemp Template File: "
            $stringBuffer append $aTemplate
            $stringBuffer append "\nTemp Data File: "
            $stringBuffer append $aData
            $stringBuffer append "\nStore Name: "
            $stringBuffer append $aStoreName
            $stringBuffer append "\nObjectFile: "
            $stringBuffer append [my getObjectFile]
            $stringBuffer append "->TransformInfo"
            $logUtil putF [jstr $stringBuffer] [self] "TransformInfoInterface(HashMap)"
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
            $logUtil putF [my log] [self] "override"
        }
    }
    

    method log {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Name: "
        $stringBuffer append [my jget name]
        $stringBuffer append "\nObject File: "
        $stringBuffer append [my jget objectFileName]
        $stringBuffer append "\nObject Config File Path: "
        $stringBuffer append [my getObjectConfigFile]
        $stringBuffer append "\nTemplate File: "
        $stringBuffer append [my jget templateFileName]
        $stringBuffer append "\nData File: "
        $stringBuffer append [my jget dataFileName]
        $stringBuffer append "\nStore Name: "
        $stringBuffer append [my jget storeName]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append [my getObjectFile]
        $stringBuffer append "->TransformInfo"
        $stringBuffer append "TransformInfoInterface(HashMap)"
        return [jstr $stringBuffer]
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method getStoreName {} {
        return [my jget storeName]
    }
    

    method setObject {anyType} {
        my jset anyType $anyType
    }
    

    method setObjectFile {value} {
        my jset objectFileName $value
    }
    

    method setTemplate {value} {
        my jset template $value
    }
    

    method setTemplateFile {value} {
        my jset templateFileName $value
    }
    

    method setObjectConfigFileName {value} {
        my jset objectConfigFileName $value
    }
    

    method setObjectConfigFile {value} {
        my jset objectConfigFileName $value
        my setObjectConfigInterface [[::TransformInfoObjectConfigAndManipulatorFactory::getInstance] getInstance [my jget abeClientInformation] [self] [my getObjectConfigFilePath]]
    }
    

    method setObjectConfig {value} {
        set document [::DomDocumentHelper::create $value]
        my setObjectConfigInterface [[::TransformInfoObjectConfigAndManipulatorFactory::getInstance] getInstance [my jget abeClientInformation] [self] $document]
    }
    

    method setDataFile {value} {
        my jset dataFileName $value
    }
    

    method setData {value} {
        my jset data $value
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getObject {} {
        return [my jget anyType]
    }
    

    method getObjectFile {} {
        return [my jget objectFileName]
    }
    

    method getTemplate {} {
        return [my jget template]
    }
    

    method getTemplateFile {} {
        return [my jget templateFileName]
    }
    

    method getTemplateFilePath {} {
        return [::AbFilePath new [my getTemplateFile]]
    }
    

    method getObjectConfigFilePath {} {
        return [::AbFilePath new [my getObjectConfigFile]]
    }
    

    method getDataFilePath {} {
        return [::AbFilePath new [my getDataFile]]
    }
    

    method getObjectConfigFile {} {
        return [my jget objectConfigFileName]
    }
    

    method getData {} {
        my variable logUtil data
        set stringValidationUtil [::StringValidationUtil::getInstance]
        set dataFileString [my getDataFile]
        if {[expr {![$stringValidationUtil isEmpty $dataFileString]}]} {
            try {
                set fileData [[::CryptFileReader new [[::TransformInfoDataData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoDataData::getInstance] jget ENCRYPTED_EXTENSION]] get [my getDataFilePath]]
                if {[expr {![$stringValidationUtil isEmpty $data]}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        $logUtil putF [string cat "Data File overriding existing data: " [jstr [my getDataFilePath]]] [self] "getData()"
                    }
                }
                my jset data $fileData
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                    $logUtil put [string cat "Could Not Load Data from: " [jstr [my getDataFile]]] [self] "getData()" $e
                }
            }
        }
        try {
            if {[expr {![$stringValidationUtil isEmpty $data]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                    $logUtil putF [string cat "Data: " [::XmlDocumentHelper::toString1 [::DomDocumentHelper::create $data]]] [self] "getData()"
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Name: "
                    $stringBuffer append [my jget name]
                    $stringBuffer append "\nEmpty Data For: "
                    $stringBuffer append $dataFileString
                    $stringBuffer append "\nPath: "
                    $stringBuffer append [[my getDataFilePath] toFileSystemString]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                        $logUtil putF [jstr $stringBuffer] [self] "getData()"
                    }
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put [string cat "Could Not Preview Data: " $data] [self] "getData()" $e
            }
        }
        return $data
    }
    

    method getDataDocument {} {
        set localData [my getData]
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[$stringValidationUtil isEmpty $localData]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] putF "No Data So Creating New Document" [self] "getDataDocument()"
            }
            return [::DomDocumentHelper::create]
        } else {
            set document [::DomDocumentHelper::create $localData]
            return $document
        }
    }
    

    method getDataFile {} {
        return [my jget dataFileName]
    }
    

    method toHashMap {} {
        set transformInfoData [::TransformInfoData::getInstance]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [$transformInfoData jget NAME] [my jget name]
        $hashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
        $hashMap put [$transformInfoData jget OBJECTFILENAME] [my jget objectFileName]
        $hashMap put [$transformInfoData jget OBJECT] [my jget anyType]
        $hashMap put [$transformInfoData jget OBJECTCONFIGFILENAME] [my getObjectConfigFile]
        $hashMap put [$transformInfoData jget OBJECTCONFIG] [::Encoder::encode [jgetbytes [jstr [my getObjectConfigInterface]]]]
        $hashMap put [$transformInfoData jget TEMPLATEFILENAME] [my jget templateFileName]
        $hashMap put [$transformInfoData jget TEMPLATE] [my jget template]
        $hashMap put [$transformInfoData jget DATAFILENAME] [my jget dataFileName]
        $hashMap put [$transformInfoData jget DATA] [::Encoder::encode [jgetbytes [my jget data]]]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $hashMap put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $hashMap
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        $vector add [my jget name]
        $vector add [my jget storeName]
        $vector add [my jget objectFileName]
        $vector add [my jget anyType]
        $vector add [my getObjectConfigFile]
        $vector add [::Encoder::encode [jgetbytes [jstr [my getObjectConfigInterface]]]]
        $vector add [my jget templateFileName]
        $vector add [my jget template]
        $vector add [my jget dataFileName]
        $vector add [::Encoder::encode [jgetbytes [my jget data]]]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $vector add $time
        $vector add $time
        return $vector
    }
    

    method getKey {} {
        return [my getName]
    }
    

    method setChild {} {
        my jset isChild true
    }
    

    method isChild {} {
        return [my jget isChild]
    }
    

    method getObjectConfigInterface {} {
        return [my jget objectConfigInterface]
    }
    

    method setObjectConfigInterface {objectConfigInterface} {
        my jset objectConfigInterface $objectConfigInterface
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfo} ::TransformInfo {::TransformInfoInterface}

namespace eval ::TransformInfo {
}


