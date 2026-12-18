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
# package views.admin.customizers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::CustomizersView]} {
    oo::define ::CustomizersView superclass ::HttpStoreComponentView
} else {
oo::class create ::CustomizersView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::CustomizersView {
    method initDefaults_CustomizersView {} {
        my variable logUtil commonStrings customizersVector
        set logUtil {}
        set commonStrings {}
        set customizersVector {}
    }
    method initFields_CustomizersView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_CustomizersView
        next $transformInfoInterface
        my initFields_CustomizersView
        my jset customizersVector [[::TransformInfoEntityBuilder::getInstance] getNames [[my getWeblisketSession] getStoreName]]
    }
    

    method toXmlNode {document} {
        my variable customizersVector
        try {
            set node [$document createElement [::TransformTemplateCustomizersData::staticGet_NAME]]
            set unsortedCustomizerViewVector [::BasicArrayListD new]
            set size [$customizersVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set viewName [$customizersVector get $index]
                if {[expr {[expr {[expr {[expr {[jstringfind $viewName [::CustomizerTransformInfoData::staticGet_NAME] first] > 0}] && [expr {[jstringfind $viewName [::GLOBALS2::staticGet_EDIT] first] > 0}]}] && [expr {[jstringfind $viewName [[::BodyData::getInstance] jget VIEWNAMEKEY] first] > 0}]}] && [expr {[jstringfind $viewName [[::TitleData::getInstance] jget VIEWNAMEKEY] first] > 0}]}]} {
                    $unsortedCustomizerViewVector add $viewName
                }
            }
            set objectArray [$unsortedCustomizerViewVector toArray]
            ::Arrays::sort $objectArray [::StringComparator new]
            for {set index 0} {[expr {$index < [$objectArray length]}]} {jpostincr index 1} {
                set viewName [$objectArray get $index]
                set viewNameNode [::ModDomHelper::createNameValueNodes $document [::TransformTemplateCustomizerData::staticGet_NAME] $viewName [[::TransformTemplateCustomizerUtil::getInstance] getPageNameHack $viewName [[my getWeblisketSession] getStoreName]]]
                $node appendChild $viewNameNode
            }
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            return {}
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.admin.customizers.CustomizersView} ::CustomizersView {::DomNodeInterface}

namespace eval ::CustomizersView {
}


