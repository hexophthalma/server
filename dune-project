(lang dune 3.25)

(name hexophthalma-server)

(generate_opam_files true)

(source
 (uri git+https://forgejo.krios2146.dev/hexophthalma/server.git))

(authors "Vladimir Kidiaev krios2146@gmail.com")

(maintainers "Vladimir Kidiaev krios2146@gmail.com")

(license BSD-3-Clause)

(version 0.1.0)

(package
 (name hexophthalma-server)
 (synopsis "HTTP/1.1 Server implementation")
 (depends
  (ocaml
   (>= 5.5.2))
  (dune :build)
  (ocaml-lsp-server :dev)
  (ocamlformat :dev)
  (odoc :with-doc)))
