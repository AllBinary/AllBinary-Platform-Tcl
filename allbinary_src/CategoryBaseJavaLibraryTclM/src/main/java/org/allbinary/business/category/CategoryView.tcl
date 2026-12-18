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

if {[info object isa class ::CategoryView]} {
    oo::define ::CategoryView superclass ::JObject
} else {
oo::class create ::CategoryView {
    superclass ::JObject
}
}

oo::define ::CategoryView {
    method initDefaults_CategoryView {} {
        my variable logUtil categoryInterface
        set logUtil {}
        set categoryInterface {}
    }
    method initFields_CategoryView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {categoryInterface} {
        my initDefaults_CategoryView
        next
        my initFields_CategoryView
        my jset categoryInterface $categoryInterface
    }
    

    method getCategoryInterface {} {
        return [my jget categoryInterface]
    }
    

    method toXmlNode {document} {
        set node [$document createElement [[::CategoryData::getInstance] jget NAME]]
        set childCategoryVector [[my jget categoryInterface] getChildNodes]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [string cat "Number Of Children: " [jstr [$childCategoryVector size]]] [self] "toXmlNode"
        }
        set size [$childCategoryVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set anyType [$childCategoryVector get $i]
            set categoryPropertiesInterface {}
            if {[::InterfaceUtil::isImplemented "CategoryPropertiesInterface" $anyType]} {
                set categoryPropertiesInterface $anyType
            } elseif {[::InterfaceUtil::isImplemented "CategoryInterface" $anyType]} {
                set categoryInterface $anyType
                set categoryPropertiesInterface [$categoryInterface getProperties]
            } else {
                set isImpl [::InterfaceUtil::viewAll [jclassname $anyType] [[::CommonSeps::getInstance] jget NEW_LINE]]
                ::error [jexception Exception [string cat [string cat "CategoryView found unknown object.\n" "Show Testing:"] $isImpl]]
            }
            set childCategoryNode [[::CategoryPropertiesView new $categoryPropertiesInterface] toXmlNode $document]
            $node appendChild $childCategoryNode
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.category.CategoryView} ::CategoryView {::DomNodeInterface}

namespace eval ::CategoryView {
}


