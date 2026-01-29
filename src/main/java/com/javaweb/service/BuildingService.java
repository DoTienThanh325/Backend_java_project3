package com.javaweb.service;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.*;

public interface BuildingService {
    Page<BuildingSearchResponse> findAll(BuildingSearchBuilder buildingSearchBuilder, Pageable pageable);
    ResponseDTO listStaffs(Long buildingId);
    BuildingDTO findById(Long Id);
    BuildingDTO addOrUpdateBuilding(BuildingDTO buildingDTO);
    void deleteBuildingByIds(List<Long> ids);
    void updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO);
}
