DELIMITER $$

CREATE PROCEDURE sp_ActiveUserCountPerArea()
BEGIN
    SELECT
        a.idarea,
        a.nama_area,
        COUNT(u.iduser) AS jumlah_user_aktif
    FROM Master_Area a
    LEFT JOIN Master_Cabang c ON c.idarea = a.idarea
    LEFT JOIN Master_User   u ON u.idcabang = c.idcabang
                              AND u.statususer = 'ACTIVE'
    GROUP BY a.idarea, a.nama_area
    ORDER BY a.nama_area;
END $$

DELIMITER;

-- Cara untuk Manggil: CALL sp_ActiveUserCountPerArea();