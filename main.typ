// main.typ
#import "conf.typ": project
#import "cover.typ": cover_page

// Data Kelompok (Sesuaikan dengan anggota Anda)
#let members_data = (
  (name: "Dian Restu Khoirunnisa", nim: "362458302094", role: "Vendor A Developer"),
  (name: "Danish Naisyila Azka", nim: "362458302098", role: "Vendor B Developer"),
  (name: "Nadhifah Afiyah Qurota'ain", nim: "362458302101", role: "Vendor C Developer"),
  (name: "Vina Faizatus Sofita", nim: "362458302095", role: "Integrator Developer"),
)

#show: doc => project(
  title: "Laporan UAS: Sistem Integrasi Multi-Vendor API",
  semester: "Ganjil 2024/2025",
  team_number: "4",
  members: members_data,
  doc
)

// Generate Cover
#cover_page(
  title: "Laporan UAS: Sistem Integrasi Multi-Vendor API",
  semester: "Ganjil 2024/2025",
  team_number: "4",
  members: members_data
)

// Include Bab-bab
#include "chapters/bab1.typ"
#include "chapters/bab2.typ"
#include "chapters/bab3.typ"
#include "chapters/bab4.typ"
#include "chapters/bab5.typ"
#include "chapters/bab6.typ"
#include "chapters/bab7.typ"