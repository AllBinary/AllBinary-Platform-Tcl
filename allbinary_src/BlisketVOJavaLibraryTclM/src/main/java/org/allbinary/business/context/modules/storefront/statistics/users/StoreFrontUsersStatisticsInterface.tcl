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
# package org.allbinary.business.context.modules.storefront.statistics.users

#import org.allbinary.business.user.commerce.money.Money;
if {[info object isa class ::StoreFrontUsersStatisticsInterface]} {
    oo::define ::StoreFrontUsersStatisticsInterface superclass ::JObject
} else {
oo::class create ::StoreFrontUsersStatisticsInterface {
    superclass ::JObject
}
}

oo::define ::StoreFrontUsersStatisticsInterface {
    method initDefaults_StoreFrontUsersStatisticsInterface {} {
    }
    method initFields_StoreFrontUsersStatisticsInterface {} {
        return
    }
    

    method getNumberOfUsers {} {
        ::error [jexception AbstractMethodError getNumberOfUsers]
    }
    

    method getNumberOfUsersByRole {role} {
        ::error [jexception AbstractMethodError getNumberOfUsersByRole]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface} ::StoreFrontUsersStatisticsInterface {::TableMappingInterface}

namespace eval ::StoreFrontUsersStatisticsInterface {
}


