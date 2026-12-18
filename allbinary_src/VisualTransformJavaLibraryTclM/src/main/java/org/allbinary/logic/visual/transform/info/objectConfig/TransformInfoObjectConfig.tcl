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
# package org.allbinary.logic.visual.transform.info.objectConfig

if {[info object isa class ::TransformInfoObjectConfig]} {
    oo::define ::TransformInfoObjectConfig superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfig {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfig {
    method initDefaults_TransformInfoObjectConfig {} {
        my variable logUtil commonStrings ownerTransformInfoInterface document outputTypeName
        set logUtil {}
        set commonStrings {}
        set ownerTransformInfoInterface {}
        set document {}
        set outputTypeName {}
    }
    method initFields_TransformInfoObjectConfig {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfoObjectConfig
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_TransformInfoObjectConfig_1 {*}$jctorArgs]
                next 
                my initFields_TransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs transformInfoInterface document
                lappend jctorCalls [list jctor_TransformInfoObjectConfig_2 {*}$jctorArgs]
                next 
                my initFields_TransformInfoObjectConfig
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs transformInfoInterface name type
                lappend jctorCalls [list jctor_TransformInfoObjectConfig_3 {*}$jctorArgs]
                next 
                my initFields_TransformInfoObjectConfig
                break
            }
            ::error "No matching TransformInfoObjectConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoObjectConfig_1 {transformInfoInterface} {
        my jset ownerTransformInfoInterface $transformInfoInterface
        my createDocument
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "TransformInfo: "
            if {[expr {[my jget ownerTransformInfoInterface] ne {}}]} {
                $stringBuffer append [[my jget ownerTransformInfoInterface] getName]
            } else {
                $stringBuffer append "No Owner!?#@"
            }
            $stringBuffer append "\nConstructed with document: "
            $stringBuffer append [jstr [self]]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "Constructor(TransformInfoInterface)"
        }
    }
    
    method jctor_TransformInfoObjectConfig_2 {transformInfoInterface document} {
        my jset ownerTransformInfoInterface $transformInfoInterface
        my jset document $document
        set node [::DomSearchHelper::getNodeNoThrow [[::OutputTypeData::getInstance] jget NAME] [[my getRootNode] getChildNodes]]
        if {[expr {$node ne {}}]} {
            my setOutputTypeName [::DomNodeHelper::getTextNodeValue $node]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "TransformInfo: "
            if {[expr {[my jget ownerTransformInfoInterface] ne {}}]} {
                $stringBuffer append [[my jget ownerTransformInfoInterface] getName]
            } else {
                $stringBuffer append "No Owner!?#@"
            }
            $stringBuffer append "\nConstructed with document: "
            $stringBuffer append [jstr [self]]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "Constructor(TransformInfoInterface, Document)"
        }
    }
    
    method jctor_TransformInfoObjectConfig_3 {transformInfoInterface name type} {
        my jset ownerTransformInfoInterface $transformInfoInterface
        my createDocument
        set configNameAttr [[my jget document] createAttribute [[::TransformInfoObjectConfigData::getInstance] jget NAME]]
        $configNameAttr setValue $name
        set objectConfigNode [[[my jget document] getElementsByTagName [[::TransformInfoObjectConfigData::getInstance] jget NAME]] item 0]
        $objectConfigNode appendChild $configNameAttr
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "TransformInfo: "
            if {[expr {[my jget ownerTransformInfoInterface] ne {}}]} {
                $stringBuffer append [[my jget ownerTransformInfoInterface] getName]
            } else {
                $stringBuffer append "No Owner!?#@"
            }
            $stringBuffer append "\nConstructed with document: "
            $stringBuffer append [jstr [self]]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "Constructor(TransformInfoInterface, name, type)"
        }
    }
    

    method createDocument {} {
        my variable document
        my jset document [::DomDocumentHelper::create]
        set objectConfigNode [$document createElement [[::TransformInfoObjectConfigData::getInstance] jget NAME]]
        $document appendChild $objectConfigNode
    }
    

    method getTransformInfoInterface {} {
        return [my jget ownerTransformInfoInterface]
    }
    

    method toXmlDoc {} {
        return [my jget document]
    }
    

    method setDocument {document} {
        my jset document $document
    }
    

    method containsView {transformInfoInterface} {
        set objectConfigNode [[[my jget document] getElementsByTagName [[::TransformInfoObjectConfigData::getInstance] jget NAME]] item 0]
        set viewNodeList [$objectConfigNode getChildNodes]
        set numberOfViews [$viewNodeList getLength]
        for {set index 0} {[expr {$index < $numberOfViews}]} {jpostincr index 1} {
            set viewNode [$viewNodeList item $index]
            set viewAttributes [$viewNode getAttributes]
            set attrNode [$viewAttributes getNamedItem [[::TransformInfoData::getInstance] jget NAME]]
            if {[expr {[[$transformInfoInterface getName] compareTo [$attrNode getValue]] == 0}]} {
                return true
            }
        }
        return false
    }
    

    method getTemplateAttributes {} {
        set componentNode [[[my jget document] getElementsByTagName [[::TransformInfoObjectConfigData::getInstance] jget NAME]] item 0]
        return [$componentNode getAttributes]
    }
    

    method getName {} {
        set attrNode [[my getTemplateAttributes] getNamedItem [[::TransformInfoObjectConfigData::getInstance] jget NAME]]
        return [$attrNode getValue]
    }
    

    method setName {name} {
        set attrNode [[my getTemplateAttributes] getNamedItem [[::TransformInfoObjectConfigData::getInstance] jget NAME]]
        $attrNode setValue $name
    }
    

    method getNodeVector {nodeName} {
        set componentsNodeList [[my jget document] getElementsByTagName $nodeName]
        if {[expr {[expr {$componentsNodeList ne {}}] && [expr {[$componentsNodeList getLength] > 0}]}]} {
            set viewNodeVector [::DomSearchHelper::getAllNodes [[::TransformInfoData::getInstance] jget NAME] [[$componentsNodeList item 0] getChildNodes]]
            set numberOfViews [$viewNodeVector size]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Number Of "
                $stringBuffer append $nodeName
                $stringBuffer append " Nodes: "
                $stringBuffer appendint $numberOfViews
                [my jget logUtil] putF [jstr $stringBuffer] [self] "getNodeVector(nodename)"
            }
            return $viewNodeVector
        }
        return [::BasicArrayListD new]
    }
    
    method getTransformDomNodes {args} {
        if {[llength $args] == 1} {
            lassign $args nodeName
        set viewVector [::BasicArrayListD new]
        set viewNodeVector [my getNodeVector $nodeName]
        set size [$viewNodeVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set viewNode [$viewNodeVector get $index]
            $viewVector add [::TransformInfoDomNode new $viewNode]
        }
        return $viewVector
            return
        }
        if {[llength $args] == 0} {
        return [my getTransformDomNodes [[::TransformInfosData::getInstance] jget GROUP]]
            return
        }
        return [next {*}$args]
    }
    
    method getTransforms {args} {
        if {[llength $args] == 1} {
            lassign $args nodeName
        set viewVector [::BasicArrayListD new]
        set viewNodeVector [my getNodeVector $nodeName]
        set size [$viewNodeVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set viewNode [$viewNodeVector get $index]
            $viewVector add [[::TransformInfoDomNode new $viewNode] getTransformInfoInterface]
        }
        return $viewVector
            return
        }
        if {[llength $args] == 0} {
        return [my getTransforms [[::TransformInfosData::getInstance] jget NAME]]
            return
        }
        return [next {*}$args]
    }
    

    method getTransformsGroup {group} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Started: " $group] [self] "getTransformsGroup()"
        }
        set viewVector [::BasicArrayListD new]
        set GROUP [[::TransformInfosData::getInstance] jget GROUP]
        set componentsNodeList [[my jget document] getElementsByTagName $GROUP]
        if {[expr {[expr {$componentsNodeList ne {}}] && [expr {[$componentsNodeList getLength] > 0}]}]} {
            set componentsNode [$componentsNodeList item 0]
            set length [$componentsNodeList getLength]
            for {set index 0} {[expr {$index < $length}]} {jpostincr index 1} {
                set node [$componentsNodeList item $index]
                set attributes [$node getAttributes]
                set attrNode [$attributes getNamedItem $GROUP]
                set value [$attrNode getValue]
                if {[expr {[jcompareto $value $group] == 0}]} {
                    set componentsNode $node
                    break
                }
            }
            set viewNodeVector [::DomSearchHelper::getAllNodes [[::TransformInfoData::getInstance] jget NAME] [$componentsNode getChildNodes]]
            set numberOfViews [$viewNodeVector size]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Number Of Nodes: " [jstr $numberOfViews]] [self] "getTransformsGroup()"
            }
            set size [$viewNodeVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set viewNode [$viewNodeVector get $index]
                $viewVector add [::TransformInfoDomNode new $viewNode]
            }
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                if {[expr {$componentsNodeList eq {}}]} {
                    $logUtil putF "Number Of Nodes: NULL" [self] "getTransformsGroup()"
                } else {
                    $logUtil putF "Number Of Nodes: 0" [self] "getTransformsGroup()"
                }
            }
        }
        return $viewVector
    }
    
    
    

    method getGroupTransforms {} {
        return [my getTransforms [[::TransformInfosData::getInstance] jget GROUP]]
    }
    

    method getParentTransforms {} {
        return [my getTransforms [[::TransformInfoData::getInstance] jget PARENT]]
    }
    

    method getRootNode {} {
        return [[[my jget document] getElementsByTagName [[::TransformInfoObjectConfigData::getInstance] jget NAME]] item 0]
    }
    

    method setOutputTypeName {outputTypeName} {
        my jset outputTypeName $outputTypeName
    }
    

    method getOutputTypeName {} {
        return [my jget outputTypeName]
    }
    

    method getInputOutputTypeName {} {
        set node [::DomSearchHelper::getNode [[::InputOutputTypeData::getInstance] jget NAME] [[my getRootNode] getChildNodes]]
        return [::DomNodeHelper::getTextNodeValue $node]
    }
    

    method getInputOutputTypeFile {} {
        set node [::DomSearchHelper::getNode [[::InputOutputTypeData::getInstance] jget FILE] [[my getRootNode] getChildNodes]]
        return [::DomNodeHelper::getTextNodeValue $node]
    }
    

    method getImportUriPath {} {
        set node [::DomSearchHelper::getNode [[::XslData::getInstance] jget ROOT_IMPORT_URI] [[my getRootNode] getChildNodes]]
        return [::DomNodeHelper::getTextNodeValue $node]
    }
    

    method toString {} {
        my variable document
        try {
            if {[expr {$document ne {}}]} {
                return [::XmlDocumentHelper::toString1 $document]
            } else {
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] putF "DOM Document error" [self] [[my jget commonStrings] jget TOSTRING]
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig} ::TransformInfoObjectConfig {::TransformInfoObjectConfigInterface}

namespace eval ::TransformInfoObjectConfig {
}


