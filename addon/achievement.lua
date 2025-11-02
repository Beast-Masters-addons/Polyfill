function GetAchievementCriteriaInfoByID(achievementID, criteriaID)
    local numCriteria = GetAchievementNumCriteria(achievementID)
    --print(('Achievement has %d criterias'):format(numCriteria))
    for criteriaIndex = 1, numCriteria do
        local _, _, _, _, _, _, _, _, _, criteriaID_iter = GetAchievementCriteriaInfo(achievementID, criteriaIndex)
        if criteriaID_iter == criteriaID then
            return GetAchievementCriteriaInfo(achievementID, criteriaIndex)
        end
    end
    error('Unable to find criteria')
    --print('GetAchievementCriteriaInfoByID', achievementID, criteriaID)
    --return GetAchievementCriteriaInfo(achievementID, criteriaID)
end
