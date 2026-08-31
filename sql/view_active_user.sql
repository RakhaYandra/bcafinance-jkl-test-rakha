CREATE OR REPLACE VIEW vw_ActiveUsers AS
SELECT
    u.iduser,
    u.username,
    u.statususer,
    u.createddate,
    c.idcabang,
    c.nama_cabang,
    a.idarea,
    a.nama_area,
    g.idgroup,
    g.nama_group
FROM Master_User u
JOIN Master_Cabang    c ON u.idcabang    = c.idcabang
JOIN Master_Area      a ON c.idarea      = a.idarea
JOIN Master_GroupUser g ON u.idgroupuser = g.idgroup
WHERE u.statususer = 'ACTIVE';

-- Cara untuk Manggil: SELECT * FROM vw_ActiveUsers;