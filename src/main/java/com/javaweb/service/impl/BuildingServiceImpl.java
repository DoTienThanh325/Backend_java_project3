package com.javaweb.service.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingDTOConverter;
import com.javaweb.converter.BuildingSearchResponseConverter;
import com.javaweb.entity.AssignmentBuildingEntity;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.AssignmentBuildingRepository;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RentAreaRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import com.javaweb.service.RentAreaService;
import com.javaweb.utils.StringUtils;
import com.javaweb.utils.UploadFileUtils;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.acls.model.NotFoundException;
import org.springframework.stereotype.Service;

import java.io.File;
import java.util.*;
import java.util.Base64;

@Service
public class BuildingServiceImpl implements BuildingService {
    @Autowired
    private BuildingSearchResponseConverter buildingSearchResponseConverter;

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private BuildingDTOConverter buildingDTOConverter;

    @Autowired
    private RentAreaService rentAreaService;

    @Autowired
    private RentAreaRepository rentAreaRepository;

    @Autowired
    private AssignmentBuildingRepository assignmentBuildingRepository;

    @Autowired
    private ModelMapper modelMapper;
    @Autowired
    private UploadFileUtils uploadFileUtils;

    @Override
    public Page<BuildingSearchResponse> findAll(BuildingSearchBuilder buildingSearchBuilder, Pageable pageable) {
        Page<BuildingEntity> buildingEntities = buildingRepository.findAll(buildingSearchBuilder, pageable);

        Page<BuildingSearchResponse> buildingSearchResponseList = buildingEntities.map(item -> buildingSearchResponseConverter.toBuildingSearchResponse(item));
        return buildingSearchResponseList;
    }

    @Override
    public ResponseDTO listStaffs(Long buildingId) {
        BuildingEntity building = buildingRepository.findById(buildingId).get();
        List<UserEntity>  staffs = userRepository.findByStatusAndRoles_Code(1, "STAFF");
        List<UserEntity> staffAssignment = new ArrayList<>();
        for(AssignmentBuildingEntity item: building.getAssignmentBuildingEntities()) {
            staffAssignment.add(item.getUserEntity());
        }
        List<StaffResponseDTO> staffResponseDTOS = new ArrayList<>();
        ResponseDTO responseDTO = new ResponseDTO();
        for(UserEntity item: staffs) {
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();
            staffResponseDTO.setFullName(item.getFullName());
            staffResponseDTO.setStaffId(item.getId());
            if(staffAssignment.contains(item)) {
                staffResponseDTO.setChecked("checked");
            }
            else {
                staffResponseDTO.setChecked("");
            }
            staffResponseDTOS.add(staffResponseDTO);
        }
        responseDTO.setData(staffResponseDTOS);
        responseDTO.setMessage("Success");
        return responseDTO;
    }

    @Override
    public BuildingDTO findById(Long Id) {
        BuildingEntity buildingEntity = buildingRepository.findById(Id).get();
        BuildingDTO buildingDTO = buildingDTOConverter.toBuildingDTO(buildingEntity);
        return buildingDTO;
    }

    @Override
    public BuildingDTO addOrUpdateBuilding(BuildingDTO buildingDTO) {
        Long buildingId = buildingDTO.getId();
        BuildingEntity buildingEntity = modelMapper.map(buildingDTO, BuildingEntity.class);
        List<String> typeCode = buildingDTO.getTypeCode();
        String type = String.join(",", typeCode);
        buildingEntity.setType(type);
        if(buildingId != null) {
            BuildingEntity foundBuilding = buildingRepository.findById(buildingId)
                    .orElseThrow(() -> new NotFoundException("Building not found"));
            buildingEntity.setImage(foundBuilding.getImage());
        }
        saveThumbnail(buildingDTO, buildingEntity);
        buildingRepository.save(buildingEntity);
        buildingDTO.setId(buildingEntity.getId());
        if(StringUtils.checkString(buildingDTO.getRentArea())) {
            rentAreaService.addRentArea(buildingDTO);
        }
        return buildingDTO;
    }

    private void saveThumbnail(BuildingDTO buildingDTO, BuildingEntity buildingEntity) {
        // 1. Kiểm tra xem người dùng có gửi ảnh mới lên không
        if (buildingDTO.getImageBase64() != null) {
            String path = "/building/" + buildingDTO.getImageName();

            // 2. Nếu đã có ảnh cũ và ảnh mới khác tên ảnh cũ thì xóa ảnh cũ đi
            if (buildingEntity.getImage() != null && !path.equals(buildingEntity.getImage())) {
                File file = new File("C://home/office" + buildingEntity.getImage());
                if (file.exists()) {
                    file.delete();
                }
            }

            try {
                // 2. Tách bỏ prefix "data:image/...;base64," nếu có
                String base64Content = buildingDTO.getImageBase64();
                if (base64Content.contains(",")) {
                    base64Content = base64Content.split(",")[1];
                }

                // 3. Giải mã bằng thư viện chuẩn java.util.Base64
                byte[] bytes = Base64.getDecoder().decode(base64Content);

                // 4. Ghi file
                uploadFileUtils.writeOrUpdate(path, bytes);
                buildingEntity.setImage(path);

            } catch (Exception e) {
                e.printStackTrace(); // Log lỗi nếu giải mã thất bại
            }
        }
    }

    @Override
    public void deleteBuildingByIds(List<Long> ids) {
        for(Long id: ids) {
            rentAreaRepository.deleteByBuildingId(id);
            assignmentBuildingRepository.deleteByBuildingEntityId(id);
            buildingRepository.deleteById(id);
        }
    }

    @Override
    public void updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO) {
        assignmentBuildingRepository.deleteByBuildingEntityId(assignmentBuildingDTO.getBuildingId());
        BuildingEntity buildingEntity = buildingRepository.findById(assignmentBuildingDTO.getBuildingId()).get();
        for(Long staffId: assignmentBuildingDTO.getStaffs()) {
            UserEntity userEntity = userRepository.findById(staffId).get();
            AssignmentBuildingEntity assignmentBuildingEntity = new AssignmentBuildingEntity();
            assignmentBuildingEntity.setUserEntity(userEntity);
            assignmentBuildingEntity.setBuildingEntity(buildingEntity);
            assignmentBuildingRepository.save(assignmentBuildingEntity);
        }
    }
}
