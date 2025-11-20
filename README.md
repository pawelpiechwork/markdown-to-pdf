# markdown-to-pdf generator

Simple tool that converts all markdown files from a folder into pdfs using pandoc and latex inside a docker container. Useful for quick, consistent document generation for studies.

## Prepare folders
If the directories do not exist, create them:
```sh
mkdir -p markdown_documents output latex_components
````

## Run conversion

Use one command:

```sh
docker compose run --rm pandoc
```

All Markdown files in `markdown_documents/` will be converted to PDFs and saved in `output/`.
