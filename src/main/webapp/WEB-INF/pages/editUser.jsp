<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<t:pageTemplate pageTitle="Edit User">
    <h1>Edit User</h1>

    <form class="needs-validation" novalidate method="POST"
          action="${pageContext.request.contextPath}/EditUser">
        <div class="row g-3">
            <div class="col-md-6">
                <label for="username" class="form-label">Username</label>
                <input type="text" class="form-control" id="username"
                       name="username" placeholder="" value="${user.username}" required>
                <div class="invalid-feedback">
                    Username is required.
                </div>
            </div>

            <div class="col-md-6">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" id="email"
                       name="email" placeholder="" value="${user.email}" required>
                <div class="invalid-feedback">
                    A valid email is required.
                </div>
            </div>

            <div class="col-md-6">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password"
                       name="password" placeholder="Leave empty to keep the current password" value="">
            </div>

            <div class="col-md-12">
                <label class="form-label">User groups</label>
                <c:forEach var="userGroup" items="${userGroups}">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="${userGroup}"
                               name="user_groups" value="${userGroup}"
                            ${selectedGroups.contains(userGroup) ? 'checked' : ''}>
                        <label class="form-check-label" for="${userGroup}">
                                ${userGroup}
                        </label>
                    </div>
                </c:forEach>
            </div>
        </div>

        <input type="hidden" name="user_id" value="${user.id}">

        <hr class="my-4">

        <button class="btn btn-primary btn-lg" type="submit">Save</button>
    </form>
</t:pageTemplate>