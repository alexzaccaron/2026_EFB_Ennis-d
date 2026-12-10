# mt genome assembly


Script used to genome a mt genome:

- First, select reads that represent the top 10% best bases
- Map reads to a reference mt genome, obtained previously
- extract mapped reads
- Randonly select reads to reduce coverage to ~80x
- assemble reads using Flye