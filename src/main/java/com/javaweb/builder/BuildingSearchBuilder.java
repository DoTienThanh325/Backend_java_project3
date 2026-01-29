package com.javaweb.builder;

import lombok.Getter;
import lombok.Setter;

import java.util.*;

@Getter
@Setter
public class BuildingSearchBuilder {
    private Long id;
    private String name;
    private String street;
    private String ward;
    private String district; // Mã quận
    private Long numberOfBasement;
    private String direction;
    private String level;
    private Long floorArea;
    private Long rentPriceFrom;
    private Long rentPriceTo;
    private String managerName;
    private String managerPhoneNumber;
    private Long staffId;
    private Long areaFrom;
    private Long areaTo;
    private List<String> typeCode = new ArrayList<>();

    private BuildingSearchBuilder(builder builder) {
        this.name = builder.name;
        this.street = builder.street;
        this.ward = builder.ward;
        this.district = builder.district;
        this.numberOfBasement = builder.numberOfBasement;
        this.direction = builder.direction;
        this.level = builder.level;
        this.floorArea = builder.floorArea;
        this.rentPriceFrom = builder.rentPriceFrom;
        this.rentPriceTo = builder.rentPriceTo;
        this.managerName = builder.managerName;
        this.managerPhoneNumber = builder.managerPhoneNumber;
        this.typeCode = builder.typeCode;
        this.staffId = builder.staffId;
        this.areaFrom = builder.areaFrom;
        this.areaTo = builder.areaTo;
    }

    public static class builder {
        private Long id;
        private String name;
        private String street;
        private String ward;
        private String district; // Mã quận
        private Long numberOfBasement;
        private String direction;
        private String level;
        private Long floorArea;
        private Long rentPriceFrom;
        private Long rentPriceTo;
        private String managerName;
        private String managerPhoneNumber;
        private Long staffId;
        private Long areaFrom;
        private Long areaTo;
        private List<String> typeCode = new ArrayList<>();

        public builder setName(String name) {
            this.name = name;
            return this;
        }

        public builder setStreet(String street) {
            this.street = street;
            return this;
        }

        public builder setWard(String ward) {
            this.ward = ward;
            return this;
        }

        public builder setDistrictId(String district) {
            this.district = district;
            return this;
        }

        public builder setNumberOfBasement(Long numberOfBasement) {
            this.numberOfBasement = numberOfBasement;
            return this;
        }

        public builder setDirection(String direction) {
            this.direction = direction;
            return this;
        }

        public builder setLevel(String level) {
            this.level = level;
            return this;
        }

        public builder setFloorArea(Long floorArea) {
            this.floorArea = floorArea;
            return this;
        }

        public builder setRentPriceFrom(Long rentPriceFrom) {
            this.rentPriceFrom = rentPriceFrom;
            return this;
        }

        public builder setRentPriceTo(Long rentPriceTo) {
            this.rentPriceTo = rentPriceTo;
            return this;
        }

        public builder setManagerName(String managerName) {
            this.managerName = managerName;
            return this;
        }

        public builder setManagerPhoneNumber(String managerPhoneNumber) {
            this.managerPhoneNumber = managerPhoneNumber;
            return this;
        }

        public builder setTypeCode(List<String> typeCode) {
            this.typeCode = typeCode;
            return this;
        }

        public builder setStaffId(Long staffId) {
            this.staffId = staffId;
            return this;
        }

        public builder setAreaFrom(Long areaFrom) {
            this.areaFrom = areaFrom;
            return this;
        }

        public builder setAreaTo(Long areaTo) {
            this.areaTo = areaTo;
            return this;
        }

        public BuildingSearchBuilder build() {
            return new BuildingSearchBuilder(this);
        }
    }
}
