## 안전한 S/W 제작 기술 고도화
* 기본 문제: nsr_contents > nsr_content > web_based > webapps > src > `basic`
* 실습 문제: nsr_contents > nsr_content > web_based > webapps > src > `ROOT`

## 보안약점 종류
* (2023) 보안약점 결정에 사용되는 부적절한 입력 값, 위험한 형식 파일 업로드, 부적절한 XML 외부 개체 참조
* (2022) SQL 삽입, 크로스사이트 스크립트, 경로순회, 역직렬화

## 가상머신 이미지 상세
* 서버 이미지
  * CPU Processors: 2
  * RAM: 2048 MB
  * Storage: 20.00 GB
  * OS: Ubuntu 20.04.4
  * Apache Tomcat 9.0.64
  * OpenJDK 11.0.15
  * MySQL 8.0.29
* 클라이언트 이미지
  * CPU Processors: 2
  * RAM: 2048 MB
  * Storage: 20.00 GB
  * OS: Linux Mint 19.3 Tricia
  * Web Browser: Pale Moon 32.2.0
  * Editor: Visual Studio Code 1.70.2
계정 비밀번호 3343
## 데이터베이스 가져오기
```
root@nsr-testserver:/# mysql -uroot -p1234
mysql> use user;
mysql> source /home/nsr-testserver/share/nsr_content/dbdump.sql;
mysql -u user -p1234 -h localhost -P 3306 use
```
 
## 참고 문헌
* [소프트웨어_개발보안_가이드(2021)_행정안전부](https://github.com/twoimo/nsr_content/blob/main/reference/__%EC%86%8C%ED%94%84%ED%8A%B8%EC%9B%A8%EC%96%B4_%EA%B0%9C%EB%B0%9C%EB%B3%B4%EC%95%88_%EA%B0%80%EC%9D%B4%EB%93%9C(2021)_%EC%88%98%EC%A0%95%EB%B0%B0%ED%8F%AC.pdf)
* [The CWE Top 25](https://cwe.mitre.org/top25/archive/2022/2022_cwe_top25.html)
* [OWASP Top Ten](https://owasp.org/www-project-top-ten/)
