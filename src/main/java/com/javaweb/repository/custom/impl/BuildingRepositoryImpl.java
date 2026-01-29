package com.javaweb.repository.custom.impl;
import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import com.javaweb.utils.StringUtils;
import org.apache.commons.lang.math.NumberUtils;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.lang.reflect.Field;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {
    @PersistenceContext
    private EntityManager entityManager;

    public static void joinTable(BuildingSearchBuilder buildingSearchBuilder, StringBuilder sql) {
        Long staffId = buildingSearchBuilder.getStaffId();
        if (staffId != null) {
            sql.append(" join assignmentbuilding as asb on b.id = asb.buildingid ");
        }
//        List<String> typeCode = buildingSearchBuilder.getTypeCode();
//        if (typeCode != null && typeCode.size() != 0) {
//            sql.append(" join buildingrenttype as brt on b.id = brt.buildingid ");
//            sql.append(" join renttype as rt on rt.id = brt.renttypeid ");
//        }
        Long areaFrom = buildingSearchBuilder.getAreaFrom();
        Long areaTo = buildingSearchBuilder.getAreaTo();
        if (areaFrom != null || areaTo != null) {
            sql.append(" join rentarea as ra on ra.buildingid = b.id ");
        }
    }

    public static void queryNormal(BuildingSearchBuilder buildingSearchBuilder, StringBuilder where) {
        try {
            Field[] fields = buildingSearchBuilder.getClass().getDeclaredFields(); // Nên dùng .getClass()
            for (Field field : fields) {
                field.setAccessible(true);
                String key = field.getName();

                // Loại bỏ các trường đặc biệt
                if (!key.equals("staffId") && !key.equals("typeCode") &&
                        !key.startsWith("area") && !key.startsWith("rentPrice")) {

                    Object valueObj = field.get(buildingSearchBuilder); // Lấy object trước

                    if (valueObj != null) { // KIỂM TRA NULL TẠI ĐÂY
                        String value = valueObj.toString();
                        if (StringUtils.checkString(value)) {
                            if (NumberUtils.isNumber(value)) {
                                where.append(" and b." + key.toLowerCase() + " = " + value + " ");
                            } else {
                                where.append(" and b." + key.toLowerCase() + " like '%" + value + "%' ");
                            }
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void querySpecial(BuildingSearchBuilder buildingSearchBuilder, StringBuilder where) {
        Long staffId = buildingSearchBuilder.getStaffId();
        if (staffId != null) {
            where.append(" and asb.staffid = " + staffId + " ");
        }
        Long areaFrom = buildingSearchBuilder.getAreaFrom();
        Long areaTo = buildingSearchBuilder.getAreaTo();
        if (areaFrom != null || areaTo != null) {
            if (areaFrom != null) {
                where.append(" and ra.value >= " + areaFrom + " ");
            }
            if (areaTo != null) {
                where.append(" and ra.value <= " + areaTo + " ");
            }
        }

        Long rentPriceFrom = buildingSearchBuilder.getRentPriceFrom();
        Long rentPriceTo = buildingSearchBuilder.getRentPriceTo();
        if (rentPriceFrom != null || rentPriceTo != null) {
            if (rentPriceFrom != null) {
                where.append(" and b.rentprice >= " + rentPriceFrom + " ");
            }
            if (rentPriceTo != null) {
                where.append(" and b.rentprice <= " + rentPriceTo + " ");
            }
        }

        List<String> typeCode = buildingSearchBuilder.getTypeCode();
        if (typeCode != null && typeCode.size() != 0) {
            // for (int i = 0; i < typeCode.size(); i++) {
            // typeCode.set(i, "'" + typeCode.get(i) + "'");
            // }
            // where.append(" and rt.code in (" + String.join(",", typeCode) + ") ");
            where.append(" and ( ");
            for(int i=0;i< typeCode.size();i++) {
                if(i != typeCode.size() - 1) {
                    where.append(" b.type like '%" + typeCode.get(i) + "%' or ");
                }
                else {
                    where.append(" b.type like '%" + typeCode.get(i) + "%') ");
                }
            }
        }
    }


    @Override
    public Page<BuildingEntity> findAll(BuildingSearchBuilder buildingSearchBuilder, Pageable pageable) {
        StringBuilder sql = new StringBuilder("select distinct b.*  from building as b ");
        joinTable(buildingSearchBuilder, sql);
        StringBuilder where = new StringBuilder(" where 1 = 1 ");
        queryNormal(buildingSearchBuilder, where);
        querySpecial(buildingSearchBuilder, where);
//        where.append(" group by b.id ");
        sql.append(where);
        Query query = entityManager.createNativeQuery(sql.toString(), BuildingEntity.class);
        query.setFirstResult((int) pageable.getOffset());
        query.setMaxResults(pageable.getPageSize());
        List<BuildingEntity> buildingEntities = query.getResultList();
        Integer totalElements = buildingEntities.size();
        return new PageImpl<>(buildingEntities, pageable, totalElements);
    }
}
