-- mod-temucraft-rogue-disguise: its player commands (all under .temucraft) as RBAC permissions 103150-103199. Linked to the stock player
-- role 195 and the Temucraft player role 1010, so every account has them by default. To take one away, remove its
-- link here (or deny it per account with .rbac account deny <account> <id>); to give it to staff only, link it to
-- 1011-1014 instead.
DELETE FROM `rbac_linked_permissions` WHERE `linkedId` BETWEEN 103150 AND 103199;
DELETE FROM `rbac_permissions` WHERE `id` BETWEEN 103150 AND 103199;
INSERT INTO `rbac_permissions` (`id`, `name`) VALUES
(103150, 'Command: temucraft disguise');
INSERT INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES
(195, 103150),
(1010, 103150);
