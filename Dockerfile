# Imagem oficial do n8n
FROM n8nio/n8n:latest


# Diretório de trabalho padrão da imagem já é /data
WORKDIR /data


# Exponha a porta interna do n8n
EXPOSE 3000


# Start do n8n
CMD ["n8n", "start"]