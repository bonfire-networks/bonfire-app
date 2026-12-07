# `mix bonfire.localise.merge_annotations`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/merge_annotations.ex#L1)

Merges the annotated copies of each source (`.pot`, or `.po`) from several directories into one directory:

    mix bonfire.localise.merge_annotations --into priv/localisation annotated-1 annotated-2

CI spreads the test suite over several jobs, and each one annotates only the strings its own tests rendered (see `Bonfire.Common.Localise.POAnnotator`). This combines their URL comments per entry, so translators get the pages from every job. Files with the same name in the given directories are merged; the result is written under the same name into `--into`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
