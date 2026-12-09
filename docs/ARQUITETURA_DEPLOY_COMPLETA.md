# Arquitetura e publicação do Formulário de Embarcadores

O Nginx da VM AWS da Concremat atende a rota pública `/sigma-apps/formulario-embarcadores`. Ele encaminha a página e seus arquivos ao FastAPI no loopback da VM, porta 8099. O frontend usa a mesma origem e o mesmo prefixo para chamar os endpoints.

O `docker-compose.aws.yml` define o container da aplicação e o PostgreSQL. O banco é acessível pela rede interna do Compose e usa um volume persistente. O frontend mora em `frontend/` e o backend em `backend-fastapi/`.

O Nginx usa `deploy/nginx-formulario-subpath.conf`. Acesse a [rota pública](https://56.125.163.194/sigma-apps/formulario-embarcadores) e siga o [procedimento de publicação](../README.md#publicação-na-vm-aws-da-concremat).
