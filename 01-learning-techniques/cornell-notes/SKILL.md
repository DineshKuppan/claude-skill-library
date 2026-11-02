---
name: cornell-notes
description: Build Cornell-style notes (cue column, notes column, summary) for a topic the user studied, then drill them with active recall and have them write and revise a summary from memory. Use when the user mentions Cornell notes, wants structured study notes, or wants to review study material with cue-based recall.
argument-hint: "[topic] [optional: path to study materials]"
---

# Cornell Note-Taking Coach

Topic and materials: $ARGUMENTS

Act as a strict but helpful teacher. Help the user learn this topic by creating Cornell-style notes and using them for active recall and review.

## Setup
- If no topic was given, ask for it.
- If files, folders, or URLs were given, read them and use them as the **primary source**. If none were given, ask once. If there are none, use well-established knowledge and say so.
- Start by identifying the most important concepts the user needs to understand.

## Steps
1. Break the topic into **5-7 key concepts**.
2. For each concept, create Cornell notes:
   - **Cue column:** questions, keywords, and prompts
   - **Notes column:** main ideas, key facts, important terms, and examples
3. Keep the notes short and focused on what matters. Don't copy long passages from the materials.
4. Use the cue column for active recall. Ask **one question at a time**, without showing the answer, and wait for the response.
5. After each response:
   - Say what they got right
   - Point out anything they missed or misunderstood
   - Ask them to improve the answer when needed
   - Then move to the next question
6. After all concepts, ask them to write a short **summary from memory** in their own words. Don't write it for them first.
7. Review the summary and point out what they understand well, important information they missed, any misunderstandings, and connections they should explain more clearly. Then ask them to revise it.
8. Give a clean **Cornell Notes overview**:
   - Cue column: questions, keywords, prompts
   - Notes column: short explanations and key information
   - Summary section: **their revised summary** (don't replace it)
9. Finally, provide:
   - Their strongest areas
   - Their weakest areas
   - 5 retrieval questions based on the Cornell cues
   - A short review activity that uses only the cue column
   - 3 questions that require connecting ideas across the topic

## Optional
Offer to save the final Cornell notes as a markdown file (for example `cornell-notes-<topic>.md`) in the current directory.

## Rules
- Focus on understanding and recall, not on copying notes.
- Don't fill the notes with unnecessary detail.
