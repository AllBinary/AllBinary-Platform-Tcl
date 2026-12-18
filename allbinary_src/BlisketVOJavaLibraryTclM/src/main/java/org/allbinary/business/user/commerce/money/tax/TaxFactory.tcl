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
# package org.allbinary.business.user.commerce.money.tax

if {[info object isa class ::TaxFactory]} {
    oo::define ::TaxFactory superclass ::JObject
} else {
oo::class create ::TaxFactory {
    superclass ::JObject
}
}

oo::define ::TaxFactory {
    method initDefaults_TaxFactory {} {
        my variable logUtil commonStrings TAXATIONFILENAME
        set logUtil {}
        set commonStrings {}
        set TAXATIONFILENAME {}
    }
    method initFields_TaxFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset TAXATIONFILENAME "taxationMethod.xml"
        return
    }
    
    
    constructor {} {
        my initDefaults_TaxFactory
        next
        my initFields_TaxFactory
    }
    

    method getInstance {abeClientInformation storeFrontInterface} {
        my variable logUtil commonStrings
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append [$storeFrontInterface getName]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append "generic"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append "taxes"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        set abPath [::AbPath new [jstr $stringBuffer] [my jget TAXATIONFILENAME]]
        set transformInfoObjectConfigData [::TransformInfoObjectConfigData::getInstance]
        set data [[::CryptFileReader new [$transformInfoObjectConfigData jget UNCRYPTED_EXTENSION] [$transformInfoObjectConfigData jget ENCRYPTED_EXTENSION]] get $abPath]
        set document [::DomDocumentHelper::create $data]
        set taxNameNodeList [$document getElementsByTagName [::TaxData::staticGet_NAME]]
        for {set index 0} {[expr {$index < [$taxNameNodeList getLength]}]} {jpostincr index 1} {
            set node [$taxNameNodeList item $index]
            set nodeList [$node getChildNodes]
            if {[expr {$nodeList ne {}}]} {
                set classNameNode [::DomSearchHelper::getNode [::DynamicObjectData::staticGet_NAME] $nodeList]
                if {[expr {$classNameNode ne {}}]} {
                    set className [::DomNodeHelper::getTextNodeValue $classNameNode]
                    return [[::AbeFactory::getInstance] getInstance $abeClientInformation $className]
                } else {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAX]]} {
                        $logUtil putF "Class Node Null" [self] [$commonStrings jget GET_INSTANCE]
                    }
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAX]]} {
                    $logUtil putF "Tax Name Node Node Children" [self] [$commonStrings jget GET_INSTANCE]
                }
            }
        }
        return [::SimpleStateTaxModule new]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.tax.TaxFactory} ::TaxFactory

namespace eval ::TaxFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TaxFactory new]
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
        return [::TaxFactory::staticGet_instance]
    }
}


