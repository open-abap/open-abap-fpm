INTERFACE if_fpm_work_protection PUBLIC.
  METHODS is_dirty
    EXPORTING
      ev_dirty TYPE boole_d.
  METHODS supports_work_protection
    RETURNING
      VALUE(rv_value) TYPE wdy_boolean.
ENDINTERFACE.
