package com.javaweb.repository;

import com.javaweb.entity.*;
import com.javaweb.repository.custom.*;
import org.springframework.data.jpa.repository.JpaRepository;

public interface BuildingRepository extends JpaRepository<BuildingEntity, Long>, BuildingRepositoryCustom {

}
