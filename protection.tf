resource "restful_resource" "reviews" {
  path          = "/repos/${var.github_owner}/${github_repository.lab.name}/branches/main/protection/required_pull_request_reviews"
  create_method = "PATCH"
  update_method = "PATCH"
  body = {
    dismiss_stale_reviews           = true
    required_approving_review_count = 1
  }
  lifecycle {
    prevent_destroy = true
  }
}
