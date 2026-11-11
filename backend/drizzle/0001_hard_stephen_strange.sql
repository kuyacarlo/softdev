CREATE TABLE `booking_status_event` (
	`event_id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`booking_id` integer NOT NULL,
	`from_status` text,
	`to_status` text NOT NULL,
	`notes` text,
	`changed_by` integer,
	`created_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL,
	FOREIGN KEY (`booking_id`) REFERENCES `booking`(`booking_id`) ON UPDATE no action ON DELETE cascade,
	FOREIGN KEY (`changed_by`) REFERENCES `administrator`(`admin_id`) ON UPDATE no action ON DELETE set null
);
--> statement-breakpoint
CREATE TABLE `package_inclusion` (
	`inclusion_id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`package_id` integer NOT NULL,
	`inclusion_text` text NOT NULL,
	`sort_order` integer DEFAULT 0 NOT NULL,
	FOREIGN KEY (`package_id`) REFERENCES `catering_package`(`package_id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
ALTER TABLE `booking` ADD `event_time` text;--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `catering_package`.`package_id`, `json_each`.`value`, `json_each`.`key`
FROM `catering_package`, json_each(`catering_package`.`inclusions`)
WHERE `catering_package`.`inclusions` IS NOT NULL;--> statement-breakpoint
ALTER TABLE `catering_package` DROP COLUMN `inclusions`;