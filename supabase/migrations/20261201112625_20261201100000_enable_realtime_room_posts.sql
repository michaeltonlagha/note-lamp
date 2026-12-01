-- Enable realtime broadcast for reading_room_posts
-- Adds the posts table to the supabase_realtime publication so room members
-- receive INSERT/UPDATE/DELETE events instantly. RLS still applies: the
-- realtime stream is filtered by the same membership-based SELECT policy
-- the table already has, so non-members receive no events.

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_publication_tables
    WHERE pubname = 'supabase_realtime'
      AND schemaname = 'public'
      AND tablename = 'reading_room_posts'
  ) THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE reading_room_posts;
  END IF;
END $$;
