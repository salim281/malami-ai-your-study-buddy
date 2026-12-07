ALTER TABLE public.messages
  ADD COLUMN attachments jsonb NOT NULL DEFAULT '[]'::jsonb;

CREATE POLICY "Students can read their chat attachments"
ON storage.objects
FOR SELECT
TO authenticated
USING (
  bucket_id = 'malami-chat-attachments'
  AND (storage.foldername(name))[1] = auth.uid()::text
);

CREATE POLICY "Students can upload their chat attachments"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (
  bucket_id = 'malami-chat-attachments'
  AND (storage.foldername(name))[1] = auth.uid()::text
);

CREATE POLICY "Students can delete their chat attachments"
ON storage.objects
FOR DELETE
TO authenticated
USING (
  bucket_id = 'malami-chat-attachments'
  AND (storage.foldername(name))[1] = auth.uid()::text
);