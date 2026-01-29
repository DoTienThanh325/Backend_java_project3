package com.javaweb.repository;

import com.javaweb.entity.*;
import com.javaweb.repository.custom.*;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface BuildingRepository extends JpaRepository<BuildingEntity, Long>, BuildingRepositoryCustom {
    void deleteByIdIn(List<Long> ids);
}
