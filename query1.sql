-- 데이터베이스 생성하기 users

create database test_db;

use test_db;

create table users (
id bigint unsigned not null auto_increment primary key,
email varchar(200) not null unique,
`password` varchar(100) not null,
`username` varchar(50) not null,
`role` enum('ADMIN', 'MANAGER', 'USER') default 'USER',
`active` tinyint not null default 1,
`deleted` tinyint not null default 0,
`created_at` datetime not null default current_timestamp(),
`updated_at` datetime not null default current_timestamp() on update current_timestamp()
);

