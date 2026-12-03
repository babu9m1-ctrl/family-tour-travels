-- Keep public content readable by anonymous visitors while avoiding duplicate
-- permissive policies for authenticated admin sessions.
DROP POLICY IF EXISTS "Visitors can submit reviews" ON public.customer_reviews;
CREATE POLICY "Visitors can submit reviews"
  ON public.customer_reviews FOR INSERT TO anon
  WITH CHECK (
    length(trim(customer_name)) BETWEEN 2 AND 100
    AND length(trim(review_text)) BETWEEN 5 AND 1200
    AND rating BETWEEN 1 AND 5
    AND approved = false
  );

DROP POLICY IF EXISTS "Public can read approved reviews" ON public.customer_reviews;
CREATE POLICY "Public can read approved reviews"
  ON public.customer_reviews FOR SELECT TO anon
  USING (approved = true);

DROP POLICY IF EXISTS "Public can read active faqs" ON public.faqs;
CREATE POLICY "Public can read active faqs"
  ON public.faqs FOR SELECT TO anon
  USING (active = true);

DROP POLICY IF EXISTS "Public can read active gallery items" ON public.gallery_items;
CREATE POLICY "Public can read active gallery items"
  ON public.gallery_items FOR SELECT TO anon
  USING (active = true);

DROP POLICY IF EXISTS "Public can read active tour packages" ON public.tour_packages;
CREATE POLICY "Public can read active tour packages"
  ON public.tour_packages FOR SELECT TO anon
  USING (active = true);
