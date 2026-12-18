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

if {[info object isa class ::TransformInfoDomNode]} {
    oo::define ::TransformInfoDomNode superclass ::JObject
} else {
oo::class create ::TransformInfoDomNode {
    superclass ::JObject
}
}

oo::define ::TransformInfoDomNode {
    method initDefaults_TransformInfoDomNode {} {
        my variable logUtil transformInfoInterface mappedName
        set logUtil {}
        set transformInfoInterface {}
        set mappedName {}
    }
    method initFields_TransformInfoDomNode {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfoDomNode
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TransformInfoDomNode_1 {*}$jctorArgs]
                next 
                my initFields_TransformInfoDomNode
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {TransformInfoInterface}]} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_TransformInfoDomNode_2 {*}$jctorArgs]
                next 
                my initFields_TransformInfoDomNode
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface String}]} {
                lassign $jctorArgs transformInfoInterface mappedName
                lappend jctorCalls [list jctor_TransformInfoDomNode_3 {*}$jctorArgs]
                next 
                my initFields_TransformInfoDomNode
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {String String}]} {
                lassign $jctorArgs name mappedName
                lappend jctorCalls [list jctor_TransformInfoDomNode_4 {*}$jctorArgs]
                next 
                my initFields_TransformInfoDomNode
                break
            }
            ::error "No matching TransformInfoDomNode constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoDomNode_1 {node} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Constructing TransformInfo From TransformInfoDomNode: " [jstr [$node getNodeName]]] [self] "TransformInfoDomNode(Node node)"
        }
        set transformInfoData [::TransformInfoData::getInstance]
        set attributes [$node getAttributes]
        set attrNode [$attributes getNamedItem [$transformInfoData jget NAME]]
        set name [$attrNode getValue]
        set nodeList [$node getChildNodes]
        if {[expr {[$nodeList getLength] > 1}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Constructing Complete TransformInfo Node For: "
                $stringBuffer append $name
                $stringBuffer append " with "
                $stringBuffer appendint [jint [$nodeList getLength]]
                $stringBuffer append " children"
                [my jget logUtil] putF [jstr $stringBuffer] [self] "TransformInfoObjectConfigComponent(Node node)"
            }
            set objectFileNameNode [::DomSearchHelper::getNode [$transformInfoData jget OBJECTFILENAME] $nodeList]
            set objectFileName [::DomNodeHelper::getTextNodeValue $objectFileNameNode]
            set objectConfigFileNameNode [::DomSearchHelper::getNode [$transformInfoData jget OBJECTCONFIGFILENAME] $nodeList]
            set objectConfigFileName [::DomNodeHelper::getTextNodeValue $objectConfigFileNameNode]
            set templateFileNameNode [::DomSearchHelper::getNode [$transformInfoData jget TEMPLATEFILENAME] $nodeList]
            set templateFileName [::DomNodeHelper::getTextNodeValue $templateFileNameNode]
            set dataFileNameNode [::DomSearchHelper::getNode [$transformInfoData jget DATAFILENAME] $nodeList]
            set dataFileName [::DomNodeHelper::getTextNodeValue $dataFileNameNode]
            my jset transformInfoInterface [::TransformInfo new $name $objectFileName $objectConfigFileName $templateFileName $dataFileName]
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Constructing Partial TransformInfo Node For: "
                $stringBuffer append $name
                $stringBuffer append " with "
                $stringBuffer appendint [jint [$nodeList getLength]]
                $stringBuffer append " children"
                [my jget logUtil] putF [jstr $stringBuffer] [self] "TransformInfoObjectConfigComponent(Node node)"
            }
            my jset transformInfoInterface [::TransformInfo new $name]
        }
        set templateAttrNode [$attributes getNamedItem [$transformInfoData jget MAPPED]]
        if {[expr {$templateAttrNode ne {}}]} {
            my jset mappedName [$templateAttrNode getValue]
        } else {
            my jset mappedName [[my getTransformInfoInterface] getName]
        }
    }
    
    method jctor_TransformInfoDomNode_2 {transformInfoInterface} {
        my jset transformInfoInterface $transformInfoInterface
        my jset mappedName [$transformInfoInterface getName]
    }
    
    method jctor_TransformInfoDomNode_3 {transformInfoInterface mappedName} {
        my jset transformInfoInterface $transformInfoInterface
        my jset mappedName $mappedName
    }
    
    method jctor_TransformInfoDomNode_4 {name mappedName} {
        my jset transformInfoInterface [::TransformInfo new $name]
        my jset mappedName $mappedName
    }
    

    method getTransformInfoInterface {} {
        return [my jget transformInfoInterface]
    }
    

    method getMappedName {} {
        return [my jget mappedName]
    }
    

    method getReplaceKey {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "<transform:component name=\""
        $stringBuffer append "body"
        $stringBuffer append "\"/>"
        set key [jstr $stringBuffer]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Component Key: " $key] [self] "getReplaceKey()"
        }
        return $key
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoDomNode} ::TransformInfoDomNode

namespace eval ::TransformInfoDomNode {
}


