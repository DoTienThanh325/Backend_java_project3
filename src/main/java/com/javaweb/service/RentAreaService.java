package com.javaweb.service;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.dto.BuildingDTO;
import org.springframework.transaction.annotation.Transactional;


public interface RentAreaService {
    void addRentArea(BuildingDTO buildingDTO);
}
