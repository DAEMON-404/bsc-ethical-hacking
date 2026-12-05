<div align="center">

# CMP204 · Secure Web Development
### Cyber Phoenixes — dynamic team website
<br>

![Module](https://img.shields.io/badge/CMP204-Secure_Web_Development-286983?style=for-the-badge&labelColor=faf4ed)
![Artefact](https://img.shields.io/badge/Artefact-PHP_web_app-9893a5?style=for-the-badge&labelColor=faf4ed)

</div>

---

A dynamic web application for a fictitious esports team, built to a secure
development brief. Sixteen PHP pages backed by a MySQL database, with user
registration and login, profile management, and full create / edit / delete
handling for events — updated through AJAX without page reloads.

The security requirements drove the build: all user input sanitised, passwords
hashed rather than stored, session-guarded pages, and the application assessed
against GDPR expectations. Performance and accessibility were measured with a
Lighthouse audit submitted alongside the code.

## Built with

`PHP` `MySQL` `JavaScript` `AJAX` `CSS` `phpMyAdmin` `Lighthouse`

## Structure

Authentication (`login` · `register` · `logout` · `processLogin` ·
`processRegistration`), event management (`addEventsAttended` ·
`editEventsAttended` · `deleteEventsAttended` · `upcomingEvents`), plus
`userProfile`, `teamMembers`, `getUpdates` and a shared `db` connection layer.

---

> [!NOTE]
> **No file is published for this module.** The deliverable was the application
> source itself rather than a report, and the archive contains database
> credentials from the marking environment, so it is not republished here. The
> module is listed for completeness.
