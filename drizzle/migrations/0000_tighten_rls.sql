DROP POLICY IF EXISTS profiles_public_read ON public.profiles;
CREATE POLICY profiles_read_ranked ON public.profiles FOR SELECT
USING (auth.uid() = id OR EXISTS (SELECT 1 FROM public.scores s WHERE s.user_id = profiles.id));

DROP POLICY IF EXISTS rooms_update ON public.rooms;
CREATE POLICY rooms_update_host ON public.rooms FOR UPDATE TO authenticated
USING (auth.uid() = host_id) WITH CHECK (auth.uid() = host_id);