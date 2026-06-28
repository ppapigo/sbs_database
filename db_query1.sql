-- DDL(Database Definition Language)
/* 
create table 테이블 이름(
컬럼명 테이터 타입 옵션들 기본값,
컬럼명 테이터 타입 옵션들 기본값,
제약사항(constraint) 기본키, 외부키를 정의
);
*/

/*
int, bigint
VARCHAR(최대문자수):문자열 형
TEXT: 기본 64kbytes까지 문자열을 저장할 수 있는 타입
bool(tinyint(1)):논리형
DATE, DATETIME, TIMESTAMP:날짜, 시간
decimal(): 소수점형,실수형
*/

-- my_db 데이터 베이스를 지금부터 사용하겠다.
use my_db;

CREATE TABLE `my_db`.`board` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(100) NOT NULL default "제목없음",
  `content` TEXT,
  `created_at` DATETIME DEFAULT current_timestamp(),
  `updated_at` TIMESTAMP DEFAULT current_timestamp(),
  PRIMARY KEY (`id`))
COMMENT = '주석 테이블 설명';

CREATE TABLE `test` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(200) unique NOT NULL,	-- test001@gmail.com
  `password` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;




-- 테이블의 구조, 컬럼들의 속성을 보여주는 명령
describe `test`;

-- 테이블 생성 쿼리문을 보여준다.
show create table `test`;

-- 테이블 삭제
drop table `test`;

-- 현재 선택된 데이터 베이스의 모든 테이블 보기
show tables;

-- users
-- id bigint(ai, pk, nn, un),
-- email(nn, uq), password(nn),nick_name(nn),phone,created_at(current_timestamp()),updated_at(ct)

CREATE TABLE `users`(
	`id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `email` VARCHAR(20) NOT NULL UNIQUE,
    `password` varchar(20) not null,
    `nickname` VARCHAR(10) NOT NULL,
    `phone` VARCHAR(12),
    `created_at` DATETIME DEFAULT current_timestamp(),
	`updated_at` DATETIME DEFAULT current_timestamp()
);

-- users 테이블 삭제
drop table users;

-- 테이블의 구조(속성) 수정하기
-- 컬럼 추가하기
alter table `users`
add column `address` varchar(50);

-- 컬럼 삭제하기
alter table `users`
drop column `phone`;

-- 컬럼  수정하기
alter table `users`
modify column `nickname` varchar(100) not null;



describe users;
describe board;

-- board테이블에 user라는 이름의 컬럼을 추가하고 테이터 타입은 bigint un, nn 속성을 주세요
alter table `board`
add column `user` bigint unsigned not null;

-- relation DB
-- 제약사항 추가하기
-- 외부키 추가하기
alter table `board`
add constraint `fk_user_board` -- 외부키의 이름을 부여함
foreign key(`user`) references `users`(`id`); 

-- 무결성 
-- 참조 무결성: 참조 되어지는 데이터는 반드시 존재해야 한다.
-- 객체 무결성: 각각의 행(row, record,tuple)은 유일하게 구별되어져야 한다


-- DML(Database Manipulation Language)
-- CRUD 
-- Create(데이터 입력, insert into) 
-- Read(데이터 조회(출력), select)
-- Update (데이터 수정, update)
-- Delete(데이터 삭제,delete)

-- 테이블에 데이터 입력하기
-- insert into 테이블명(입력할 컬럼들...) values(컬럼들과 매치되도록 데이터들 ...), [...],
insert into `users`(`email`, `password`, `nickname`)
values('test001@gmail.com','1234','홍길동');

insert into `users`(`email`, `password`, `nickname`)
values('test002@gmail.com','1234','테스트1'),
('test003@gmail.com','1234','테스트2'),
('test004@gmail.com','1234','테스트3');

-- 데이터 조회
-- select 컬럼명들(*전체) from 테이블명;
SELECT * FROM `users`;

-- 데이터 수정
-- update 테이블명 set 컬럼명= 값 where 조건절;
update `users`
set `password` = '5678'
where `id` = '4';

-- 데이터 삭제
-- delete from 테이블명 where 조건절;
delete from `users`
where `id` = 4;

-- hard delete: delete from 테이블
-- soft delete: deleted라는 컬럼(tinyint)을 만들고 여기에 체크

-- 데이터 조회 
select email, password, nickname from `users`;

-- 필터링하기
select *from users
where id > 2;


select *from users
where nickname = '홍길동';

select *from users
where nickname like '%홍%' ;

select *from users
where id >= 1
order by id desc, nickname asc; -- desc :내림차순 정렬 , asc:오름차순

select *from users
where id >= 1
limit 2; -- 가져올 레코드 제한해주기

select count(*) from users; -- record 개수 반환