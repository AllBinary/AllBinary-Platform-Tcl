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
# package org.allbinary.business.user.commerce.shipping

if {[info object isa class ::ShippingMethodsFactory]} {
    oo::define ::ShippingMethodsFactory superclass ::JObject
} else {
oo::class create ::ShippingMethodsFactory {
    superclass ::JObject
}
}

oo::define ::ShippingMethodsFactory {
    method initDefaults_ShippingMethodsFactory {} {
        my variable defaultShippingMethodInterface document shippingVector
        set defaultShippingMethodInterface {}
        set document {}
        set shippingVector {}
    }
    method initFields_ShippingMethodsFactory {} {
        
        
        
        return
    }
    
    
    constructor {abeClientInformation storeFrontInterface} {
        my initDefaults_ShippingMethodsFactory
        next
        set stringBuffer [::StringMaker new]
        set sep [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append [$storeFrontInterface getName]
        $stringBuffer append $sep
        $stringBuffer append [::ShippingMethodsFactory::staticGet_SHIPPINGMETHODSFILEPATHSTRING]
        set abPath [::AbPath new [jstr $stringBuffer] [::ShippingMethodsFactory::staticGet_SHIPPINGMETHODSFILENAME]]
        set data [[::CryptFileReader new [[::TransformInfoObjectConfigData::getInstance] jget UNCRYPTED_EXTENSION] [[::TransformInfoObjectConfigData::getInstance] jget ENCRYPTED_EXTENSION]] get $abPath]
        my jset document [::DomDocumentHelper::create $data]
        my jset shippingVector [::BasicArrayListD new]
        set nodeList [[my jget document] getElementsByTagName [::ShippingMethodsData::staticGet_NAME]]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set node [$nodeList item $index]
            set shippingMethodNodeChildren [$node getChildNodes]
            set shippingMethodNameNode [::DomSearchHelper::getNode [::ShippingMethodData::staticGet_NAME] $shippingMethodNodeChildren]
            set classNameNode [::DomSearchHelper::getNode [::DynamicObjectData::staticGet_NAME] [$shippingMethodNameNode getChildNodes]]
            set shippingMethodClassName [::DomNodeHelper::getTextNodeValue $classNameNode]
            set shippingMethodInterface [[::AbeFactory::getInstance] getInstance $abeClientInformation $shippingMethodClassName]
            [my jget shippingVector] add $shippingMethodInterface
            set defaultShippingMethodNameNode [::DomSearchHelper::getNode [::ShippingMethodData::staticGet_DEFAULT] [$shippingMethodNameNode getChildNodes]]
            set defaultShippingMethodNameNodeValue [::DomNodeHelper::getTextNodeValue $defaultShippingMethodNameNode]
            if {[expr {[expr {$defaultShippingMethodNameNodeValue ne {}}] && [expr {[jcompareto $defaultShippingMethodNameNodeValue [::ShippingMethodData::staticGet_DEFAULT]] == 0}]}]} {
                my jset defaultShippingMethodInterface $shippingMethodInterface
            }
        }
        if {[expr {[[my jget shippingVector] size] < 1}]} {
            my jset defaultShippingMethodInterface [::BasicWeightShippingModuleView new]
            [my jget shippingVector] add [my jget defaultShippingMethodInterface]
            [my jget shippingVector] add [::NoShippingModuleView new]
        }
    }
    

    method getInstance {} {
        return [my jget shippingVector]
    }
    

    method getDefaultInstance {} {
        return [my jget defaultShippingMethodInterface]
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory} ::ShippingMethodsFactory

namespace eval ::ShippingMethodsFactory {
    variable SHIPPINGMETHODSFILEPATHSTRINGValue {}
    variable SHIPPINGMETHODSFILEPATHSTRINGSet 0
    proc staticGet_SHIPPINGMETHODSFILEPATHSTRING {} {
        jclinit
        variable SHIPPINGMETHODSFILEPATHSTRINGValue
        variable SHIPPINGMETHODSFILEPATHSTRINGSet
        if {!$SHIPPINGMETHODSFILEPATHSTRINGSet} {
            set SHIPPINGMETHODSFILEPATHSTRINGSet 1
            set SHIPPINGMETHODSFILEPATHSTRINGValue {}
        }
        return $SHIPPINGMETHODSFILEPATHSTRINGValue
    }
    proc staticSet_SHIPPINGMETHODSFILEPATHSTRING {value} {
        jclinit
        variable SHIPPINGMETHODSFILEPATHSTRINGValue
        variable SHIPPINGMETHODSFILEPATHSTRINGSet
        set SHIPPINGMETHODSFILEPATHSTRINGSet 1
        set SHIPPINGMETHODSFILEPATHSTRINGValue $value
    }
    variable SHIPPINGMETHODSFILENAMEValue {}
    variable SHIPPINGMETHODSFILENAMESet 0
    proc staticGet_SHIPPINGMETHODSFILENAME {} {
        jclinit
        variable SHIPPINGMETHODSFILENAMEValue
        variable SHIPPINGMETHODSFILENAMESet
        if {!$SHIPPINGMETHODSFILENAMESet} {
            set SHIPPINGMETHODSFILENAMESet 1
            set SHIPPINGMETHODSFILENAMEValue "shippingMethods.xml"
        }
        return $SHIPPINGMETHODSFILENAMEValue
    }
    proc staticSet_SHIPPINGMETHODSFILENAME {value} {
        jclinit
        variable SHIPPINGMETHODSFILENAMEValue
        variable SHIPPINGMETHODSFILENAMESet
        set SHIPPINGMETHODSFILENAMESet 1
        set SHIPPINGMETHODSFILENAMEValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        set stringBuffer [::StringMaker new]
        set sep [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append $sep
        $stringBuffer append "generic"
        $stringBuffer append $sep
        $stringBuffer append "shipping"
        $stringBuffer append $sep
        ::ShippingMethodsFactory::staticSet_SHIPPINGMETHODSFILEPATHSTRING [jstr $stringBuffer]
        return
    }
}


