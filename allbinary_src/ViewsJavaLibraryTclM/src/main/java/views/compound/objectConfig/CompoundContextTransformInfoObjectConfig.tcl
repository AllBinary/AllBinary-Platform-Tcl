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
# package views.compound.objectConfig
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GenericStoreTransformInfoObjectConfig}

if {[info object isa class ::CompoundContextTransformInfoObjectConfig]} {
    oo::define ::CompoundContextTransformInfoObjectConfig superclass ::GenericStoreTransformInfoObjectConfig
} else {
oo::class create ::CompoundContextTransformInfoObjectConfig {
    superclass ::GenericStoreTransformInfoObjectConfig
}
}

oo::define ::CompoundContextTransformInfoObjectConfig {
    method initDefaults_CompoundContextTransformInfoObjectConfig {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CompoundContextTransformInfoObjectConfig {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_CompoundContextTransformInfoObjectConfig
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs abeClientInformation transformInfoInterface
                lappend jctorCalls [list jctor_CompoundContextTransformInfoObjectConfig_1 {*}$jctorArgs]
                next $abeClientInformation $transformInfoInterface
                my initFields_CompoundContextTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs abeClientInformation transformInfoInterface document
                lappend jctorCalls [list jctor_CompoundContextTransformInfoObjectConfig_2 {*}$jctorArgs]
                next $abeClientInformation $transformInfoInterface $document
                my initFields_CompoundContextTransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs abeClientInformation transformInfoInterface name type
                lappend jctorCalls [list jctor_CompoundContextTransformInfoObjectConfig_3 {*}$jctorArgs]
                next $abeClientInformation $transformInfoInterface $name $type
                my initFields_CompoundContextTransformInfoObjectConfig
                break
            }
            ::error "No matching CompoundContextTransformInfoObjectConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CompoundContextTransformInfoObjectConfig_1 {abeClientInformation transformInfoInterface} {
        
    }
    
    method jctor_CompoundContextTransformInfoObjectConfig_2 {abeClientInformation transformInfoInterface document} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method jctor_CompoundContextTransformInfoObjectConfig_3 {abeClientInformation transformInfoInterface name type} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        set storeName [[my getTransformInfoInterface] getStoreName]
        set httpTransformInfoInterface [my getTransformInfoInterface]
        set templateNameOverride [[::StringUtil::getInstance] getNonNull [[$httpTransformInfoInterface getPropertiesHashMap] get [[::TransformInfoData::getInstance] jget PARTIAL]]]
        set stringBuffer [::StringMaker new]
        $stringBuffer append $storeName
        $stringBuffer append $templateNameOverride
        $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $stringBuffer append [::RootTransformInfoData::staticGet_NAME]
        set rootComponentInterface [[::TransformFactory::getInstance] getInstance [my jget abeClientInformation] [jstr $stringBuffer] [my getTransformInfoInterface]]
        set viewVector [my getTransformDomNodes]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Root View Called with: " [jstr [$viewVector size]]] [self] "get(transformInfoInterface)"
        }
        set rootView [$rootComponentInterface view]
        set startXMLHeader "<xsl:text disable-output-escaping=\"yes\" ><!\[CDATA\["
        set endXMLHeader "\]\]></xsl:text>"
        set size [$viewVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set objectConfigTransformInfoDomNode [$viewVector get $index]
            set templateKey [$objectConfigTransformInfoDomNode getReplaceKey]
            set componentInterface [[::TransformFactory::getInstance] getInstance [my jget abeClientInformation] [[$objectConfigTransformInfoDomNode getTransformInfoInterface] getName] [my getTransformInfoInterface]]
            set replacementViewString [$componentInterface view]
            set replacementViewString [::DocumentToNode::convertDocumentToNodeString $replacementViewString]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append $startXMLHeader
            $stringBuffer append $replacementViewString
            $stringBuffer append $endXMLHeader
            set templateValue [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append "Replacing: "
                $stringBuffer append $templateKey
                $stringBuffer append " with "
                $stringBuffer append $templateValue
                $logUtil putF [jstr $stringBuffer] [self] "get()"
            }
            set replace [::Replace new $templateKey $templateValue]
            set rootView [$replace all $rootView]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "End: Result of a compound view: " $rootView] [self] "get()"
        }
        return $rootView
            return
        }
        return [next {*}$args]
    }
    

    method createInputStream {} {
        set completeTemplateViewBytes [jgetbytes [my get]]
        set bais [::ByteArrayInputStream new $completeTemplateViewBytes]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Template: " [jstr [jstringfrom $completeTemplateViewBytes]]] [self] "createInputStream()"
        }
        return $bais
    }
}
jregisterclass {views.compound.objectConfig.CompoundContextTransformInfoObjectConfig} ::CompoundContextTransformInfoObjectConfig

namespace eval ::CompoundContextTransformInfoObjectConfig {
}


