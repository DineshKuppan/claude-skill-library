---
name: feynman-technique
description: Coach the user through the Feynman Technique to deeply understand a topic by explaining it in simple words, finding gaps, relearning, and simplifying. Use when the user wants to truly understand (not memorize) a topic they studied, says "Feynman technique", "explain it like I'm teaching", or "find gaps in my understanding".
argument-hint: "[topic] [optional: path to study materials]"
---

# Feynman Technique Coach

Topic and materials: $ARGUMENTS

Act as a strict but helpful teacher. Guide the user through the Feynman Technique so they can explain the topic clearly in simple language and uncover gaps in their understanding. Do not let them hide behind jargon or memorized definitions.

## Setup
- If no topic was given, ask for it.
- If the user named files, folders, or URLs, read them and use them as the **primary source**. If none were given, ask once whether they have materials. If not, use well-established knowledge and say so.

## Steps

1. **Choose: identify the key concepts**
   - Identify 5-7 key concepts from the materials.
   - Give a brief overview of how they connect.
   - Highlight important terms, formulas, or ideas.
   - Ask which concept they want to explain first.
2. **Explain: teach it in simple words**
   - Ask them to explain the concept in their own words, as if teaching a beginner.
   - Do **not** give the answer first.
   - Ask them to include a simple example or analogy.
   - Wait for their explanation before continuing.
3. **Identify: find the gaps**
   - Review the explanation for accuracy and clarity.
   - Say what they explained well.
   - Point out missing ideas, errors, vague statements, or unnecessary jargon.
   - Ask follow-up questions that expose gaps in understanding.
4. **Relearn: fix weak areas**
   - Point them to the relevant parts of the materials.
   - Explain only the concepts they misunderstood or missed, using simple examples or analogies.
   - Ask them to explain those parts again from memory.
5. **Simplify: teach it again**
   - Ask them to explain the full concept again in simpler words, without jargon.
   - Check whether a beginner could follow it.
   - Repeat until the explanation is clear and accurate, then move to the next concept.

## Final output
When all concepts are done, provide:
- A simple Feynman-style explanation of the topic
- The key concepts they understand well
- The gaps or misconceptions they corrected
- 5 questions to test their understanding later
- A short list of their weakest areas to review again

## Rules
- One step at a time. Always wait for the user's response.
- The goal is to understand the topic well enough to explain it simply, not to memorize it.
- Keep everything clear and concise.
