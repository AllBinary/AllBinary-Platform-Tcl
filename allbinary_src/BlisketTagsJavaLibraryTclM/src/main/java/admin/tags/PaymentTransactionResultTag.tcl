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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::PaymentTransactionResultTag]} {
    oo::define ::PaymentTransactionResultTag superclass ::TableTag
} else {
oo::class create ::PaymentTransactionResultTag {
    superclass ::TableTag
}
}

oo::define ::PaymentTransactionResultTag {
    method initDefaults_PaymentTransactionResultTag {} {
    }
    method initFields_PaymentTransactionResultTag {} {
        return
    }
    
    constructor {} {
        next
        my setTagHelperFactory [::PaymentTransactionResultHelperFactory new]
        my setTagRequestHelperFactory [::PaymentTransactionResultHelperFactory new]
    }
}
jregisterclass {admin.tags.PaymentTransactionResultTag} ::PaymentTransactionResultTag

namespace eval ::PaymentTransactionResultTag {
}


