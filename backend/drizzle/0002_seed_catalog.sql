-- Seeds the real Casa de Stella catering catalog (ported from the client's
-- original prototype). Guarded by package_name's unique constraint so this
-- is safe to re-apply against a database that already has these packages.
INSERT OR IGNORE INTO `catering_package` (`package_name`, `event_category`, `base_price`, `min_pax`, `is_available`)
VALUES
  ('Grand Emerald Wedding Package', 'Wedding', 55000, 50, 1),
  ('Pearl Debut Ensemble', 'Debut', 38000, 40, 1),
  ('Garden Birthday Celebration', 'Birthday', 28000, 30, 1),
  ('Corporate Executive Service', 'Corporate', 42000, 40, 1),
  ('Intimate Special Event', 'Special Event', 32000, 30, 1);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, '5-course international buffet', 0 FROM `catering_package` WHERE `package_name` = 'Grand Emerald Wedding Package'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id`);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Grand thematic couple backdrop', 1 FROM `catering_package` WHERE `package_name` = 'Grand Emerald Wedding Package'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 1);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Uniformed banquet staff', 2 FROM `catering_package` WHERE `package_name` = 'Grand Emerald Wedding Package'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 2);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Complete sound & light system', 3 FROM `catering_package` WHERE `package_name` = 'Grand Emerald Wedding Package'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 3);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Debutante 18 roses and 18 candles styling', 0 FROM `catering_package` WHERE `package_name` = 'Pearl Debut Ensemble'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id`);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Three-tier celebration cake table', 1 FROM `catering_package` WHERE `package_name` = 'Pearl Debut Ensemble'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 1);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Host and program coordination', 2 FROM `catering_package` WHERE `package_name` = 'Pearl Debut Ensemble'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 2);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Themed dessert and pasta stations', 0 FROM `catering_package` WHERE `package_name` = 'Garden Birthday Celebration'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id`);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Party backdrop and centerpieces', 1 FROM `catering_package` WHERE `package_name` = 'Garden Birthday Celebration'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 1);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Kids-friendly beverage bar', 2 FROM `catering_package` WHERE `package_name` = 'Garden Birthday Celebration'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 2);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Plated executive lunch or cocktail', 0 FROM `catering_package` WHERE `package_name` = 'Corporate Executive Service'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id`);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Registration desk and wayfinding', 1 FROM `catering_package` WHERE `package_name` = 'Corporate Executive Service'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 1);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'AV technician on site', 2 FROM `catering_package` WHERE `package_name` = 'Corporate Executive Service'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 2);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Customized menu tasting for hosts', 0 FROM `catering_package` WHERE `package_name` = 'Intimate Special Event'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id`);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Intimate table styling', 1 FROM `catering_package` WHERE `package_name` = 'Intimate Special Event'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 1);
--> statement-breakpoint
INSERT INTO `package_inclusion` (`package_id`, `inclusion_text`, `sort_order`)
SELECT `package_id`, 'Dedicated banquet captain', 2 FROM `catering_package` WHERE `package_name` = 'Intimate Special Event'
  AND NOT EXISTS (SELECT 1 FROM `package_inclusion` WHERE `package_id` = `catering_package`.`package_id` AND `sort_order` = 2);
