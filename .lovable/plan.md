## Goal
Add a private, working file-attachment flow to Malami AI chat so students can ask questions about study material.

## Scope
- Add a plus attachment control beside the chat composer, with a mobile-friendly file chooser that can also open the camera on supported devices.
- Support common study formats: images, PDFs, DOCX, and plain text; validate types, per-file size, and attachment count before upload.
- Keep uploaded files private and saved alongside their chat messages so they remain available when a student restores a conversation.
- Let Malami use attached images and extracted document text when answering; show the attached file names in the conversation and provide a way to remove queued files before sending.
- Restrict storage access to the signed-in student's own files and clean up their files when a chat is deleted.

## Implementation
- Create a private Lovable Cloud Storage bucket and owner-scoped storage policies.
- Add message attachment metadata, server-side ownership validation, and safe file retrieval for AI processing.
- Update the chat composer/message display and the AI request path while preserving existing conversation behavior and safety checks.
- Verify upload, send, restored-message display, and chat deletion in the running app.
