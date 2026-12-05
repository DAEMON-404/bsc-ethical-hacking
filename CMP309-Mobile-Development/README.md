<div align="center">

# CMP309 · Software Development for Mobile Devices
### NetTaskList — Android task manager
<br>

![Module](https://img.shields.io/badge/CMP309-Mobile_Development-56949f?style=for-the-badge&labelColor=faf4ed)
![Artefact](https://img.shields.io/badge/Artefact-Android_app-9893a5?style=for-the-badge&labelColor=faf4ed)

</div>

---

A native Android task-management application written in Kotlin, built and
packaged in Android Studio.

Tasks are persisted locally through a **Room** database — a `Task` entity, a
`TaskDao` access layer and a type converter for dates — so the list survives
restarts. The app was submitted as source, a signed release APK, and a recorded
walkthrough demonstrating it running on a device.

## Built with

`Kotlin` `Android SDK` `Room` `Gradle` `Android Studio` `Material Design`

## Structure

`net.task.list` — the application package, with `data/` holding the Room
entity, DAO, database and date converter.

---

> [!NOTE]
> **No file is published for this module.** The deliverable was the application
> and a screen-recorded demonstration rather than a report — around 160 MB of
> project, build output and video, which is too heavy to republish. The module
> is listed for completeness.
