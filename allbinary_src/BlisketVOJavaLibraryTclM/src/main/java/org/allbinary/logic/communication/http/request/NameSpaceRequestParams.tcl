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
# package org.allbinary.logic.communication.http.request
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RequestParams}

#containing string values and other hashmaps of the like
if {[info object isa class ::NameSpaceRequestParams]} {
    oo::define ::NameSpaceRequestParams superclass ::RequestParams
} else {
oo::class create ::NameSpaceRequestParams {
    superclass ::RequestParams
}
}

oo::define ::NameSpaceRequestParams {
    method initDefaults_NameSpaceRequestParams {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NameSpaceRequestParams {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_NameSpaceRequestParams
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_NameSpaceRequestParams_1 {*}$jctorArgs]
                next 
                my initFields_NameSpaceRequestParams
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs httpServletRequest
                lappend jctorCalls [list jctor_NameSpaceRequestParams_2 {*}$jctorArgs]
                next $httpServletRequest
                my initFields_NameSpaceRequestParams
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {PageContext}]} {
                lassign $jctorArgs pageContext
                lappend jctorCalls [list jctor_NameSpaceRequestParams_3 {*}$jctorArgs]
                next $pageContext
                my initFields_NameSpaceRequestParams
                break
            }
            ::error "No matching NameSpaceRequestParams constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_NameSpaceRequestParams_1 {} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF "Constructing empty" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method jctor_NameSpaceRequestParams_2 {httpServletRequest} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF "Constructing from HttpServletRequest" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method jctor_NameSpaceRequestParams_3 {pageContext} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF "Constructing from PageContext" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method createPackageNode {document packageName packagePropertiesHashMap} {
        set node [$document createElement $packageName]
        set propertyKeySet [$packagePropertiesHashMap keySet]
        set propertyKeySetArray [$propertyKeySet toArray]
        set size [$propertyKeySetArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set propertyName [$propertyKeySetArray get $index]
            set propertyValue [$packagePropertiesHashMap get $propertyName]
            set propertyNode [::ModDomHelper::createTextNode $document $propertyName $propertyValue]
            $node appendChild $propertyNode
        }
        return $node
    }
    

    method createPackageMultiNode {document nameSpaceRequestParam packageName packagePropertiesHashMap} {
        set beginIndex [jstringfind $packageName [jchar [scan "\[" %c]] first]
        set indexValue [jsubstring $packageName [jint [expr {$beginIndex + 1}]] [jint [expr {[string length $packageName] - 1}]]]
        set multiElementPackage [jsubstring $packageName 0 $beginIndex]
        set selectedValue [$nameSpaceRequestParam getValue]
        set propertyValue [$packagePropertiesHashMap get [::DomData::staticGet_VALUE]]
        if {[expr {[jcompareto $propertyValue [::NameSpaceRequestParamData::staticGet_VALUE]] != 0}]} {
            set selectedValue $propertyValue
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat [string cat [string cat [string cat [string cat "\nAppending Multinode Element: " $multiElementPackage] "\["] $indexValue] "\] "] $selectedValue] [self] "createPackageMultiNode"
        }
        set nextNode [::ModDomHelper::createNameValueNodes $document $multiElementPackage $selectedValue]
        set indexNode [::ModDomHelper::createTextNode $document [::DomData::staticGet_INDEX] $indexValue]
        $nextNode appendChild $indexNode
        return $nextNode
    }
    

    method getRootNode {rootElementPackage packagePropertiesHashMap document} {
        my variable logUtil
        set rootNode [::DomSearchHelper::getNodeNoThrow $rootElementPackage [$document getChildNodes]]
        if {[expr {$rootNode eq {}}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF [string cat [string cat [string cat [string cat "\nAppending Document Root: " "\nElementName: "] $rootElementPackage] "\nProperties: "] [jstr $packagePropertiesHashMap]] [self] "getRootNode"
            }
            set node [my createPackageNode $document $rootElementPackage $packagePropertiesHashMap]
            $document appendChild $node
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF [string cat "\nAppended Document Created: " [::XmlDocumentHelper::toString1 $document]] [self] "getRootNode"
            }
            return $node
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF "\nUsing Existing Root Node" [self] "getRootNode"
            }
            return $rootNode
        }
    }
    

    method addNewProperties {document node nextPackagePropertiesHashMap} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            $logUtil putF [jstr [[[[[::StringMaker new] append "\nAdding Any New Properties: "] append [jstr $nextPackagePropertiesHashMap]] append "\nto node: "] append [$node getNodeName]]] [self] "addNewProperties"
        }
        set propertyNameSet [$nextPackagePropertiesHashMap keySet]
        set propertyNameSetArray [$propertyNameSet toArray]
        set size [$propertyNameSetArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextPropertyName [$propertyNameSetArray get $index]
            set propertyValue [[::StringUtil::getInstance] getNonNull [$nextPackagePropertiesHashMap get $nextPropertyName]]
            set valueNode [::DomSearchHelper::getNodeNoThrow $nextPropertyName [$node getChildNodes]]
            if {[expr {$valueNode ne {}}]} {
                set existingElementNodeTextNodeValue [::DomNodeHelper::getTextNodeValue $valueNode]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF [string cat [string cat [string cat [string cat [string cat [string cat [string cat [string cat "\nIf property: \"" $nextPropertyName] " is the same as:\n"] "Node: "] [jstr [$node getNodeName]]] " then: "] $propertyValue] "=="] $existingElementNodeTextNodeValue] [self] "addNewProperties"
                }
                if {[expr {[jcompareto $propertyValue $existingElementNodeTextNodeValue] != 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                        $logUtil putF "At least one Property from NameSpaceRequest Package was different from Node" [self] "addNewProperties"
                    }
                    ::error [jexception Exception "Property Modifications Should Not Occur"]
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF [string cat [string cat [string cat "Adding a new Property: " $nextPropertyName] "="] $propertyValue] [self] "addNewProperties"
                }
                set newPropertyNode [::ModDomHelper::createTextNode $document $nextPropertyName $propertyValue]
                $node appendChild $newPropertyNode
            }
        }
        return $node
    }
    

    method isElementValueTextNodeEqual {nextPackagePropertiesHashMap node} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            $logUtil putF [string cat [string cat [string cat "\nComparing the value property in: " [jstr $nextPackagePropertiesHashMap]] "\nto node child leaves of node: "] [jstr [$node getNodeName]]] [self] "isElementValueTextNodeEqual"
        }
        set propertyValue [$nextPackagePropertiesHashMap get [::DomData::staticGet_VALUE]]
        set valueNode [::DomSearchHelper::getNodeNoThrow [::DomData::staticGet_VALUE] [$node getChildNodes]]
        if {[expr {$valueNode ne {}}]} {
            set existingElementNodeTextNodeValue [::DomNodeHelper::getTextNodeValue $valueNode]
            if {[expr {[jcompareto $propertyValue $existingElementNodeTextNodeValue] == 0}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF "Value Node is the same" [self] "isElementValueTextNodeEqual"
                }
                return true
            }
        } else {
            return true
        }
        return false
    }
    

    method isElementValueTextNodeUnique {nextPackagePropertiesHashMap elementNodeVector} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat [string cat "\nComparing Properties of: " [jstr [$elementNodeVector size]]] " Nodes"] [self] "isElementValueTextNodeUnique"
        }
        set size [$elementNodeVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set existingElementNode [$elementNodeVector get $index]
            if {[my isElementValueTextNodeEqual $nextPackagePropertiesHashMap $existingElementNode]} {
                return $index
            }
        }
        return [expr {-1}]
    }
    

    method addChildren {document rootNode nameSpaceRequestParam} {
        my variable logUtil
        set node $rootNode
        set packageVector [$nameSpaceRequestParam getPackages]
        set size [$packageVector size]
        for {set index 1} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextPackageName [$packageVector get $index]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF [jstr [[[[[::StringMaker new] append "\nTrying to Add Child to Node: "] append [$node getNodeName]] append "\nwith new PackageName: "] append $nextPackageName]] [self] "addChildren"
            }
            set nextPackagePropertiesHashMap [$nameSpaceRequestParam getPackageProperties $index]
            set elementNodeVector [::DomSearchHelper::getAllNodesNoThrow $nextPackageName [$node getChildNodes]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF [string cat [string cat "\nDocument Contains " [jstr [$elementNodeVector size]]] " Node(s) With Same Name"] [self] "addChildren"
            }
            set isElementValueTextNodeUniqueIndex [my isElementValueTextNodeUnique $nextPackagePropertiesHashMap $elementNodeVector]
            if {[expr {[expr {[expr {[$elementNodeVector size] == 0}] || [expr {$isElementValueTextNodeUniqueIndex == [expr {-1}]}]}] && [expr {![jendswith $nextPackageName [[::CommonSeps::getInstance] jget BRACKET_CLOSE]]}]}]} {
                set nextNode [my createPackageNode $document $nextPackageName $nextPackagePropertiesHashMap]
                $node appendChild $nextNode
                set node $nextNode
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF [string cat "\nAppended Package: " [jstr [$node getNodeName]]] [self] "addChildren"
                    $logUtil putF [string cat "\nAppended Document Created: " [::XmlDocumentHelper::toString1 $document]] [self] "addChildren"
                }
            } elseif {[jendswith $nextPackageName [[::CommonSeps::getInstance] jget BRACKET_CLOSE]]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF "Package is MultiNode: just append" [self] "addChildren"
                }
                set nextNode [my createPackageMultiNode $document $nameSpaceRequestParam $nextPackageName $nextPackagePropertiesHashMap]
                $node appendChild $nextNode
                set node $nextNode
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF [string cat "\nAppended Multinode Element: " [::XmlDocumentHelper::toString1 $document]] [self] "addChildren"
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF "Value Node already exists: Now compare (properties to leaf nodes)" [self] "addChildren"
                }
                set nodeNameDuplicateNode [$elementNodeVector get $isElementValueTextNodeUniqueIndex]
                set node [my addNewProperties $document $nodeNameDuplicateNode $nextPackagePropertiesHashMap]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    $logUtil putF "\nDuplicate Node Found: Moving to next child ^" [self] "addChildre"
                }
            }
        }
        return $document
    }
    

    method addNameSpace {key value document} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [jstr [[[[[::StringMaker new] append "NameSpace key: "] append $key] append " Value: "] append $value]] [self] "addNameSpace"
        }
        set nameSpaceRequestParam [::NameSpaceRequestParam new $key $value]
        set packageVector [$nameSpaceRequestParam getPackages]
        set size [$packageVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set packageName [$packageVector get $index]
            set packagePropertiesHashMap [$nameSpaceRequestParam getPackageProperties [$packageVector indexOf $packageName]]
            set rootNode [my getRootNode $packageName $packagePropertiesHashMap $document]
            if {[expr {$index < [jint [expr {$size - 1}]]}]} {
                return [my addChildren $document $rootNode $nameSpaceRequestParam]
            }
        }
        return $document
    }
    

    method toHashMap {} {
        my variable logUtil
        set document [::DomDocumentHelper::create]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set keys [[my getMap] keySet]
        set keyArray [$keys toArray]
        set keySize [$keyArray length]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            $logUtil putF [string cat "NameSpace Request Size: " [jstr [$keys size]]] [self] "toHashMap"
        }
        for {set i 0} {[expr {$i < $keySize}]} {jpostincr i 1} {
            set key [$keyArray get $i]
            set anyType [[my getMap] get $key]
            set className [jclassname $anyType]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                $logUtil putF [string cat "Request Param Class: " $className] [self] "toHashMap"
            }
            if {[jinstanceof [[my getMap] get $key] ::String]} {
                set value [[my getMap] get $key]
                if {[expr {[jstringfind $key [::NameSpaceRequestParamData::staticGet_NAME] first] < 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                        $logUtil putF [string cat [string cat [string cat "Not NameSpace key: " $key] " Value: "] $value] [self] "toHashMap()"
                    }
                    $hashMap put [jstringfrom $key] [jstringfrom $value]
                } else {
                    set document [my addNameSpace [jstringfrom $key] [jstringfrom $value] $document]
                }
            } elseif {[jinstanceof [[my getMap] get $key] ::]} {
                set values [[my getMap] get $key]
                if {[expr {[jstringfind $key [::NameSpaceRequestParamData::staticGet_NAME] first] < 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                        $logUtil putF [string cat [string cat [string cat "Not NameSpace key: " $key] " Value: "] [$values get 0]] [self] "toHashMap()"
                    }
                    $hashMap put [jstringfrom $key] [jstringfrom [$values get 0]]
                } else {
                    set document [my addNameSpace [jstringfrom $key] [jstringfrom [$values get 0]] $document]
                }
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            $logUtil putF [string cat [string cat [string cat [string cat [string cat "NameSpaceRequestParams: " [jstr [my getMap]]] "\ntoHashMap(): "] [jstr $hashMap]] "\nDocument Created: "] [::XmlDocumentHelper::toString1 $document]] [self] "toHashMap()"
        }
        $hashMap put [::NameSpaceRequestParamData::staticGet_DOCUMENT] $document
        return $hashMap
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.NameSpaceRequestParams} ::NameSpaceRequestParams

namespace eval ::NameSpaceRequestParams {
}


