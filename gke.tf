# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

data "google_compute_zones" "available" {}


resource "google_container_cluster" "engineering" {
  name = var.cluster_name
  release_channel {
    channel = "STABLE"
  }

  location            = data.google_compute_zones.available.names.0
  deletion_protection = false
  initial_node_count  = var.node_count

  node_config {
    spot = true
  }

  ip_allocation_policy {}
}
