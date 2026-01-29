package com.javaweb.repository.custom.impl;

import com.javaweb.entity.UserEntity;
import com.javaweb.entity.UserRoleEntity;
import com.javaweb.repository.custom.UserRepositoryCustom;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Repository
public class UserRepositoryImpl implements UserRepositoryCustom {

	@PersistenceContext
	private EntityManager entityManager;

	@Override
	public List<UserEntity> findByRole(String roleCode) {
		//JPQL
		String sql = "FROM UserEntity";
		Query query = entityManager.createNativeQuery(sql, UserEntity.class);
		return query.getResultList();
	}

	@Override
	public List<UserEntity> getAllUsers(Pageable pageable) {

		StringBuilder sql = new StringBuilder(buildQueryFilter())
				.append(" LIMIT ").append(pageable.getPageSize()).append("\n")
				.append(" OFFSET ").append(pageable.getOffset());
		System.out.println("Final query: " + sql.toString());

		Query query = entityManager.createNativeQuery(sql.toString(), UserEntity.class);
		return query.getResultList();
	}

	@Override
	public int countTotalItem() {
		String sql = buildQueryFilter();
		Query query = entityManager.createNativeQuery(sql.toString());
		return query.getResultList().size();
	}

	@Override
	public List<UserEntity> findByStatusAndRoles_Code(Integer status, String role) {
//		String sql = "SELECT distinct u.* FROM user u WHERE u.status = 1 ";
//		sql += " join user_role as ur on ur.user_id = u.id ";
//		sql += " join role as r on r.id = ur.role_id ";
//		sql += " where r.code = "
		String sql = buildQueryFilter();
		Query query = entityManager.createNativeQuery(sql, UserEntity.class);
		List<UserEntity> userEntityList = query.getResultList();
		List<UserEntity> userEntities = new ArrayList<>();
		for(UserEntity item: userEntityList) {
			boolean check = false;
			for(UserRoleEntity it: item.getUserRoleEntities()) {
				if(it.getRoleEntity().getCode().equals(role)) {
					check = true;
					break;
				}
			}
			if(check) {
				userEntities.add(item);
			}
		}
		return userEntities;
	}

	private String buildQueryFilter() {
		String sql = "SELECT u.* FROM user u WHERE u.status = 1 ";
		return sql;
	}
}
