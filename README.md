# Terraform GitHub
Рабочая конфигурация для существующего учебного проекта. Задайте GITHUB_TOKEN и TF_VAR_github_api_token в окружении. Скопируйте terraform.tfvars.example в terraform.tfvars. Укажите владельца и URL своего учебного канала. Пустой collaborator_login пропускает приглашение.
Для исходного создания защиты main использовался github_branch_protection с enforce_admins и одним обязательным одобрением. Здесь REST PATCH работает с уже созданным правилом. Для нового проекта сначала создайте защиту main.
Выполните terraform init, terraform validate, terraform plan -out=lab.tfplan. После проверки примените terraform apply lab.tfplan. Держите state и планы локально. Webhook оставлен выключенным.

Для проверки drift отключите сброс одобрений при новых коммитах в учебном правиле main. Выполните terraform plan -detailed-exitcode -out=lab.tfplan. Проверьте, что меняется только dismiss_stale_reviews. После terraform apply lab.tfplan повторите план. Проверенные коды возврата 2 и 0.
