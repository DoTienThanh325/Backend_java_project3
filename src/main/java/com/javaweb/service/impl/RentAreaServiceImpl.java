package com.javaweb.service.impl;

import com.javaweb.converter.RentAreaEntityConverter;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RentAreaRepository;
import com.javaweb.service.RentAreaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class RentAreaServiceImpl implements RentAreaService {
    @Autowired
    private RentAreaRepository rentAreaRepository;

    @Autowired
    private RentAreaEntityConverter rentAreaEntityConverter;

    @Autowired
    private BuildingRepository buildingRepository;

    @Override
    public void addRentArea(BuildingDTO buildingDTO) {
        BuildingEntity buildingEntity = buildingRepository.findById(buildingDTO.getId()).get();
        rentAreaRepository.deleteByBuildingId(buildingDTO.getId());

        String rentArea = buildingDTO.getRentArea();
        String[] rentAreas = rentArea.split(",");
        for(String item: rentAreas) {
            String value = item.trim();
            RentAreaEntity rentAreaEntity = rentAreaEntityConverter.toRentAreaEntity(buildingEntity, Long.valueOf(value));
            rentAreaRepository.save(rentAreaEntity);
        }
    }
}
