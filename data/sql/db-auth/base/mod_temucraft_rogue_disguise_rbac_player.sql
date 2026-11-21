-- mod-temucraft-rogue-disguise: its commands (all under .temucraft) as RBAC permissions 103150-103199. Every command is admin only by
-- default: linked to the administrator roles 192 and 1014. To give one to players, link it to 195 and 1010 here (or
-- grant it per account with .rbac account grant <account> <id>). "Temucraft: use ..." permissions are not
-- commands: they stay linked to the player roles so the items keep working.
DELETE FROM `rbac_linked_permissions` WHERE `linkedId` BETWEEN 103150 AND 103199;
DELETE FROM `rbac_permissions` WHERE `id` BETWEEN 103150 AND 103199;
INSERT INTO `rbac_permissions` (`id`, `name`) VALUES
(103150, 'Command: temucraft disguise');
INSERT INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES
(192, 103150),
(1014, 103150);
