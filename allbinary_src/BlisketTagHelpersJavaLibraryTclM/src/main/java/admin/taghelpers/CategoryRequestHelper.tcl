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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

if {[info object isa class ::CategoryRequestHelper]} {
    oo::define ::CategoryRequestHelper superclass ::ModifyTable
} else {
oo::class create ::CategoryRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::CategoryRequestHelper {
    method initDefaults_CategoryRequestHelper {} {
        my variable logUtil pageContext hashMap request categoryLoaderInterface categoryInterface childCategoryInterface transformInfoInterface
        set logUtil {}
        set pageContext {}
        set hashMap {}
        set request {}
        set categoryLoaderInterface {}
        set categoryInterface {}
        set childCategoryInterface {}
        set transformInfoInterface {}
    }
    method initFields_CategoryRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_CategoryRequestHelper
        next
        my initFields_CategoryRequestHelper
        try {
            my jset request [$pageContext getRequest]
            my jset pageContext $pageContext
            my jset hashMap $hashMap
            my getXmlData
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "CategoryRequestHelper()" $e
            }
        }
    }
    

    method getXmlData {} {
        my variable logUtil categoryInterface childCategoryInterface transformInfoInterface
        try {
            set map [[my jget request] getParameterMap]
            set categoryData [::CategoryData::getInstance]
            set keys [$map keySet]
            set keyArray [$keys toArray]
            set size [$keyArray length]
            if {[expr {$size > 0}]} {
                set xmlRequest [$keyArray get 0]
                set index 1
                while {[expr {[expr {$index < $size}] && [expr {![jstartswith $xmlRequest [::CategoryRequestHelper::staticGet_categoryRequest]]}]}]} {
                    set xmlRequest [$keyArray get $index]
                    if {[jstartswith $xmlRequest [::CategoryRequestHelper::staticGet_categoryRequest]]} {
                        break
                    }
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $logUtil putF $xmlRequest [self] "getXmlData()"
                }
                set document [::DomDocumentHelper::create $xmlRequest]
                set requestNode [::DomSearchHelper::getNode [$categoryData jget REQUEST] [$document getChildNodes]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $logUtil putF [::XmlDocumentHelper::toString1 $document] [self] "getXmlData()"
                }
                my setCategoryLoader $requestNode
                set parentCategoryNode [::DomSearchHelper::getNode [$categoryData jget PARENT] [$requestNode getChildNodes]]
                set categoryNode [::DomSearchHelper::getNode [$categoryData jget NAME] [$parentCategoryNode getChildNodes]]
                my jset categoryInterface [[::StoreCategoryFactory new $transformInfoInterface] getRootInstanceFromNode $categoryNode]
                my jset categoryInterface [[my jget categoryLoaderInterface] get $categoryInterface]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $categoryInterface log
                    $logUtil putF "Loaded Parent Category" [self] "getXmlData()"
                }
                set childCategoryNode [::DomSearchHelper::getNodeNoThrow [$categoryData jget NAME] [$requestNode getChildNodes]]
                if {[expr {$childCategoryNode ne {}}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                        $logUtil putF "Loading Child Category" [self] "getXmlData()"
                    }
                    my jset childCategoryInterface [[::StoreCategoryFactory new $transformInfoInterface] getInstance $childCategoryNode]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                        $childCategoryInterface log
                        $logUtil putF "Loaded Child Category" [self] "getXmlData()"
                    }
                } else {
                    my jset childCategoryInterface $categoryInterface
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "getXmlData()" $e
            }
        }
    }
    

    method setCategoryLoader {requestNode} {
        my variable transformInfoInterface
        set storeNameNode [::DomSearchHelper::getNode [[::StoreFrontData::getInstance] jget NAME] [$requestNode getChildNodes]]
        if {[expr {$storeNameNode ne {}}]} {
            set storeName [::DomNodeHelper::getTextNodeValue $storeNameNode]
            if {[expr {$storeName ne {}}]} {
                set storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
                my jset transformInfoInterface [::TransformInfoBasic new $storeFrontInterface [my jget hashMap] [my jget pageContext]]
                if {[expr {$transformInfoInterface eq {}}]} {
                    ::error [jexception Exception "TransformInfo null"]
                }
                set storeCategoryFactory [::StoreCategoryFactory new $transformInfoInterface]
                my jset categoryLoaderInterface [::CategoryLoaderFactory::getInstance $storeCategoryFactory]
            } else {
                ::error [jexception Exception [string cat "Store Name Error: " $storeName]]
            }
        }
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Successfully Added the following to the Category table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "inserting" [self] "insert()"
            }
            [my jget categoryLoaderInterface] insert [my jget categoryInterface] [my jget childCategoryInterface]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add item to Category"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil childCategoryInterface
        try {
            set success [string cat [string cat [string cat "Successfully Removed " [[::CategoryData::getInstance] jget NAME]] "="] [jstr [$childCategoryInterface getPath]]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Deleting" [self] "delete()"
            }
            [my jget categoryLoaderInterface] delete [my jget categoryInterface] $childCategoryInterface
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            try {
                set error [string cat "Failed to remove category: " [jstr [$childCategoryInterface getPath]]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                    $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
                }
                return $error
            } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                set error "Failed to remove category and show the path of the failed category"
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                    $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e2
                }
                return $error
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method viewCategory {} {
        my variable logUtil
        try {
            set document [[::CategoryComponent new [my jget childCategoryInterface]] toXmlDoc]
            set xmlString [::XmlDocumentHelper::toString1 $document]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $xmlString [self] "viewCategory()"
            }
            return $xmlString
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to get Category"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "viewCategory()" $e
            }
            return $error
        }
    }
    

    method viewCategories {} {
        my variable logUtil
        try {
            set success [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "viewCategories()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view Categories table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "viewCategories()" $e
            }
            return $error
        }
    }
    

    method update {} {
        my variable logUtil
        try {
            set success "New Item Successfully added"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add Item"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.CategoryRequestHelper} ::CategoryRequestHelper

namespace eval ::CategoryRequestHelper {
    variable categoryRequestValue {}
    variable categoryRequestSet 0
    proc staticGet_categoryRequest {} {
        variable categoryRequestValue
        variable categoryRequestSet
        if {!$categoryRequestSet} {
            set categoryRequestSet 1
            set categoryRequestValue [jstr [[[[::StringMaker new] append "<"] append [[::CategoryData::getInstance] jget REQUEST]] append ">"]]
        }
        return $categoryRequestValue
    }
    proc staticSet_categoryRequest {value} {
        variable categoryRequestValue
        variable categoryRequestSet
        set categoryRequestSet 1
        set categoryRequestValue $value
    }
}


