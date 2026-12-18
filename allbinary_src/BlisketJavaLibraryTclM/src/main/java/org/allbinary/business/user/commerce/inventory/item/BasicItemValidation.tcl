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
# package org.allbinary.business.user.commerce.inventory.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::BasicItemValidation]} {
    oo::define ::BasicItemValidation superclass ::Validation
} else {
oo::class create ::BasicItemValidation {
    superclass ::Validation
}
}

oo::define ::BasicItemValidation {
    method initDefaults_BasicItemValidation {} {
        my variable logUtil MAXWEIGHT MAXPRICE itemInterface
        set logUtil {}
        set MAXWEIGHT 0
        set MAXPRICE 0
        set itemInterface {}
    }
    method initFields_BasicItemValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset MAXWEIGHT 14
        my jset MAXPRICE 14
        
        return
    }
    
    constructor {itemInterface} {
        my initDefaults_BasicItemValidation
        next
        my initFields_BasicItemValidation
        my jset itemInterface $itemInterface
    }
    

    method isValid {} {
        my variable itemInterface
        try {
            if {[expr {[expr {[expr {[$itemInterface getId] eq {}}] || [expr {[[$itemInterface getId] length] < 1}]}] || [expr {[[$itemInterface getId] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {[expr {[$itemInterface getId] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getId]]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getNumber] eq {}}] || [expr {[[$itemInterface getNumber] length] < 1}]}] || [expr {[[$itemInterface getNumber] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[$itemInterface getNumber] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getNumber]]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getInBaskets] eq {}}] || [expr {[[$itemInterface getInBaskets] length] < 1}]}] || [expr {[[$itemInterface getInBaskets] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[$itemInterface getInBaskets] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getInBaskets]]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getWeight] eq {}}] || [expr {[[$itemInterface getWeight] length] < 1}]}] || [expr {[[$itemInterface getWeight] length] > [my jget MAXWEIGHT]}]}]} {
                return false
            }
            if {[expr {[expr {[$itemInterface getWeight] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getWeight]]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getEnabled] eq {}}] || [expr {[[$itemInterface getEnabled] length] < 1}]}] || [expr {[[$itemInterface getEnabled] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getNewOrUsed] eq {}}] || [expr {[[$itemInterface getNewOrUsed] length] < 1}]}] || [expr {[[$itemInterface getNewOrUsed] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getSummary] eq {}}] || [expr {[[$itemInterface getSummary] length] < 1}]}] || [expr {[[$itemInterface getSummary] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getDescription] eq {}}] || [expr {[[$itemInterface getDescription] length] < 1}]}] || [expr {[[$itemInterface getDescription] length] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getKeywords] eq {}}] || [expr {[[$itemInterface getKeywords] length] < 1}]}] || [expr {[[$itemInterface getKeywords] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getCategory] eq {}}] || [expr {[[$itemInterface getCategory] length] < 1}]}] || [expr {[[$itemInterface getCategory] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getType] eq {}}] || [expr {[[$itemInterface getType] length] < 1}]}] || [expr {[[$itemInterface getType] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[$itemInterface getPrice] eq {}}] || [expr {![[$itemInterface getPrice] isValid]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getCustoms] eq {}}] || [expr {[[$itemInterface getCustoms] length] < 1}]}] || [expr {[[$itemInterface getCustoms] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getDownloads] eq {}}] || [expr {[[$itemInterface getDownloads] length] < 1}]}] || [expr {[[$itemInterface getDownloads] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getGroups] eq {}}] || [expr {[[$itemInterface getGroups] length] < 1}]}] || [expr {[[$itemInterface getGroups] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getOptions] eq {}}] || [expr {[[$itemInterface getOptions] length] < 1}]}] || [expr {[[$itemInterface getOptions] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getPermissions] eq {}}] || [expr {[[$itemInterface getPermissions] length] < 1}]}] || [expr {[[$itemInterface getPermissions] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$itemInterface getSpecials] eq {}}] || [expr {[[$itemInterface getSpecials] length] < 1}]}] || [expr {[[$itemInterface getSpecials] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable MAXWEIGHT itemInterface
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[expr {[expr {[$itemInterface getId] eq {}}] || [expr {[[$itemInterface getId] length] < 1}]}] || [expr {[[$itemInterface getId] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Id is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {[expr {[$itemInterface getId] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getId]]}]}]} {
                $stringBuffer append "Id is invalid. Must be > 0.<br />"
            }
            if {[expr {[expr {[expr {[$itemInterface getNumber] eq {}}] || [expr {[[$itemInterface getNumber] length] < 1}]}] || [expr {[[$itemInterface getNumber] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Number of items is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[$itemInterface getNumber] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getNumber]]}]}]} {
                $stringBuffer append "Number of items value is not a valid number.<br />"
            }
            if {[expr {[expr {[expr {[$itemInterface getInBaskets] eq {}}] || [expr {[[$itemInterface getInBaskets] length] < 1}]}] || [expr {[[$itemInterface getInBaskets] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Number in baskets is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[$itemInterface getInBaskets] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getInBaskets]]}]}]} {
                $stringBuffer append "In Baskets value is not a valid number.<br />"
            }
            if {[expr {[expr {[expr {[$itemInterface getWeight] eq {}}] || [expr {[[$itemInterface getWeight] length] < 1}]}] || [expr {[[$itemInterface getWeight] length] > $MAXWEIGHT}]}]} {
                $stringBuffer append [string cat [string cat "Weight value is invalid. Must be < " [jstr $MAXWEIGHT]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[$itemInterface getWeight] ne {}}] && [expr {![$stringValidationUtil isNumber [$itemInterface getWeight]]}]}]} {
                $stringBuffer append "Weight value is not a valid number.<br />"
            }
            if {[expr {[expr {[expr {[$itemInterface getEnabled] eq {}}] || [expr {[[$itemInterface getEnabled] length] < 1}]}] || [expr {[[$itemInterface getEnabled] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append [string cat [string cat "For Sale value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXSTRING]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getNewOrUsed] eq {}}] || [expr {[[$itemInterface getNewOrUsed] length] < 1}]}] || [expr {[[$itemInterface getNewOrUsed] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append [string cat [string cat "New Or Used value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXSTRING]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getSummary] eq {}}] || [expr {[[$itemInterface getSummary] length] < 1}]}] || [expr {[[$itemInterface getSummary] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append [string cat [string cat "Summary value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXSTRING]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getDescription] eq {}}] || [expr {[[$itemInterface getDescription] length] < 1}]}] || [expr {[[$itemInterface getDescription] length] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append [string cat [string cat "Description value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXBLOB]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getKeywords] eq {}}] || [expr {[[$itemInterface getKeywords] length] < 1}]}] || [expr {[[$itemInterface getKeywords] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append [string cat [string cat "Keywords value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXSTRING]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getCategory] eq {}}] || [expr {[[$itemInterface getCategory] length] < 1}]}] || [expr {[[$itemInterface getCategory] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append [string cat [string cat "Category value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXSTRING]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getType] eq {}}] || [expr {[[$itemInterface getType] length] < 1}]}] || [expr {[[$itemInterface getType] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append [string cat [string cat "Type value is invalid. Must be < " [jstr [::AbSqlData::staticGet_MAXSTRING]]] " and > 0 characters long.<br />"]
            }
            if {[expr {[expr {[$itemInterface getPrice] eq {}}] || [expr {![[$itemInterface getPrice] isValid]}]}]} {
                $stringBuffer append [string cat [string cat "Price value is invalid. Must be < " [jstr [my jget MAXPRICE]]] " and > 0 in length.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getCustoms] eq {}}] || [expr {[[$itemInterface getCustoms] length] < 1}]}] || [expr {[[$itemInterface getCustoms] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Custom items value is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getDownloads] eq {}}] || [expr {[[$itemInterface getDownloads] length] < 1}]}] || [expr {[[$itemInterface getDownloads] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Downloadable item value is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getGroups] eq {}}] || [expr {[[$itemInterface getGroups] length] < 1}]}] || [expr {[[$itemInterface getGroups] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Group item value is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getOptions] eq {}}] || [expr {[[$itemInterface getOptions] length] < 1}]}] || [expr {[[$itemInterface getOptions] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Option item value is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getPermissions] eq {}}] || [expr {[[$itemInterface getPermissions] length] < 1}]}] || [expr {[[$itemInterface getPermissions] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Permission item value is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            if {[expr {[expr {[expr {[$itemInterface getSpecials] eq {}}] || [expr {[[$itemInterface getSpecials] length] < 1}]}] || [expr {[[$itemInterface getSpecials] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append [string cat [string cat "Special item value is invalid. Must be number < " [jstr [::AbSqlData::staticGet_MAXNUM]]] " and > 0 digits.<br />"]
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.BasicItemValidation} ::BasicItemValidation

namespace eval ::BasicItemValidation {
}


