locals {
  reviews = "/repos/${var.github_owner}/${github_repository.lab.name}/branches/main/protection/required_pull_request_reviews"
}
resource "restapi_object" "reviews" {
  path          = local.reviews
  read_path     = local.reviews
  update_path   = local.reviews
  update_method = "PATCH"
  create_method = "PATCH"
  object_id     = "main"
  data = jsonencode({
    dismiss_stale_reviews           = true
    required_approving_review_count = 1
  })
  lifecycle {
    prevent_destroy = true
  }
}
