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

if {[info object isa class ::TransformInfoPropertiesFactory]} {
    oo::define ::TransformInfoPropertiesFactory superclass ::JObject
} else {
oo::class create ::TransformInfoPropertiesFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoPropertiesFactory {
    method initDefaults_TransformInfoPropertiesFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoPropertiesFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoPropertiesFactory
        next
        my initFields_TransformInfoPropertiesFactory
    }
    

    method getInstance {node} {
        set transformInfoChildNodeList [$node getChildNodes]
        set transformInfoData [::TransformInfoData::getInstance]
        set attributes [$node getAttributes]
        set attrNode [$attributes getNamedItem [$transformInfoData jget NAME]]
        set name [$attrNode getValue]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat [string cat [[::CommonLabels::getInstance] jget NEXT] " View Name: "] $name] [self] "toTransformInfoPropertiesHashMap()"
        }
        set labelNode [::DomSearchHelper::getNodeNoThrow [$transformInfoData jget LABEL] $transformInfoChildNodeList]
        set label [::DomNodeHelper::getTextNodesValue $labelNode]
        if {[expr {$label eq {}}]} {
            set label $name
        }
        set descriptionNode [::DomSearchHelper::getNode [$transformInfoData jget DESCRIPTION] $transformInfoChildNodeList]
        set description [::DomNodeHelper::getTextNodesValue $descriptionNode]
        set objectFileNode [::DomSearchHelper::getNode [$transformInfoData jget OBJECTFILENAME] $transformInfoChildNodeList]
        set objectFileName [::DomNodeHelper::getTextNodeValue $objectFileNode]
        set objectConfigFileNode [::DomSearchHelper::getNode [$transformInfoData jget OBJECTCONFIGFILENAME] $transformInfoChildNodeList]
        set objectConfigFileName [::DomNodeHelper::getTextNodeValue $objectConfigFileNode]
        set templateFileNode [::DomSearchHelper::getNode [$transformInfoData jget TEMPLATEFILENAME] $transformInfoChildNodeList]
        set templateFileName [::DomNodeHelper::getTextNodeValue $templateFileNode]
        set transformInfoProperties [::TransformInfoProperties new $name $label $description $objectFileName $objectConfigFileName $templateFileName]
        return $transformInfoProperties
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory} ::TransformInfoPropertiesFactory

namespace eval ::TransformInfoPropertiesFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoPropertiesFactory new]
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
        return [::TransformInfoPropertiesFactory::staticGet_instance]
    }
}


