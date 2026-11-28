DROP POLICY IF EXISTS "Anyone reads product images" ON storage.objects;
CREATE POLICY "Anyone reads storefront photos" ON storage.objects FOR SELECT TO anon, authenticated
USING (bucket_id = 'product-images' AND (storage.foldername(name))[1] IN ('products','banner') AND lower(storage.extension(name)) IN ('jpg','jpeg','png','webp'));