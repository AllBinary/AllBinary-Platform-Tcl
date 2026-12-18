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
# package org.allbinary.business.category

if {[info object isa class ::CategoryUtil]} {
    oo::define ::CategoryUtil superclass ::JObject
} else {
oo::class create ::CategoryUtil {
    superclass ::JObject
}
}

oo::define ::CategoryUtil {
    method initDefaults_CategoryUtil {} {
    }
    method initFields_CategoryUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.business.category.CategoryUtil} ::CategoryUtil

namespace eval ::CategoryUtil {
    proc getPathLevel {categoryPath} {
        set count [::StringUtils::countMatches [jstr $categoryPath] [[::AbPathData::getInstance] jget SEPARATOR]]
        return $count
    }
    proc getNameFromNode {node} {
        set attributes [$node getAttributes]
        set attrNode [$attributes getNamedItem [[::CategoryData::getInstance] jget LABEL]]
        if {[expr {$attrNode ne {}}]} {
            return [$attrNode getValue]
        } else {
            set labelNode [::DomSearchHelper::getNodeNoThrow [[::CategoryData::getInstance] jget LABEL] [$node getChildNodes]]
            if {[expr {$labelNode ne {}}]} {
                return [::DomNodeHelper::getTextNodeValue $labelNode]
            }
        }
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}


