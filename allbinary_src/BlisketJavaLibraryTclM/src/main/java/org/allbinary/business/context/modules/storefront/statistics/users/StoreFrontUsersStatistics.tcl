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

if {[info object isa class ::StoreFrontUsersStatistics]} {
    oo::define ::StoreFrontUsersStatistics superclass ::JObject
} else {
oo::class create ::StoreFrontUsersStatistics {
    superclass ::JObject
}
}

oo::define ::StoreFrontUsersStatistics {
    method initDefaults_StoreFrontUsersStatistics {} {
        my variable totalNumberOfUsers totalUsersByRoleHashMap
        set totalNumberOfUsers {}
        set totalUsersByRoleHashMap {}
    }
    method initFields_StoreFrontUsersStatistics {} {
        
        
        return
    }
    
    constructor {storeFrontInterface} {
        my initDefaults_StoreFrontUsersStatistics
        next
        my jset totalUsersByRoleHashMap [[::StdUtil::getInstance] createHashMap]
        set userEntityInterface [::UserEntityFactory::getInstance]
        set userVector [$userEntityInterface getCustomers]
        my jset totalNumberOfUsers [$userVector size]
        set size [$userVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set userInterface [$userVector get $index]
            set nextUserRole [$userInterface getRole]
            set currentNumberOfUsersForRole [my getNewTotal $nextUserRole]
            [my jget totalUsersByRoleHashMap] put $nextUserRole $currentNumberOfUsersForRole
        }
    }
    

    method getNewTotal {userRole} {
        set numberOfUsersForRoleLong [[my jget totalUsersByRoleHashMap] get $userRole]
        if {[expr {$numberOfUsersForRoleLong eq {}}]} {
            set numberOfUsersForRoleLong 0
        }
        return [jlong [expr {[junbox $numberOfUsersForRoleLong longValue] + 1}]]
    }
    

    method getNumberOfUsers {} {
        return [my jget totalNumberOfUsers]
    }
    

    method getNumberOfUsersByRole {role} {
        set totalForRole [[my jget totalUsersByRoleHashMap] get $role]
        return $totalForRole
    }
    

    method toHashMap {} {
        my variable totalUsersByRoleHashMap
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [[::StoreFrontUsersStatisticsData::getInstance] jget NUMBEROFUSERS] [jstr [my getNumberOfUsers]]
        set setOfUserRoles [$totalUsersByRoleHashMap keySet]
        set nextUserRole {}
        set userRoleArray [$setOfUserRoles toArray]
        set size [$userRoleArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextUserRole [$userRoleArray get $index]
            set totalForRole [$totalUsersByRoleHashMap get $nextUserRole]
            $hashMap put [jstr $nextUserRole] [jstr $totalForRole]
        }
        return $hashMap
    }
    

    method toVector {} {
        return {}
    }
    

    method getKey {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics} ::StoreFrontUsersStatistics {::StoreFrontUsersStatisticsInterface}

namespace eval ::StoreFrontUsersStatistics {
}


