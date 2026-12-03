-- Remove privileges that public browser clients do not need.
-- RLS does not govern TRUNCATE, so do not grant it to API roles.
REVOKE TRUNCATE, TRIGGER, REFERENCES ON ALL TABLES IN SCHEMA public FROM anon, authenticated;

-- All public booking submissions must pass through the validated RPC.
REVOKE INSERT ON TABLE public.bookings FROM anon, authenticated;
DROP POLICY IF EXISTS "Public can submit booking requests" ON public.bookings;

-- Future tables created by the postgres migration role require explicit grants.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  REVOKE ALL ON TABLES FROM anon, authenticated;
