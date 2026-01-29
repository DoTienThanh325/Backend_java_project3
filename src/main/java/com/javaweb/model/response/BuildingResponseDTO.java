package com.javaweb.model.response;

import com.javaweb.model.dto.BuildingDTO;
import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
public class BuildingResponseDTO {
    private List<?> listResult;
    private int totalPages;
    private long totalItems;
}
