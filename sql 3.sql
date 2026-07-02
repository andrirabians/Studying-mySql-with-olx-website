CREATE TABLE `users` (
  `id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(20) UNIQUE NOT NULL,
  `email` varchar(255) UNIQUE NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum(user,admin) NOT NULL DEFAULT 'user',
  `about_me` text,
  `status` enum(active,inactive,banned) NOT NULL DEFAULT 'active',
  `avatar_path` varchar(255),
  `created_at` timestamp NOT NULL,
  `verified_at` timestamp
);

CREATE TABLE `properties` (
  `id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `listing_type` enum(Jual,Sewa) NOT NULL,
  `type` enum(Rumah,Apartemen) NOT NULL,
  `bedroom` tinyint unsigned NOT NULL,
  `bathroom` tinyint unsigned NOT NULL,
  `certification` enum(SHM,HGB,Lainnya) NOT NULL,
  `building_size` INT NOT NULL,
  `field_size` INT NOT NULL,
  `building_floor` tinyint unsigned,
  `facilities` text,
  `address` varchar(254),
  `advertise_title` varchar(70),
  `description` text,
  `price` bigint unsigned NOT NULL,
  `location_province` varchar(255),
  `location_regencies` varchar(255),
  `location_district` varchar(255),
  `status` enum(Aktif,Terjual,Sewa_Selesai,Nonaktif) NOT NULL DEFAULT 'Aktif',
  `user_id` integer NOT NULL,
  `created_at` timestamp NOT NULL
);

CREATE TABLE `facilities` (
  `id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `name` varchar(100) UNIQUE NOT NULL,
  `property_id` INT NOT NULL
);

CREATE TABLE `pictures` (
  `id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `property_id` int NOT NULL,
  `pict_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL
);

ALTER TABLE `properties` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

ALTER TABLE `pictures` ADD FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE CASCADE;

ALTER TABLE `facilities` ADD FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`);
