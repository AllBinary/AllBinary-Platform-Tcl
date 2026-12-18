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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTagSupport}

if {[info object isa class ::BasketTag]} {
    oo::define ::BasketTag superclass ::CustomTagSupport
} else {
oo::class create ::BasketTag {
    superclass ::CustomTagSupport
}
}

oo::define ::BasketTag {
    method initDefaults_BasketTag {} {
        my variable logUtil command storeName propertiesHashMap
        set logUtil {}
        set command {}
        set storeName {}
        set propertiesHashMap {}
    }
    method initFields_BasketTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_BasketTag
        next
        my initFields_BasketTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method isBasketEmpty {} {
        try {
            set anyType [[::BasketHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "isBasketEmpty" {}]
            set emptyBoolean [$method invoke $anyType {}]
            return [junbox $emptyBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method addItemToBasket {} {
        try {
            set anyType [[::BasketRequestHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "addItemToBasket" {}]
            set emptyBoolean [$method invoke $anyType {}]
            return [junbox $emptyBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method removeItemFromBasket {} {
        try {
            set anyType [[::BasketRequestHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "removeItemFromBasket" {}]
            set emptyBoolean [$method invoke $anyType {}]
            return [junbox $emptyBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method adjustBasket {} {
        try {
            set anyType [[::BasketRequestHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "adjustBasket" {}]
            set emptyBoolean [$method invoke $anyType {}]
            return [junbox $emptyBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable command propertiesHashMap
        try {
            if {[expr {$command ne {}}]} {
                my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
                $propertiesHashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
                if {[expr {[jcompareto $command [::BasketData::staticGet_INSERT]] == 0}]} {
                    if {[expr {![my addItemToBasket]}]} {
                        [[my jget pageContext] getOut] println "Item is not currently being sold.<p/>"
                    }
                } elseif {[expr {[jcompareto $command [::BasketData::staticGet_DELETE]] == 0}]} {
                    my removeItemFromBasket
                } elseif {[expr {[jcompareto $command [::BasketData::staticGet_ADJUST]] == 0}]} {
                    my adjustBasket
                } elseif {[expr {[jcompareto $command [::BasketData::staticGet_ISEMPTY]] == 0}]} {
                    if {[my isBasketEmpty]} {
                        return [my jget EVAL_BODY_INCLUDE]
                    } else {
                        return [::CustomTagSupport::staticGet_SKIP_BODY]
                    }
                }
            }
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.BasketTag} ::BasketTag

namespace eval ::BasketTag {
}


