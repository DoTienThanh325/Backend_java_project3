<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="buildingAPI" value="/api/building" />
<c:url var="buildingListUrl" value="/admin/building-list" />
<c:url var="buildingEditUrl" value="/admin/building-edit" />
<html>
<head>
    <title>Thêm tòa nhà</title>
</head>
<body>
<div class="main-content" id="main-container">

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
                        Dashboard
                        <small>
                            <i class="ace-icon fa fa-angle-double-right"></i>
                            overview &amp; stats
                        </small>
                    </h1>
                </div><!-- /.page-header -->

                <div class="row" style="font-family: 'Times New Roman', Times, serif;">
                    <form:form modelAttribute="buildingEdit" id="listForm" method="get">
                        <div class="col-xs-12">
                            <form action="" class="form-horizontal" role="form" style="padding: 0 20px;">
                                <!-- Tên -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-name" style="font-size: 16px;"> Tên tòa nhà
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-name" placeholder="--- Nhập tên tòa nhà ---"--%>
<%--                                               class="form-control" name="name">--%>
                                        <form:input path="name" class="form-control" placeholder="--- Nhập tên tòa nhà ---" />
                                    </div>
                                </div>

                                <!-- Đường -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-street" style="font-size: 16px;"> Đường </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-street" placeholder="--- Nhập tên đường ---"--%>
<%--                                               class="form-control" name="street">--%>
                                        <form:input path="street" class="form-control" placeholder="--- Nhập tên đường ---"/>
                                    </div>
                                </div>

                                <!-- Phường -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-ward" style="font-size: 16px;"> Phường </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-ward" placeholder="--- Nhập tên phường ---"--%>
<%--                                               class="form-control" name="ward">--%>
                                        <form:input path="ward" class="form-control" placeholder="--- Nhập tên phường ---"/>
                                    </div>
                                </div>

                                <!-- Quận -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-district" style="font-size: 16px;"> Quận </label>

                                    <div class="col-xs-9">
<%--                                        <select name="district" id="form-district" class="form-control">--%>
<%--                                            <option value="">--- Chọn Quận ---</option>--%>
<%--                                            <option value="1">Quận 1</option>--%>
<%--                                            <option value="2">Quận 2</option>--%>
<%--                                            <option value="3">Quận 3</option>--%>
<%--                                            <option value="4">Quận 4</option>--%>
<%--                                        </select>--%>
                                        <form:select class="form-control" path="district">
                                            <form:option value="">--- Chọn quận ---</form:option>
                                            <form:options items="${listDistricts}"/>
                                        </form:select>
                                    </div>
                                </div>

                                <!-- Cấu trúc -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-structure" style="font-size: 16px;"> Cấu trúc
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-structure" placeholder="--- Nhập cấu trúc ---"--%>
<%--                                               class="form-control" name="structure">--%>
                                        <form:input path="structure" class="form-control" placeholder="--- Nhập cấu trúc ---"/>
                                    </div>
                                </div>

                                <!-- Số tầng hầm -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-numberofbasements" style="font-size: 16px;"> Số
                                        tầng hầm </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-numberofbasements"--%>
<%--                                               placeholder="--- Nhập số tầng hầm ---" class="form-control"--%>
<%--                                               name="numberOfBasements">--%>
                                        <form:input type="number" path="numberOfBasement" class="form-control" placeholder="--- Nhập số tầng hầm ---"/>
                                    </div>
                                </div>

                                <!-- Diện tích sàn -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-floorarea" style="font-size: 16px;"> Diện tích sàn
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-floorarea"--%>
<%--                                               placeholder="--- Nhập diện tích sàn ---" class="form-control"--%>
<%--                                               name="floorArea">--%>
                                        <form:input path="floorArea" class="form-control" type="number" placeholder="--- Nhập diện tích sàn ---"/>
                                    </div>
                                </div>

                                <!-- Hướng -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-direction" style="font-size: 16px;"> Hướng
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-direction" placeholder="--- Nhập hướng ---"--%>
<%--                                               class="form-control" name="direction">--%>
                                        <form:input path="direction" class="form-control" placeholder="--- Nhập hướng ---" />
                                    </div>

                                </div>

                                <!-- Hạng -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-level" style="font-size: 16px;"> Hạng </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-level" placeholder="--- Nhập hạng ---"--%>
<%--                                               class="form-control" name="level">--%>
                                        <form:input path="level" class="form-control" placeholder="--- Nhập hạng ---" />
                                    </div>
                                </div>

                                <!-- giá thuê -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-rentprice" style="font-size: 16px;"> Giá thuê
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-rentprice" placeholder="--- Nhập giá thuê ---"--%>
<%--                                               class="form-control" name="rentPrice">--%>
                                        <form:input path="rentPrice" class="form-control" placeholder="--- Nhập giá thuê ---" type="number"/>
                                    </div>
                                </div>

                                <!-- giá thuê trung bình -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-rentpricedescription" style="font-size: 16px;">
                                        Giá thuê trung bình </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-rentpricedescription"--%>
<%--                                               placeholder="--- Nhập giá thuê trung bình ---" class="form-control"--%>
<%--                                               name="rentPriceDescription">--%>
                                        <form:input path="rentPriceDescription" class="form-control"  placeholder="--- Nhập giá thuê trung bình ---"/>
                                    </div>
                                </div>

                                <!-- Phí dịch vụ -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-servicefee" style="font-size: 16px;"> Phí dịch vụ
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-servicefee" placeholder="--- Nhập phí dịch vụ ---"--%>
<%--                                               class="form-control" name="serviceFee">--%>
                                        <form:input path="serviceFee" class="form-control" placeholder="--- Nhập phí dịch vụ ---" />
                                    </div>
                                </div>

                                <!-- Phí gửi xe ô tô -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-carfee" style="font-size: 16px;"> Phí gửi xe ô tô
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-carfee" placeholder="--- Nhập phí gửi xe ô tô ---"--%>
<%--                                               class="form-control" name="carFee">--%>
                                        <form:input path="carFee" class="form-control" placeholder="--- Nhập phí gửi xe ô tô ---" />
                                    </div>
                                </div>

                                <!-- Phí gửi xe gắn máy -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-motorbikefee" style="font-size: 16px;"> Phí gửi xe
                                        gắn máy </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-motorbikefee"--%>
<%--                                               placeholder="--- Nhập phí gửi xe gắn máy ---" class="form-control"--%>
<%--                                               name="motorbikeFee">--%>
                                        <form:input path="motoFee" class="form-control" placeholder="--- Nhập phí gửi xe ô tô ---" />
                                    </div>
                                </div>

                                <!-- Phí OT -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-overtimefee" style="font-size: 16px;"> Phí làm
                                        việc ngoài giờ </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-overtimefee"--%>
<%--                                               placeholder="--- Nhập phí làm việc ngoài giờ ---" class="form-control"--%>
<%--                                               name="overtimeFee">--%>
                                        <form:input path="overtimeFee" class="form-control" placeholder="--- Nhập phí làm việc ngoài giờ ---" />
                                    </div>
                                </div>

                                <!-- Tiền nước -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-waterfee" style="font-size: 16px;"> Tiền nước
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-waterfee" placeholder="--- Nhập số tiền nước ---"--%>
<%--                                               class="form-control" name="waterFee">--%>
                                        <form:input path="waterFee" class="form-control" placeholder="--- Nhập số tiền nước ---" />
                                    </div>
                                </div>

                                <!-- Tiền điện -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-electricityfee" style="font-size: 16px;"> Tiền
                                        điện </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-electricityfee"--%>
<%--                                               placeholder="--- Nhập số tiền điện ---" class="form-control"--%>
<%--                                               name="electricityFee">--%>
                                        <form:input path="electricityFee" class="form-control" placeholder="--- Nhập số tiền điện ---" />
                                    </div>
                                </div>

                                <!-- Tiền đặt cọc -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-deposit" style="font-size: 16px;"> Tiền đặt cọc
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-deposit"--%>
<%--                                               placeholder="--- Nhập số tiền đặt cọc ---" class="form-control"--%>
<%--                                               name="deposit">--%>
                                        <form:input path="deposit" class="form-control" placeholder="--- Nhập số tiền đặt cọc ---" />
                                    </div>
                                </div>

                                <!-- Tiền thanh toán -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-payment" style="font-size: 16px;"> Tiền thanh toán
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-payment"--%>
<%--                                               placeholder="--- Nhập số tiền thanh toán ---" class="form-control"--%>
<%--                                               name="payment">--%>
                                        <form:input path="payment" class="form-control" type="number" placeholder="--- Nhập số tiền thanh toán ---"/>
                                    </div>
                                </div>

                                <!-- Thời gian trang trí -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-decorationtime" style="font-size: 16px;"> Thời
                                        gian trang trí </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-decorationtime"--%>
<%--                                               placeholder="--- Nhập thời gian trang trí ---" class="form-control"--%>
<%--                                               name="decorationTime">--%>
                                        <form:input path="decorationTime" class="form-control" type="text" placeholder="--- Nhập thời gian trang trí ---"/>
                                    </div>
                                </div>

                                <!-- Phí môi giới -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-brokeragefee" style="font-size: 16px;"> Phí môi
                                        giới </label>

                                    <div class="col-xs-9">
<%--                                        <input type="number" id="form-brokeragefee"--%>
<%--                                               placeholder="--- Nhập phí môi giới ---" class="form-control"--%>
<%--                                               name="brokerageFee">--%>
                                        <form:input path="brokerageFee" class="form-control" type="text" placeholder="--- Nhập phí môi giới ---"/>
                                    </div>
                                </div>

                                <!-- Ghi chú -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-note" style="font-size: 16px;"> Ghi chú </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-note" placeholder="--- Nhập ghi chú ---"--%>
<%--                                               class="form-control" name="note">--%>
                                        <form:input path="note" class="form-control" type="text" placeholder="--- Nhập ghi chú ---"/>
                                    </div>
                                </div>

                                <!-- Đường dẫn tòa nhà -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-linkofbuilding" style="font-size: 16px;"> Đường
                                        dẫn tòa nhà </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-linkofbuilding"--%>
<%--                                               placeholder="--- Nhập đường dẫn tòa nhà ---" class="form-control"--%>
<%--                                               name="linkOfBuilding">--%>
                                        <form:input path="linkOfBuilding" class="form-control" type="text" placeholder="--- Nhập đường dẫn tòa nhà ---"/>
                                    </div>
                                </div>

                                <!-- Tên người quản lý -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-managername" style="font-size: 16px;"> Tên người
                                        quản lý </label>

                                    <div class="col-xs-9">
<%--                                        <select name="managerName" id="" class="form-managername form-control">--%>
<%--                                            <option value="">--- Chọn Nhân Viên ---</option>--%>
<%--                                            <option value="Anh A">Anh 1</option>--%>
<%--                                            <option value="Anh B">Anh 2</option>--%>
<%--                                            <option value="Anh C">Anh 3</option>--%>
<%--                                            <option value="Anh D">Anh 4</option>--%>
<%--                                        </select>--%>
                                        <form:input path="managerName" class="form-control" type="text" placeholder="--- Nhập tên người quản lý ---" />
                                    </div>
                                </div>

                                <!-- Số điện thoại người quản lý -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-managerphonenumber" style="font-size: 16px;"> Số
                                        điện thoại người quản lý </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-managerphonenumber"--%>
<%--                                               placeholder="--- Nhập số điện thoại người quản lý ---" class="form-control"--%>
<%--                                               name="managerPhoneNumber">--%>
                                        <form:input path="managerPhone" class="form-control" type="text" placeholder="--- Nhập số điện thoại người quản lý ---"/>
                                    </div>
                                </div>

                                <!-- Diện tích thuê -->
                                <div class="form-group">
                                    <label class="col-xs-3" for="form-rentarea" style="font-size: 16px;"> Diện tích thuê
                                    </label>

                                    <div class="col-xs-9">
<%--                                        <input type="text" id="form-rentarea" placeholder="--- Nhập Diện tích thuê ---"--%>
<%--                                               class="form-control" name="rentArea">--%>
                                        <form:input path="rentArea" class="form-control" type="text" placeholder="--- Nhập Diện tích thuê ---"/>
                                    </div>
                                </div>

                                <!-- Loại tòa nhà -->
                                <div class="form-group">
                                    <label class="col-xs-3">Loại tòa nhà</label>
                                    <div class="col-xs-9"
                                         style="display: flex; gap: 10px;">
                                        <form:checkboxes path="typeCode" items="${listTypeCodes}" delimiter=" "/>
                                    </div>
                                </div>

                                <!-- Hình ảnh tòa nhà -->
                                <div class="form-group">
                                    <label class="col-xs-3" style="font-size: 16px;"> Hình ảnh tòa nhà </label>
                                    <div class="col-xs-9">
                                        <form:input path="image" type="file" id="uploadImage" accept="image/*"/>
                                        <div id="imagePreview" style="margin-top: 10px;">
                                            <img id="viewImage" src="" style="width: 200px; height: auto; display: none; border: 1px solid #ddd; padding: 5px;">
                                        </div>
                                    </div>
                                </div>
                                <form:hidden path="id" id="buildingId"/>
                            </form>
                        </div>
                    </form:form>

                </div>

                <div class="row" style="font-family: 'Times New Roman', Times, serif;">
                    <div class="col-xs-12">
                        <div class="col-xs-3"></div>
                        <div class="col-xs-9" style="display: flex; gap: 20px">
                            <c:if test="${not empty buildingEdit.id}">
                                <button type="button" class="btn btn-success" id="btnAddBuilding">
                                    Sửa tòa nhà
                                </button>

                                <button type="button" class="btn btn-danger" id="btnCancel">
                                    Hủy thao tác
                                </button>
                            </c:if>
                            <c:if test="${empty buildingEdit.id}">
                                <button type="button" class="btn btn-success" id="btnAddBuilding">
                                    Thêm tòa nhà
                                </button>

                                <button type="button" class="btn btn-danger" id="btnCancel">
                                    Hủy thao tác
                                </button>
                            </c:if>
                        </div>
                    </div>
                </div>

            </div><!-- /.page-content -->
        </div>
    </div><!-- /.main-content -->


    <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
        <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
    </a>
</div><!-- /.main-container -->
<script>
    var imageBase64 = "";
    var imageName = "";

    $('#uploadImage').change(function(event) {
        var reader = new FileReader();
        var file = event.target.files[0];

        reader.onload = function(e) {
            imageBase64 = e.target.result;
            imageName = file.name;
            $("#viewImage").attr('src', e.target.result).show();
        }

        if(file) {
            reader.readAsDataURL(file);
        }
    })

    $(document).ready(function() {
        // Kiểm tra xem có vị trí cũ được lưu không
        let scrollPos = sessionStorage.getItem("scrollPosition");
        if (scrollPos) {
            window.scrollTo(0, parseInt(scrollPos));
            // Xóa sau khi đã dùng để tránh việc lần sau quay lại vẫn bị cuộn
            sessionStorage.removeItem("scrollPosition");
        }
    });

    $('#btnAddBuilding').click(function () {
        var data = {};
        var typeCode = [];
        var formData = $('#listForm').serializeArray();
        $.each(formData, function (i, v) {
            if (v.name === 'typeCode') {
                typeCode.push(v.value);
            } else {
                data[v.name] = v.value;
            }
        })
        data['typeCode'] = typeCode;
        if(imageBase64 !== "") {
            data['imageBase64'] = imageBase64;
            data['imageName'] = imageName;
        }

        if(typeCode != '') {
            addOrUpdateBuilding(data);
        }

        else {
            sessionStorage.setItem("scrollPosition", window.scrollY);
            window.location.href = "<c:url value = '/admin/building-edit?typeCode=require' />";
            alert("Vui lòng điển thông tin");
        }
    });

    function addOrUpdateBuilding(data) {
        // Call API
        $.ajax({
            type: "POST",
            url: "${buildingAPI}",
            data: JSON.stringify(data),
            contentType: "application/json",
            dataType: "JSON",
            success: function (response) {
                sessionStorage.setItem("scrollPosition", window.scrollY);
                window.location.href = "<c:url value = '/admin/building-edit?message=success' />";
                alert("Thêm thành công");
            },
            error: function (response) {
                console.log("Error");
                alert("Không thể thêm tòa nhà. Vui lòng kiểm tra lại dữ liệu!");
            }
        })
    }

    $("#btnCancel").click(function() {
        window.location.href = "${buildingListUrl}";
    })
</script>
</body>
</html>
