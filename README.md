# Cataxia

An application to photograph a plant, identify it using Pl@ntNet API, and match the results against a database of plants toxic to cats (data obtained via [ASPCA](https://www.aspca.org/pet-care/aspca-poison-control/toxic-and-non-toxic-plants)).

---
###### Disclaimer:
This application is intended as a preventative measure to avoid exposing cats to potentially deadly flora.
No information provided by the application constitutes medical advice, nor should it be construed as such.
If your cat is exhibiting unusual symptoms or you otherwise suspect your cat may have ingested a toxic substance, seek medical help from a licensed veterinarian.

---
###### Apache 2.0 - Notice of Alteration
Certain changes were made to the initial dataset in order to bring it to form that can be utilized within the application.
The original dataset can be found on [Kaggle](https://www.kaggle.com/datasets/varoooooon/aspca-plant-toxicity).

These changes include:
- Removal of invalid characters
- Removal of records irrelevant to this project
- Removal of commentary from clinical signs
- Merged entries of clinical signs in places where the same plant (scientific name & family) had differing entries.
- Removal of duplicated or rephrased clinical signs within merged records
- Removal of references to "bloat" and "colic" within clinical signs as they are typically not attributable to cats.
- Normalization into 3NF form
- Spelling corrections
