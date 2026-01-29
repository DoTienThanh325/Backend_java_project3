package com.javaweb.converter;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.response.BuildingSearchResponse;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.*;

@Component
public class BuildingDTOConverter {
    @Autowired
    private ModelMapper modelMapper;

    public BuildingDTO toBuildingDTO(BuildingEntity buildingEntity) {
        BuildingDTO buildingDTO = modelMapper.map(buildingEntity, BuildingDTO.class);
        List<RentAreaEntity> rentAreaEntities = buildingEntity.getRentAreaEntities();
        String rentArea = "";
        for(int i=0;i<rentAreaEntities.size();i++) {
            if(i != rentAreaEntities.size() - 1) {
                rentArea += rentAreaEntities.get(i).getValue() + ", ";
            }
            else {
                rentArea += rentAreaEntities.get(i).getValue();
            }
        }
        buildingDTO.setRentArea(rentArea);

        String[] typeCode = buildingEntity.getType().split(",");
        buildingDTO.setTypeCode(Arrays.asList(typeCode));
        return buildingDTO;
    }
}
