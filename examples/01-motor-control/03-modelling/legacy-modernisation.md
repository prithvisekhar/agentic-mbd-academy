# Agentic task: modernise a legacy model

!!! warning "Untested"
    This task has not been run for this repository.

Take the DC Motor Speed model that CTMS describes (see [external sources](../../../common/resources/external-sources.md)) and bring it to your MATLAB release. Keep the CTMS files on your own machine: do not commit them.

1. Build or download the model as the CTMS page describes.
2. Run it and record its step response.
3. Prompt your agent:
   > "List what in this model is out of date for my release, with a reason for each. Change nothing until I approve."
4. Apply the approved changes one at a time, comparing the step response after each with `compare_runs` (see [SIL testing](../06-sil/README.md)).
5. Record corrections you had to make in your comparison log.

**Human gate:** the response is unchanged within a tolerance you chose in advance.
