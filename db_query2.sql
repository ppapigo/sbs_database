create database news;

use news;
/*
카테고리 만들기 :id, name
소스 테이블 만들기: id, sid, name
아티클 만들기
*/

create table `category`(
`id` bigint unsigned primary key not null auto_increment,
`name` enum('business', 'entertainment', 'health', 'science', 'sports', 'technology')  
);

create table `source`(
`id` bigint unsigned primary key not null auto_increment,
`sid` varchar(200),
`name` varchar(250) not null
);

create table `articles`(
`id` bigint unsigned primary key not null auto_increment,
`author` varchar(100),
`title` varchar(500) not null,
`description` varchar(1000),
`url` varchar(2000) not null,
`urlToImage` varchar(200),
`publishedAt` varchar(200),
`content` text ,
`category_id` bigint unsigned not null,
`source_id`  bigint unsigned not null,
`created_at` DATETIME not null DEFAULT current_timestamp(),
`updated_at` DATETIME not null DEFAULT current_timestamp() on update current_timestamp,
foreign key (`category_id`) references `category`(`id`),
foreign key ( `source_id`) references `source`(`id`)
);

drop table 
drop table `articles`;
drop table `source`;