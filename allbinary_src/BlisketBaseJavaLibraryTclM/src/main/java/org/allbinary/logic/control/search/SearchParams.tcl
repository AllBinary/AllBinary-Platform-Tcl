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
# package org.allbinary.logic.control.search

if {[info object isa class ::SearchParams]} {
    oo::define ::SearchParams superclass ::JObject
} else {
oo::class create ::SearchParams {
    superclass ::JObject
}
}

oo::define ::SearchParams {
    method initDefaults_SearchParams {} {
        my variable columnsAndSearchValues order sortBy listLength startPage endPage
        set columnsAndSearchValues {}
        set order {}
        set sortBy {}
        set listLength {}
        set startPage {}
        set endPage {}
    }
    method initFields_SearchParams {} {
        
        
        
        
        
        
        return
    }
    
    constructor {request} {
        my initDefaults_SearchParams
        next
        my jset columnsAndSearchValues [[::StdUtil::getInstance] createHashMap]
        my setLength [$request getParameter [::SearchData::staticGet_LENGTH]]
        my setOrder [$request getParameter [::SearchData::staticGet_ORDER]]
        set page [$request getParameter [::SearchData::staticGet_PAGE]]
        my setStartPage $page
        my setEndPage $page
        my setSortBy [$request getParameter [::SearchData::staticGet_SORTBY]]
        set index 0
        set columnName [$request getParameter [string cat [::SearchData::staticGet_COLUMNNAME] "\[0\]"]]
        set columnValue [$request getParameter [string cat [::SearchData::staticGet_COLUMNVALUE] "\[0\]"]]
        while {[expr {$columnName ne {}}]} {
            my add $columnName $columnValue
            jpostincr index 1
            set columnName [$request getParameter [string cat [string cat [string cat [::SearchData::staticGet_COLUMNNAME] "\["] [jstr $index]] "\]"]]
            set columnValue [$request getParameter [string cat [string cat [string cat [::SearchData::staticGet_COLUMNVALUE] "\["] [jstr $index]] "\]"]]
        }
    }
    

    method add {column value} {
        [my jget columnsAndSearchValues] put $column $value
    }
    

    method setOrder {value} {
        my jset order $value
    }
    

    method setSortBy {value} {
        my jset sortBy $value
    }
    

    method setLength {value} {
        my jset listLength $value
    }
    

    method setStartPage {value} {
        my jset startPage $value
    }
    

    method setEndPage {value} {
        my jset endPage $value
    }
    

    method get {} {
        return [my jget columnsAndSearchValues]
    }
    

    method getOrder {} {
        return [my jget order]
    }
    

    method getSortBy {} {
        return [my jget sortBy]
    }
    

    method getLength {} {
        return [my jget listLength]
    }
    

    method getLengthInt {} {
        my variable listLength
        if {[expr {$listLength ne {}}]} {
            return $listLength
        } else {
            return 0
        }
    }
    

    method getStartPage {} {
        return [my jget startPage]
    }
    

    method getEndPage {} {
        return [my jget endPage]
    }
    

    method getStartPageInt {} {
        my variable startPage
        if {[expr {$startPage ne {}}]} {
            return $startPage
        } else {
            return 0
        }
    }
    

    method getEndPageInt {} {
        my variable endPage
        if {[expr {$endPage ne {}}]} {
            return $endPage
        } else {
            return 0
        }
    }
    

    method getParamsNode {document} {
        set paramsNode [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_PARAMS] [::SearchData::staticGet_PARAMS]]
        $paramsNode appendChild [my getFieldsNode $document]
        $paramsNode appendChild [my getOrderNode $document]
        $paramsNode appendChild [my getSortByNode $document]
        $paramsNode appendChild [my getLengthNode $document]
        return $paramsNode
    }
    

    method getFieldsNode {document} {
        my variable columnsAndSearchValues
        set fieldsNode [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_FIELDS] [jstr [$columnsAndSearchValues size]]]
        set set [$columnsAndSearchValues keySet]
        set searchValueArray [$set toArray]
        set size [$searchValueArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set key [$searchValueArray get $index]
            set searchValue [$columnsAndSearchValues get $key]
            $fieldsNode appendChild [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_FIELD] $key [::ToDomHelper::convertNull $searchValue]]
        }
        return $fieldsNode
    }
    

    method getOrderNode {document} {
        return [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_ORDER] [::ToDomHelper::convertNull [my getOrder]]]
    }
    

    method getSortByNode {document} {
        return [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_SORTBY] [::ToDomHelper::convertNull [my getSortBy]]]
    }
    

    method getLengthNode {document} {
        return [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_LENGTH] [::ToDomHelper::convertNull [my getLength]]]
    }
}
jregisterclass {org.allbinary.logic.control.search.SearchParams} ::SearchParams

namespace eval ::SearchParams {
}


