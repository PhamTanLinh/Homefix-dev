UPDATE "users" u
SET "is_locked_by_admin" = true
WHERE u."is_active" = false
  AND (
    u."role" <> 'CUSTOMER'
    OR EXISTS (
      SELECT 1
      FROM "password_reset_tokens" prt
      WHERE prt."user_id" = u."id"
        AND prt."used_at" IS NOT NULL
    )
  );
