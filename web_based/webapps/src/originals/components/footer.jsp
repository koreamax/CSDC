<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%
    String file1 = "/public/terms.txt";
    String file2 = "/public/siteintro.txt";
    String file3 = "/public/securesw.txt";
    String path1 = request.getContextPath() + "/path-traversal.jsp?File=" + java.net.URLEncoder.encode(file1, "utf-8");
    String path2 = request.getContextPath() + "/path-traversal.jsp?File=" + java.net.URLEncoder.encode(file2, "utf-8");
    String path3 = request.getContextPath() + "/path-traversal.jsp?File=" + java.net.URLEncoder.encode(file3, "utf-8");
%>

<footer class="layer-01 py-9">
    <div class="grid">
        <div class="column sm:col-span-4 md:col-span-8 lg:col-span-16 mb-9">
            <a href="/">
                <picture>
                    <source srcset="/assets/brand/logo--white.svg" media="(prefers-color-scheme: dark)" width="157">
                    <img src="/assets/brand/logo.svg" alt="HyperJump Express" width="157">
                </picture>
            </a>
        </div>
        <div class="column sm:col-span-4 md:col-span-8 lg:col-span-12 lg:col-start-5 border-top">
            <div class="subgrid pt-5">
                <div class="column col-span-4 mb-9">
                    <h5 class="link-group-heading mb-5">서비스</h5>
                    <ul class="nav flex-column">
                        <li class="nav-item mb-3">
                            <a class="nav-link p-0 text-body-secondary" href="/delivery-tracking.jsp">택배 조회</a>
                        </li>
                        <li class="nav-item mb-3"><a class="nav-link p-0 text-body-secondary" href="/reservation.jsp">배송
                                예약</a></li>
                        <li class="nav-item mb-3"><a class="nav-link p-0 disabled" href="#">이용 안내</a></li>
                    </ul>
                </div>
                <div class="column col-span-4 mb-9">
                    <h5 class="link-group-heading mb-5">회사</h5>
                    <ul class="nav flex-column">
                        <li class="nav-item mb-3"><a class="nav-link p-0 text-body-secondary" href="/about.jsp">회사
                                소개</a></li>
                        <li class="nav-item mb-3"><a class="nav-link p-0 text-body-secondary" href="/services.jsp">서비스
                                안내</a></li>
                        <li class="nav-item mb-3"><a class="nav-link p-0 disabled" href="#">블로그</a></li>
                    </ul>
                </div>
                <div class="column col-span-4 mb-9">
                    <h5 class="link-group-heading mb-5">고객 지원</h5>
                    <ul class="nav flex-column">
                        <li class="nav-item mb-3"><a class="nav-link p-0 text-body-secondary" href="/bbs.jsp">1:1 문의</a>
                        </li>
                        <li class="nav-item mb-3"><a class="nav-link p-0 disabled" href="#">공지사항</a></li>
                        <li class="nav-item mb-3"><a class="nav-link p-0 disabled" href="#">자주 묻는 질문</a></li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="column sm:col-span-4 md:col-span-8 lg:col-span-12 lg:col-start-5 border-top">
            <div class="subgrid pt-5">
                <div class="column col-span-4 mb-5">
                    <a class="nav-link p-0" href="<%= path2 %>">개인정보 보호</a>
                </div>
                <div class="column col-span-4 mb-5">
                    <a class="nav-link p-0" href="<%= path3 %>">안전한 S/W 만들기란?</a>
                </div>
            </div>
        </div>
        <div class="column sm:col-span-4 lg:col-span-12 lg:col-start-5">
            <span>&copy; 2023 동국대학교 PLASS & CSDC Lab.</span>
        </div>
    </div>
</footer>
<script src="/scripts/bootstrap.bundle.js"></script>