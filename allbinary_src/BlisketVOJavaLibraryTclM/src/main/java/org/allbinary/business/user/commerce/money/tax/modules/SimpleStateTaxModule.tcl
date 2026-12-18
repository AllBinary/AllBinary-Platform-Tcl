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
# package org.allbinary.business.user.commerce.money.tax.modules

if {[info object isa class ::SimpleStateTaxModule]} {
    oo::define ::SimpleStateTaxModule superclass ::JObject
} else {
oo::class create ::SimpleStateTaxModule {
    superclass ::JObject
}
}

oo::define ::SimpleStateTaxModule {
    method initDefaults_SimpleStateTaxModule {} {
        my variable logUtil commonStrings streetAddress storeFrontInterface ALL STATETAXPATH STATETAXFILE document
        set logUtil {}
        set commonStrings {}
        set streetAddress {}
        set storeFrontInterface {}
        set ALL {}
        set STATETAXPATH {}
        set STATETAXFILE {}
        set document {}
    }
    method initFields_SimpleStateTaxModule {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        my jset ALL [[::CommonPhoneStrings::getInstance] jget STAR]
        my jset STATETAXPATH "/generic/taxes/"
        my jset STATETAXFILE "stateTaxation.xml"
        
        return
    }
    
    constructor {} {
        my initDefaults_SimpleStateTaxModule
        next
        my initFields_SimpleStateTaxModule
    }
    

    method getTaxRate {streetAddress storeFrontInterface} {
        my variable document
        my jset streetAddress $streetAddress
        my jset storeFrontInterface $storeFrontInterface
        set fileAbPath [::AbPath new [string cat [string cat [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] [[my jget storeFrontInterface] getName]] [my jget STATETAXPATH]] [my jget STATETAXFILE]]
        set data [[::CryptFileReader new [[::TransformInfoObjectConfigData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoObjectConfigData::getInstance] jget ENCRYPTED_EXTENSION]] get $fileAbPath]
        my jset document [::DomDocumentHelper::create $data]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAX]]} {
            [my jget logUtil] putF [string cat "Tax Doc: " [::XmlDocumentHelper::toString1 $document]] [self] "getTaxRate"
        }
        set state [[my jget streetAddress] getState]
        set country [[my jget streetAddress] getCountry]
        set state [string toupper $state]
        set nodeList [$document getElementsByTagName [::TaxData::staticGet_NAME]]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            set taxNodeChildren [$node getChildNodes]
            set streetAddressNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_NAME] $taxNodeChildren]
            set taxableStreetAddress [::StreetAddress new $streetAddressNode]
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {[expr {[expr {![$stringValidationUtil isEmpty $country]}] && [expr {![$stringValidationUtil isEmpty [$taxableStreetAddress getCountry]]}]}] && [expr {[jcompareto $country [$taxableStreetAddress getCountry]] == 0}]}]} {
                if {[expr {[expr {[expr {$state ne {}}] && [expr {[$taxableStreetAddress getState] ne {}}]}] && [expr {[jcompareto $state [$taxableStreetAddress getState]] == 0}]}]} {
                    set rateNode [::DomSearchHelper::getNode [::TaxData::staticGet_RATE] $taxNodeChildren]
                    set taxRate [::DomNodeHelper::getTextNodeValue $rateNode]
                    set taxRateFloat [expr {[expr {double([junbox $taxRate floatValue])}] * .01}]
                    return $taxRateFloat
                }
            }
        }
        return 0
    }
    

    method isValid {streetAddress storeFrontInterface} {
        my variable logUtil commonStrings document
        try {
            my jset streetAddress $streetAddress
            my jset storeFrontInterface $storeFrontInterface
            set fileAbPath [::AbPath new [string cat [string cat [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] [[my jget storeFrontInterface] getName]] [my jget STATETAXPATH]] [my jget STATETAXFILE]]
            set data [[::CryptFileReader new [[::TransformInfoObjectConfigData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoObjectConfigData::getInstance] jget ENCRYPTED_EXTENSION]] get $fileAbPath]
            my jset document [::DomDocumentHelper::create $data]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAX]]} {
                $logUtil putF [string cat "Tax Doc: " [::XmlDocumentHelper::toString1 $document]] [self] [$commonStrings jget IS_VALID]
            }
            set country [[my jget streetAddress] getCountry]
            set rootNode [[$document getElementsByTagName [[::TransformInfoObjectConfigData::getInstance] jget NAME]] item 0]
            set nodeList [$document getElementsByTagName [::TaxData::staticGet_NAME]]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set node [$nodeList item $index]
                set taxNodeChildren [$node getChildNodes]
                set streetAddressNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_NAME] $taxNodeChildren]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAX]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "StreetAddress Node: "
                    $stringBuffer append [$streetAddressNode getNodeName]
                    $stringBuffer append " Value: "
                    $stringBuffer append [$streetAddressNode getNodeValue]
                    $stringBuffer append " Number Of Children: "
                    $stringBuffer appendint [jint [[$streetAddressNode getChildNodes] getLength]]
                    $logUtil putF [jstr $stringBuffer] [self] [$commonStrings jget IS_VALID]
                }
                set taxableStreetAddress [::StreetAddress new $streetAddressNode]
                set stringValidationUtil [::StringValidationUtil::getInstance]
                if {[expr {[expr {[expr {![$stringValidationUtil isEmpty $country]}] && [expr {![$stringValidationUtil isEmpty [$taxableStreetAddress getCountry]]}]}] && [expr {[[$taxableStreetAddress getCountry] compareTo [my jget ALL]] == 0}]}]} {
                    return true
                }
                if {[expr {[expr {[expr {![$stringValidationUtil isEmpty $country]}] && [expr {![$stringValidationUtil isEmpty [$taxableStreetAddress getCountry]]}]}] && [expr {[jcompareto $country [$taxableStreetAddress getCountry]] == 0}]}]} {
                    set state [[my jget streetAddress] getState]
                    if {[expr {$state ne {}}]} {
                        return true
                    }
                }
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to validate" [self] [$commonStrings jget IS_VALID] $e
            }
            return false
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule} ::SimpleStateTaxModule {::TaxModuleInterface}

namespace eval ::SimpleStateTaxModule {
}


