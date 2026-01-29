package com.javaweb.converter;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.enums.DistrictCode;
import com.javaweb.model.response.*;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.*;

@Component
public class BuildingSearchResponseConverter {

    @Autowired
    private ModelMapper modelMapper;

    public BuildingSearchResponse toBuildingSearchResponse(BuildingEntity buildingEntity) {
        BuildingSearchResponse buildingSearchResponse = modelMapper.map(buildingEntity, BuildingSearchResponse.class);
        String districtName = "";
        if(buildingEntity.getDistrict() != null) {
            DistrictCode districtCode = DistrictCode.valueOf(buildingEntity.getDistrict());
            districtName = districtCode.getDistrictName();
        }

//        buildingSearchResponse.setAddress(buildingEntity.getStreet() + " " + buildingEntity.getWard());
        buildingSearchResponse.setAddress(buildingEntity.getStreet() + " " + buildingEntity.getWard() + " " + districtName);

        List<String> rentAreaList = new ArrayList<>();
        for(RentAreaEntity item: buildingEntity.getRentAreaEntities()) {
            rentAreaList.add(item.getValue().toString());
        }
        String rentAreas = String.join(", ", rentAreaList);
        buildingSearchResponse.setRentArea(rentAreas);

        return buildingSearchResponse;
    }
}
