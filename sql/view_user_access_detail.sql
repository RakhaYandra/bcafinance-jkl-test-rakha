CREATE OR REPLACE VIEW vw_UserMenuAccess AS
SELECT
    u.iduser,
    u.username,
    g.idgroup,
    g.nama_group,
    m.idmenu,
    m.nama_menu,
    m.url_menu,
    m.status_menu,
    parentM.nama_menu AS parent_menu_name
FROM Master_User u
JOIN Master_GroupUser  g  ON u.idgroupuser = g.idgroup
JOIN Mapping_GroupMenu mg ON g.idgroup     = mg.idgroup
JOIN Master_Menu       m  ON mg.idmenu     = m.idmenu
LEFT JOIN Master_Menu  parentM ON m.parent_menu = parentM.idmenu
WHERE u.statususer = 'ACTIVE'
  AND m.status_menu = 'ACTIVE';

-- Cara untuk Manggil: SELECT * FROM vw_UserMenuAccess WHERE username = 'budi.s';