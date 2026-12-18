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
# package views.business.context.modules.storefront.customizer

if {[info object isa class ::CustomizerUtil]} {
    oo::define ::CustomizerUtil superclass ::JObject
} else {
oo::class create ::CustomizerUtil {
    superclass ::JObject
}
}

oo::define ::CustomizerUtil {
    method initDefaults_CustomizerUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CustomizerUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_CustomizerUtil
        next
        my initFields_CustomizerUtil
    }
    

    method getTransformInfoInterfaceToCustomize {customizerTransformInfoInterface transformInfoInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$customizerTransformInfoInterface getName]] [self] "getTransformInfoInterfaceToCustomize()"
        }
        set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
        set viewName [$transformInfoInterface getName]
        set httpTransformInfoInterface $customizerTransformInfoInterface
        set customizedTransformInfoInterface [$transformInfoEntityInterface get $viewName [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
        return $customizedTransformInfoInterface
    }
    

    method getTransformInfoObjectConfigComponentNodesToCustomize {customizerTransformInfoInterface transformInfoInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$customizerTransformInfoInterface getName]] [self] "getTransformInfoObjectConfigComponentNodesToCustomize()"
        }
        set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
        set viewName [$transformInfoInterface getName]
        set httpTransformInfoInterface $customizerTransformInfoInterface
        set customizedTransformInfoInterface [$transformInfoEntityInterface get $viewName [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
        return [my getTransformInfoObjectConfigComponentNodes $customizedTransformInfoInterface]
    }
    

    method getTransformInfoObjectConfigComponentNodes {transformInfoInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "getTransformInfoObjectConfigComponentNodes()"
        }
        set transformInfoObjectConfigInterface [$transformInfoInterface getObjectConfigInterface]
        return [$transformInfoObjectConfigInterface getTransforms]
    }
    

    method getTransformInfoObjectConfigGroupComponentNodes {transformInfoInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "getTransformInfoObjectConfigComponentNodes()"
        }
        set transformInfoObjectConfigInterface [$transformInfoInterface getObjectConfigInterface]
        return [$transformInfoObjectConfigInterface getGroupTransforms]
    }
    

    method insert {transformInfoInterface domNodeInterface} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "insert()"
        }
        set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
        set allViewsToBeModified [my getTransformInfoObjectConfigGroupComponentNodes $transformInfoInterface]
        set document [::DomDocumentHelper::create]
        $document appendChild [$domNodeInterface toXmlNode $document]
        set documentString [::XmlDocumentHelper::toString1 $document]
        set stringBuffer [::StringMaker new]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $stringBuffer append "Total Views For Modification: "
            $stringBuffer appendint [$allViewsToBeModified size]
            $stringBuffer append " New Xml/Data: "
            $stringBuffer append $documentString
            $logUtil putF [jstr $stringBuffer] [self] "insert()"
        }
        $transformInfoInterface setData $documentString
        set size [$allViewsToBeModified size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set transformInfo [$allViewsToBeModified get $index]
            set viewNameOfViewToBeModified [$transformInfo getName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [$transformInfoInterface getName]
                $stringBuffer append " is modifying view: "
                $stringBuffer append $viewNameOfViewToBeModified
                $logUtil putF [jstr $stringBuffer] [self] "insert()"
            }
            set httpTransformInfoInterface $transformInfoInterface
            set specifiedTransformInfoInterface [$transformInfoEntityInterface get $viewNameOfViewToBeModified [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
            if {[expr {$specifiedTransformInfoInterface eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append [$transformInfoInterface getName]
                    $stringBuffer append " is unable to add data to view: "
                    $stringBuffer append $viewNameOfViewToBeModified
                    $stringBuffer append " since it does not exist"
                    $logUtil putF [jstr $stringBuffer] [self] "insert()"
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat [string cat [$transformInfoInterface getName] " is adding data to view: "] $viewNameOfViewToBeModified] [self] "insert()"
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append $viewNameOfViewToBeModified
                    $stringBuffer append " is changing data in "
                    $stringBuffer append [jstr [$specifiedTransformInfoInterface getDataFilePath]]
                    $stringBuffer append " to the following data:\n"
                    $stringBuffer append $documentString
                    $logUtil putF [jstr $stringBuffer] [self] "insert()"
                }
                my write $specifiedTransformInfoInterface $documentString
            }
        }
    }
    

    method write {specifiedTransformInfoInterface documentString} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$specifiedTransformInfoInterface getName]] [self] "write()"
        }
        set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
        $specifiedTransformInfoInterface setData $documentString
        $transformInfoEntityInterface update [$specifiedTransformInfoInterface toHashMap]
    }
    

    method getViewDataForComponentsInObjectConfig {transformInfoInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "View Name: " [$transformInfoInterface getName]] [self] "getViewDataForComponentsInObjectConfig()"
        }
        set transformInfoObjectConfigInterface [$transformInfoInterface getObjectConfigInterface]
        set allViewsToBeModified [$transformInfoObjectConfigInterface getGroupTransforms]
        set transformInfoEntityInterface [::TransformInfoEntityBuilder::getInstance]
        set size [$allViewsToBeModified size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextTransformInfoInterface [$allViewsToBeModified get $index]
            set viewNameOfViewToBeModified [$nextTransformInfoInterface getName]
            set httpTransformInfoInterface $transformInfoInterface
            set specifiedTransformInfoInterface [$transformInfoEntityInterface get $viewNameOfViewToBeModified [$httpTransformInfoInterface getPropertiesHashMap] [$httpTransformInfoInterface getPageContext]]
            return [$specifiedTransformInfoInterface getDataDocument]
        }
        ::error [jexception Exception "No Components Specified in ObjectConfig"]
    }
}
jregisterclass {views.business.context.modules.storefront.customizer.CustomizerUtil} ::CustomizerUtil

namespace eval ::CustomizerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CustomizerUtil new]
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
        return [::CustomizerUtil::staticGet_instance]
    }
}


