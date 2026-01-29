package com.javaweb.converter;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.utils.MapUtils;
import org.springframework.stereotype.Component;
import java.util.*;
@Component
public class BuildingSearchBuilderConverter {
    public BuildingSearchBuilder toBuildingSearchBuilder(Map<String, Object> params, List<String> typeCode) {
        BuildingSearchBuilder buildingSearchBuilder = new BuildingSearchBuilder.builder()
                .setName(MapUtils.getObject(params, "name", String.class))
                .setStreet(MapUtils.getObject(params, "street", String.class))
                .setWard(MapUtils.getObject(params, "ward", String.class))
                .setDistrictId(MapUtils.getObject(params, "district", String.class))
                .setNumberOfBasement(MapUtils.getObject(params, "numberOfBasements", Long.class))
                .setDirection(MapUtils.getObject(params, "direction", String.class))
                .setLevel(MapUtils.getObject(params, "level", String.class))
                .setFloorArea(MapUtils.getObject(params, "floorArea", Long.class))
                .setRentPriceFrom(MapUtils.getObject(params, "rentPriceFrom", Long.class))
                .setRentPriceTo(MapUtils.getObject(params, "rentPriceTo", Long.class))
                .setManagerName(MapUtils.getObject(params, "managerName", String.class))
                .setManagerPhoneNumber(MapUtils.getObject(params, "managerPhoneNumber", String.class))
                .setStaffId(MapUtils.getObject(params, "staffId", Long.class))
                .setAreaFrom(MapUtils.getObject(params, "areaFrom", Long.class))
                .setAreaTo(MapUtils.getObject(params, "areaTo", Long.class))
                .setTypeCode(typeCode)
                .build();
        return buildingSearchBuilder;
    }
}
