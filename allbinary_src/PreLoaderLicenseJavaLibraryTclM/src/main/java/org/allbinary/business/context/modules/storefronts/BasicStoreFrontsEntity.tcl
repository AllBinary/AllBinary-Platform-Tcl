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
# package org.allbinary.business.context.modules.storefronts
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitSql}

if {[info object isa class ::BasicStoreFrontsEntity]} {
    oo::define ::BasicStoreFrontsEntity superclass ::InitSql
} else {
oo::class create ::BasicStoreFrontsEntity {
    superclass ::InitSql
}
}

oo::define ::BasicStoreFrontsEntity {
    method initDefaults_BasicStoreFrontsEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_BasicStoreFrontsEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "storefronts"
        return
    }
    
    constructor {} {
        my initDefaults_BasicStoreFrontsEntity
        next [::UserDbInitInfo new]
        my initFields_BasicStoreFrontsEntity
        my setTable [my jget tableName]
    }
    

    method getStoreFrontInterface {name} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $name
        set storeHashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {$storeHashMap eq {}}]} {
            ::error [jexception Exception [string cat "No Such Store: " $name]]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
            [my jget logUtil] putF [string cat "StoreFront: " [jstr $storeHashMap]] [self] "getStore()"
        }
        return [::BasicStoreFront new $storeHashMap]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefronts.BasicStoreFrontsEntity} ::BasicStoreFrontsEntity

namespace eval ::BasicStoreFrontsEntity {
}


