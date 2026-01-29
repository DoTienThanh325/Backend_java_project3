<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="buildingListURL" value="/admin/building-list" />
<c:url var="buildingAPI" value="/api/building" />
<html>
<head>
    <title>Danh sách tòa nhà</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <script type="text/javascript">
                try { ace.settings.check('breadcrumbs', 'fixed') } catch (e) { }
            </script>

            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Home</a>
                </li>
                <li class="active">Dashboard</li>
            </ul><!-- /.breadcrumb -->
        </div>

        <div class="page-content">
            <div class="page-header">
                <h1>
                    Danh Sách Tòa Nhà
                    <small>
                        <i class="ace-icon fa fa-angle-double-right"></i>
                        overview &amp; stats
                    </small>
                </h1>
            </div><!-- /.page-header -->

            <div class="row">
                <div class="col-xs-12">
                    <div class="widget-box ui-sortable-handle">
                        <div class="widget-header">
                            <h5 class="widget-title">Tìm Kiếm</h5>

                            <div class="widget-toolbar">
                                <div class="widget-menu">
                                    <a href="#" data-action="settings" data-toggle="dropdown">
                                        <i class="ace-icon fa fa-bars"></i>
                                    </a>

                                    <ul
                                            class="dropdown-menu dropdown-menu-right dropdown-light-blue dropdown-caret dropdown-closer">
                                        <li>
                                            <a data-toggle="tab" href="#dropdown1">Option#1</a>
                                        </li>

                                        <li>
                                            <a data-toggle="tab" href="#dropdown2">Option#2</a>
                                        </li>
                                    </ul>
                                </div>

                                <a href="#" data-action="fullscreen" class="orange2">
                                    <i class="ace-icon fa fa-expand"></i>
                                </a>

                                <a href="#" data-action="reload">
                                    <i class="ace-icon fa fa-refresh"></i>
                                </a>

                                <a href="#" data-action="collapse">
                                    <i class="ace-icon fa fa-chevron-up"></i>
                                </a>

                                <a href="#" data-action="close">
                                    <i class="ace-icon fa fa-times"></i>
                                </a>
                            </div>
                        </div>

                        <!-- Tìm kiếm -->
                        <div class="widget-body">
                            <div class="widget-main">
                                <form:form id="listForm" action="${buildingListURL}" method="GET" modelAttribute="modelSearch">
                                    <input type="hidden" name="page" id="page" value="${currentPage}">
                                    <input type="hidden" name="limit" id="limit" value="10">
                                    <div class="row">
                                        <!-- Hàng 1 -->
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-bottom: 10px;">
                                                <div class="col-xs-6">
                                                    <label for="" class="name">Tên tòa nhà</label>
<%--                                                    <input type="text" class="form-control" name="name" value="${modelSearch.name}">--%>
                                                    <form:input path="name" class="form-control" />
                                                </div>
                                                <div class="col-xs-6">
                                                    <label for="" class="name">Diện tích sàn</label>
<%--                                                    <input type="number" class="form-control" name="floorArea" value="${modelSearch.floorArea}">--%>
                                                    <form:input path="floorArea" class="form-control" />
                                                </div>
                                            </div>
                                        </div>


                                        <!-- Hàng 2 -->
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-bottom: 10px;">
                                                <div class="col-xs-2">
                                                    <label for="" class="name">Quận hiện có</label>
<%--                                                    <select name="districtId" id="" class="form-control">--%>
<%--                                                        <option value="">--- Chọn Quận ---</option>--%>
<%--                                                        <option value="1">Quận 1</option>--%>
<%--                                                        <option value="2">Quận 2</option>--%>
<%--                                                        <option value="3">Quận 3</option>--%>
<%--                                                        <option value="4">Quận 4</option>--%>
<%--                                                    </select>--%>
                                                    <form:select class="form-control" path="district">
                                                        <form:option value="">--- Chọn quận ---</form:option>
                                                        <form:options items="${listDistricts}"/>
                                                    </form:select>
                                                </div>
                                                <div class="col-xs-5">
                                                    <label for="" class="name">Phường</label>
<%--                                                    <input type="text" class="form-control" name="ward" value="">--%>
                                                    <form:input path="ward" class="form-control" />
                                                </div>
                                                <div class="col-xs-5">
                                                    <label for="" class="name">Đường</label>
<%--                                                    <input type="text" class="form-control" name="street" value="">--%>
                                                    <form:input path="street" class="form-control" />
                                                </div>
                                            </div>
                                        </div>


                                        <!-- Hàng 3 -->
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-bottom: 10px;">
                                                <div class="col-xs-4">
                                                    <label for="" class="name">Số tầng hầm</label>
<%--                                                    <input type="number" class="form-control"--%>
<%--                                                           name="numberOfBasement" value="${modelSearch.numberOfBasement}">--%>
                                                    <form:input path="numberOfBasement" class="form-control" />
                                                </div>
                                                <div class="col-xs-4">
                                                    <label for="" class="name">Hướng</label>
<%--                                                    <input type="text" class="form-control" name="direction" value="">--%>
                                                    <form:input path="direction" class="form-control" />
                                                </div>
                                                <div class="col-xs-4">
                                                    <label for="" class="name">Hạng</label>
<%--                                                    <input type="text" class="form-control" name="level" value="">--%>
                                                    <form:input path="level" class="form-control" />
                                                </div>
                                            </div>
                                        </div>


                                        <!-- Hàng 4 -->
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-bottom: 10px;">
                                                <div class="col-xs-3">
                                                    <label for="" class="name">Diện tích từ</label>
<%--                                                    <input type="number" class="form-control" name="areaFrom" value="">--%>
                                                    <form:input path="areaFrom" class="form-control" />
                                                </div>
                                                <div class="col-xs-3">
                                                    <label for="" class="name">Diện tích đến</label>
<%--                                                    <input type="number" class="form-control" name="areaTo" value="">--%>
                                                    <form:input path="areaTo" class="form-control" />
                                                </div>
                                                <div class="col-xs-3">
                                                    <label for="" class="name">Giá thuê từ</label>
<%--                                                    <input type="number" class="form-control" name="rentPriceFrom" value="">--%>
                                                    <form:input path="rentPriceFrom" class="form-control" />
                                                </div>
                                                <div class="col-xs-3">
                                                    <label for="" class="name">Giá thuê đến</label>
<%--                                                    <input type="number" class="form-control" name="rentPriceTo" value="">--%>
                                                    <form:input path="rentPriceTo" class="form-control" />
                                                </div>
                                            </div>
                                        </div>


                                        <!-- Hàng 5 -->
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-bottom: 10px;">
                                                <div class="col-xs-4">
                                                    <label for="" class="name">Tên quản lý</label>
<%--                                                    <input type="text" class="form-control" name="managerName" value="">--%>
                                                    <form:input path="managerName" class="form-control" />
                                                </div>
                                                <div class="col-xs-4">
                                                    <label for="" class="name">Điện thoại quản lý</label>
<%--                                                    <input type="text" class="form-control"--%>
<%--                                                           name="managerPhone" value="">--%>
                                                    <form:input path="managerPhoneNumber" class="form-control" />
                                                </div>
                                                <div class="col-xs-2">
                                                    <label for="" class="name">Chọn nhân viên phụ trách</label>
<%--                                                    <select name="staffName" id="" class="form-control">--%>
<%--                                                        <option value="">--- Chọn Nhân Viên ---</option>--%>
<%--                                                        <option value="Anh_1">Anh 1</option>--%>
<%--                                                        <option value="Anh_2">Anh 2</option>--%>
<%--                                                        <option value="Anh_3">Anh 3</option>--%>
<%--                                                        <option value="Anh_4">Anh 4</option>--%>
<%--                                                    </select>--%>
                                                    <form:select class="form-control" path="staffId">
                                                        <form:option value="">--- Chọn Nhân Viên ---</form:option>
                                                        <form:options items="${listStaffs}" />
                                                    </form:select>
                                                </div>
                                            </div>
                                        </div>


                                        <!-- Hàng 6 -->
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-bottom: 10px;">
                                                <div class="col-xs-6 custom-checkbox-list"
                                                     style="display: flex; gap: 10px;">
                                                    <form:checkboxes path="typeCode" items="${listTypeCodes}"
                                                                     delimiter=" "/>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-6">
                                                    <button class="btn btn-danger" id="btnSearchBuilding">
                                                        <svg xmlns="http://www.w3.org/2000/svg" width="16"
                                                             height="16" fill="currentColor" class="bi bi-search"
                                                             viewBox="0 0 16 16">
                                                            <path
                                                                    d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001q.044.06.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1 1 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0" />
                                                        </svg>
                                                        Tìm kiếm
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </form:form>
                            </div>
                        </div>

                        <div class="pull-right">
                            <a href="/admin/building-edit">
                                <button class="btn btn-success" title="Thêm tòa nhà">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16"
                                         fill="currentColor" class="bi bi-building-add" viewBox="0 0 16 16">
                                        <path
                                                d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0" />
                                        <path
                                                d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z" />
                                        <path
                                                d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z" />
                                    </svg>
                                </button>
                            </a>

                            <button class="btn btn-danger" title="Xóa tòa nhà" id="btnDeleteBuilding">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16"
                                     fill="currentColor" class="bi bi-building-dash" viewBox="0 0 16 16">
                                    <path
                                            d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M11 12h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1" />
                                    <path
                                            d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z" />
                                    <path
                                            d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z" />
                                </svg>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-xs-12">
                    <h3 class="header smaller blue">Bảng Kết Quả Tìm Kiếm</h3>

                    <div class="clearfix">
                        <div class="pull-right tableTools-container">
                            <div class="btn-group btn-overlap">
                                <div class="ColVis btn-group" title="" data-original-title="Show/hide columns">
                                    <button
                                            class="ColVis_Button ColVis_MasterButton btn btn-white btn-info btn-bold"><span><i
                                            class="fa fa-search"></i></span></button>
                                </div><a class="DTTT_button btn btn-white btn-primary  btn-bold"
                                         id="ToolTables_dynamic-table_3" title="" tabindex="0"
                                         aria-controls="dynamic-table" data-original-title="Print view"><span><i
                                    class="fa fa-print bigger-110 grey"></i></span></a>
                            </div>
                        </div>
                    </div>
                    <div class="table-header">
                        Kết Quả Tìm Kiếm
                    </div>

                    <!-- div.table-responsive -->

                    <!-- div.dataTables_borderWrap -->
                    <div>
                        <div id="dynamic-table_wrapper" class="dataTables_wrapper form-inline no-footer">
                            <div class="row">
                                <div class="col-xs-6">
                                    <div class="dataTables_length" id="dynamic-table_length"><label>Hiển thị
                                        <select name="limitSelector" id="limitSelector" class="form-control input-sm">
                                            <c:forEach var="item" items="${pageLimits}">
                                                <option value="${item.key}" ${limit == item.key ? 'selected' : ''}>
                                                    ${item.value}
                                                </option>
                                            </c:forEach>
                                        </select> tòa nhà</label>
                                    </div>
                                </div>
                                <div class="col-xs-6">
                                    <div id="dynamic-table_filter" class="dataTables_filter">
                                        <label>Search:
                                            <input type="search" class="form-control input-sm"placeholder="" aria-controls="dynamic-table">
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <table id="tableList"
                                   class="table table-striped table-bordered table-hover dataTable no-footer DTTT_selectable"
                                   role="grid" aria-describedby="dynamic-table_info">
                                <thead>
                                <tr role="row">
                                    <th class="center sorting_disabled" rowspan="1" colspan="1"
                                        aria-label="">
                                        <label class="pos-rel">
                                            <input type="checkbox" class="ace" value="" id="checkAll">
                                            <span class="lbl"></span>
                                        </label>
                                    </th>
                                    <th class="sorting">Tên tòa nhà</th>
                                    <th class="sorting">Địa chỉ</th>
                                    <th class="sorting">Số tầng hầm</th>
                                    <th class="sorting">
                                        Tên quản lý
                                    </th>
                                    <th class="sorting">Số điện thoại</th>
                                    <th>DT sàn</th>
                                    <th>DT trống</th>
                                    <th>DT thuê</th>
                                    <th class="sorting">Phí môi giới</th>
                                    <th>Thao tác</th>
                                </tr>
                                </thead>

                                <tbody>
                                <c:forEach var="item" items="${buildingList}">
                                    <tr>
                                        <td class="center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace" name="checkList" value="${item.id}">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>

                                        <td>${item.name}</td>
                                        <td>${item.address}</td>
                                        <td>${item.numberOfBasement}</td>
                                        <td>${item.managerName}</td>

                                        <td>${item.managerPhone}</td>
                                        <td>${item.floorArea}</td>
                                        <td>${item.emptyArea}</td>
                                        <td>${item.rentArea}</td>
                                        <td>${item.brokerageFee}</td>

                                        <td>
                                            <div class="hidden-sm hidden-xs action-buttons">
                                                <button class="btn btn-xs btn-success" title="Giao tòa nhà"
                                                        onclick="assignmentBuilding(${item.id})">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="16"
                                                         height="16" fill="currentColor" class="bi bi-cloud-plus"
                                                         viewBox="0 0 16 16">
                                                        <path fill-rule="evenodd"
                                                              d="M8 5.5a.5.5 0 0 1 .5.5v1.5H10a.5.5 0 0 1 0 1H8.5V10a.5.5 0 0 1-1 0V8.5H6a.5.5 0 0 1 0-1h1.5V6a.5.5 0 0 1 .5-.5" />
                                                        <path
                                                                d="M4.406 3.342A5.53 5.53 0 0 1 8 2c2.69 0 4.923 2 5.166 4.579C14.758 6.804 16 8.137 16 9.773 16 11.569 14.502 13 12.687 13H3.781C1.708 13 0 11.366 0 9.318c0-1.763 1.266-3.223 2.942-3.593.143-.863.698-1.723 1.464-2.383m.653.757c-.757.653-1.153 1.44-1.153 2.056v.448l-.445.049C2.064 6.805 1 7.952 1 9.318 1 10.785 2.23 12 3.781 12h8.906C13.98 12 15 10.988 15 9.773c0-1.216-1.02-2.228-2.313-2.228h-.5v-.5C12.188 4.825 10.328 3 8 3a4.53 4.53 0 0 0-2.941 1.1z" />
                                                    </svg>
                                                </button>

                                                <a class="btn btn-xs btn-primary" href="/admin/building-edit-${item.id}" title="Sửa tòa nhà">
                                                    <i class="ace-icon fa fa-pencil bigger-130"></i>
                                                </a>

                                                <button class="btn btn-xs btn-danger" onclick="deleteBuilding(${item.id})" title="Xóa tòa nhà">
                                                    <i class="ace-icon fa fa-trash-o bigger-130"></i>
                                                </button>
                                            </div>

                                            <div class="hidden-md hidden-lg">
                                                <div class="inline pos-rel">
                                                    <button class="btn btn-minier btn-yellow dropdown-toggle"
                                                            data-toggle="dropdown" data-position="auto">
                                                        <i class="ace-icon fa fa-caret-down icon-only bigger-120"></i>
                                                    </button>

                                                    <ul class="dropdown-menu dropdown-only-icon dropdown-yellow dropdown-menu-right dropdown-caret dropdown-close">
                                                        <li>
                                                            <a href="#" class="tooltip-info" data-rel="tooltip"
                                                               title="" data-original-title="View">
                                                                <span class="blue">
                                                                    <i class="ace-icon fa fa-search-plus bigger-120"></i>
                                                                </span>
                                                            </a>
                                                        </li>

                                                        <li>
                                                            <a href="#" class="tooltip-success"
                                                               data-rel="tooltip" title=""
                                                               data-original-title="Edit">
                                                                <span class="green">
                                                                    <i class="ace-icon fa fa-pencil-square-o bigger-120"></i>
                                                                </span>
                                                            </a>
                                                        </li>

                                                        <li>
                                                            <a href="#" class="tooltip-error" data-rel="tooltip"
                                                               title="" data-original-title="Delete">
                                                                <span class="red">
                                                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                                </span>
                                                            </a>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>


                                </tbody>
                            </table>
                            <div class="row">
                                <div class="col-xs-6"></div>
                                <div class="col-xs-6">
                                    <div class="dataTables_paginate paging_simple_numbers"
                                         id="dynamic-table_paginate">
                                        <ul class="pagination">
                                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                                <a class="page-link" href="javascript:void(0)" onclick="linkPage(${currentPage - 1})">Previous</a>
                                            </li>

                                            <c:forEach begin="1" end="${totalPages}" var="i">
                                                <li class="page-item ${i == currentPage ? 'active' : ''}">
                                                    <a class="page-link" href="javascript:void(0)" onclick="linkPage(${i})">${i}</a>
                                                </li>
                                            </c:forEach>

                                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                                <a class="page-link" href="javascript:void(0)" onclick="linkPage(${currentPage + 1})">Next</a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div><!-- /.page-content -->
    </div>
</div><!-- /.main-content -->


<a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
    <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
</a>
<div class="modal fade" id="assignmentBuildingModal" role="dialog"
     style="font-family: 'Times New Roman', Times, serif;">
    <div class="modal-dialog">

        <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Danh sách nhân viên</h4>
            </div>
            <div class="modal-body">
                <table id="staffList" class="table table-striped table-bordered table-hover" role="grid"
                       aria-describedby="dynamic-table_info">
                    <thead>
                    <tr role="row">
                        <th>Chọn</th>
                        <th>Tên nhân viên</th>
                    </tr>
                    </thead>

                    <tbody>
<%--                    <tr>--%>
<%--                        <td class="center">--%>
<%--                            <input type="checkbox" name="ace" id="checkbox_1" value="1" checked>--%>
<%--                        </td>--%>
<%--                        <td>--%>
<%--                            <label for="checkbox_1">Nguyễn Văn A</label>--%>
<%--                        </td>--%>
<%--                    </tr>--%>
<%--                    <tr>--%>
<%--                        <td class="center">--%>
<%--                            <input type="checkbox" name="ace" id="checkbox_2" value="2">--%>
<%--                        </td>--%>
<%--                        <td>--%>
<%--                            <label for="checkbox_2">Đỗ Tiến Thành</label>--%>
<%--                        </td>--%>
<%--                    </tr>--%>
                    </tbody>
                </table>
                <input type="hidden" id="buildingId" name="Building" value="">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-success" id="btn_assignmentBuilding">Giao tòa
                    nhà</button>
                <button type="button" class="btn btn-default btn-danger" id="btn_cancelBuilding">Hủy</button>
            </div>
        </div>

    </div>
</div>

<script>
    // Hàm xử lý chuyển trang
    function linkPage(page) {
        // Trong hàm linkPage trước khi submit
        sessionStorage.setItem("scrollPosition", window.scrollY);
        $('#page').val(page); // Cập nhật số trang vào input ẩn
        $('#limit').val($('#limitSelector').val()); // Lấy limit từ dropdown
        $('#listForm').submit(); // Gửi toàn bộ dữ liệu search + page + limit về Controller
    }

    // Xử lý khi thay đổi số lượng bản ghi hiển thị (Limit)
    $('#limitSelector').change(function() {
        sessionStorage.setItem("scrollPosition", window.scrollY);
        $('#page').val(1); // Reset về trang 1 khi đổi limit
        $('#limit').val($(this).val());
        $('#listForm').submit();
    });

    // Sửa lại nút tìm kiếm để luôn reset về trang 1
    $('#btnSearchBuilding').click(function (e) {
        e.preventDefault();
        $('#page').val(1);
        $('#listForm').submit();
    });

    $(document).ready(function() {
        // Kiểm tra xem có vị trí cũ được lưu không
        let scrollPos = sessionStorage.getItem("scrollPosition");
        if (scrollPos) {
            window.scrollTo(0, parseInt(scrollPos));
            // Xóa sau khi đã dùng để tránh việc lần sau quay lại vẫn bị cuộn
            sessionStorage.removeItem("scrollPosition");
        }
    });

    // 1. Hàm mở modal và load nhân viên
    function assignmentBuilding(buildingId) {
        $('#assignmentBuildingModal').modal();
        loadStaff(buildingId);
        $('#buildingId').val(buildingId);

    }

    // 2. Hàm load danh sách nhân viên từ API
    function loadStaff(buildingId) {
        $.ajax({
            type: "GET",
            url: "${buildingAPI}/" + buildingId + '/staffs',
            // dataType: 'json',
            success: function (response) {
                var row = '';
                // Lưu ý: Kiểm tra xem API trả về response.data hay chỉ là response (mảng)
                $.each(response.data, function(index, item) {
                    row += '<tr>';
                    row += '<td class="center"><input type="checkbox" value="' + item.staffId + '" id="checkbox_' + item.staffId + '" ' + item.checked + '/></td>';
                    row += '<td class="text-center">' + item.fullName + '</td>';
                    row += '</tr>';
                });
                $('#staffList tbody').html(row);
            },
            error: function (response) {
                console.log("Error loading staff");
                alert("Không thể tải danh sách nhân viên!");
            }
        });
    }

    $('#btn_assignmentBuilding').click(function (e) {
        e.preventDefault();
        var data = {};
        data['buildingId'] = $('#buildingId').val();
        var staffs = $('#staffList').find('tbody input[type = checkbox]:checked').map(function () {
            return $(this).val();
        }).get();
        data['staffs'] = staffs;
        if(staffs != '') {
            assignBuilding(data);
        }
    })

    function assignBuilding(data) {
        $.ajax({
            type: "POST",
            url: "${buildingAPI}/" + 'assignment-building',
            data: JSON.stringify(data),
            contentType: "application/json",
            success: function (response) {
                alert("Giao thành công")
            },
            error: function (response) {
                alert("Giao toà nhà không thành công");
            }
        });
    }

    function deleteBuilding(id) {
        var buildingId = [id];
        deleteBuildings(buildingId);
    }

    $('#btnDeleteBuilding').click(function (e) {
        e.preventDefault();
        var buildingIds = $('#tableList').find('tbody input[type = checkbox]:checked').map(function () {
            return $(this).val();
        }).get();
        deleteBuildings(buildingIds);
    })

    function deleteBuildings(data) {
        $.ajax({
            type: "DELETE",
            url: "${buildingAPI}/" + data,
            data: JSON.stringify(data),
            contentType: "application/json",
            success: function (response) {
                sessionStorage.setItem("scrollPosition", window.scrollY);
                window.location.href = "<c:url value = '/admin/building-list?delete=success' />";
                console.log("Success");
            },
            error: function (response) {
                console.log("Error");
                console.log(response);
            }
        })
    }

    $(document).ready(function () {
        // 1. Xử lý khi click vào nút "Chọn tất cả"
        $('#checkAll').change(function () {
            // Lấy trạng thái (checked hay không) của checkbox #checkAll
            var isChecked = $(this).prop('checked');

            // Gán trạng thái đó cho tất cả các checkbox có name="checkList"
            $('input[name="checkList"]').prop('checked', isChecked);
        });

        // 2. (Tùy chọn) Tự động bỏ chọn "Chọn tất cả" nếu một checkbox con bị bỏ chọn
        $('input[name="checkList"]').change(function () {
            var totalCheckboxes = $('input[name="checkList"]').length;
            var checkedCheckboxes = $('input[name="checkList"]:checked').length;

            if (totalCheckboxes === checkedCheckboxes) {
                $('#checkAll').prop('checked', true);
            } else {
                $('#checkAll').prop('checked', false);
            }
        });
    });
</script>
</body>
</html>
