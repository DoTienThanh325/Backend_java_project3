package com.javaweb.controller.admin;



import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingSearchBuilderConverter;
import com.javaweb.enums.BuildingType;
import com.javaweb.enums.DistrictCode;
import com.javaweb.enums.PageLimit;
import com.javaweb.model.dto.*;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingResponseDTO;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.service.BuildingService;
import com.javaweb.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.*;

@Controller(value="buildingControllerOfAdmin")
public class BuildingController {
    @Autowired
    private BuildingSearchBuilderConverter buildingSearchBuilderConverter;

    @Autowired
    private BuildingService buildingService;

    @Autowired
    private UserService userService;

    @RequestMapping(value = "/admin/building-list", method = RequestMethod.GET)
    public ModelAndView buildingList(@RequestParam Map<String, Object> params,
                                     @RequestParam(name = "typeCode", required = false) List<String> typeCode,
                                     @RequestParam(name = "page", defaultValue = "1") int page,
                                     @RequestParam(name = "limit", defaultValue = "2") int limit,
                                     HttpServletRequest request) {
        Pageable pageable = PageRequest.of(page - 1, limit);
        BuildingSearchBuilder buildingSearchBuilder = buildingSearchBuilderConverter.toBuildingSearchBuilder(params, typeCode);
        ModelAndView mav = new ModelAndView("admin/building/list");
        mav.addObject("listStaffs", userService.getStaffs());
        mav.addObject("listDistricts", DistrictCode.getDistrictMap());
        mav.addObject("listTypeCodes", BuildingType.getTypeCodeMap());

        mav.addObject("modelSearch", buildingSearchBuilder);
        Page<BuildingSearchResponse> buildingSearchResponseList = buildingService.findAll(buildingSearchBuilder, pageable);
        mav.addObject("buildingList", buildingSearchResponseList.getContent());
        mav.addObject("totalPages", buildingSearchResponseList.getTotalPages());
        mav.addObject("totalItems", buildingSearchResponseList.getTotalElements());
        mav.addObject("currentPage", page);
        mav.addObject("limit", limit);
        mav.addObject("pageLimits", PageLimit.getPageLimits());
        return mav;
    }



    @RequestMapping(value = "/admin/building-edit", method = RequestMethod.GET)
    public ModelAndView buildingEdit(@ModelAttribute("buildingEdit") BuildingDTO buildingDTO, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");
        mav.addObject("listDistricts", DistrictCode.getDistrictMap());
        mav.addObject("listTypeCodes", BuildingType.getTypeCodeMap());
        return mav;
    }

    @RequestMapping(value = "/admin/building-edit-{id}", method = RequestMethod.GET)
    public ModelAndView buildingEdit(@PathVariable("id") Long Id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("/admin/building/edit");
        BuildingDTO buildingDTO = buildingService.findById(Id);
        mav.addObject("buildingEdit", buildingDTO);
        mav.addObject("listDistricts", DistrictCode.getDistrictMap());
        mav.addObject("listTypeCodes", BuildingType.getTypeCodeMap());
        return mav;
    }
}
