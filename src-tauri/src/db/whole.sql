-- Migration 46: a word kept by a word inside it is looked at again.

-- A word its sentence only has inside a longer one, joined by a hyphen
-- ("lichen" in "lichen-like growths"), may have been given the kind and the
-- translations of that longer word by the look at it, and kept its name: a
-- card that shows "lichen" and asks for "parecido al liquen". The look
-- now calls such a word by the longer word it is (`db::words::check`):
-- these are looked at once more. Their answers and how far they are stay.
UPDATE chapter_words SET checked = 0
WHERE checked = 1
  AND (instr(lower(sentence), lower(lemma) || '-') > 0
    OR instr(lower(sentence), '-' || lower(lemma)) > 0);
