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
# package views.compound
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbTransformer}

if {[info object isa class ::CompoundTransform]} {
    oo::define ::CompoundTransform superclass ::AbTransformer
} else {
oo::class create ::CompoundTransform {
    superclass ::AbTransformer
}
}

oo::define ::CompoundTransform {
    method initDefaults_CompoundTransform {} {
        my variable logUtil abeClientInformation
        set logUtil {}
        set abeClientInformation {}
    }
    method initFields_CompoundTransform {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_CompoundTransform
        next $transformInfoInterface
        my initFields_CompoundTransform
        my setURIResolver [::StoreUriResolver new [my getTransformInfoInterface] [my getURIResolver]]
        set objectConfig [::CompoundContextTransformInfoObjectConfig new [my jget abeClientInformation] [my getTransformInfoInterface] [[[my getTransformInfoInterface] getObjectConfigInterface] toXmlDoc]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "\nObjectConfig: \n" [jstr $objectConfig]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        set templateInputStream [$objectConfig createInputStream]
        my setInputStream $templateInputStream
    }
}
jregisterclass {views.compound.CompoundTransform} ::CompoundTransform

namespace eval ::CompoundTransform {
}


