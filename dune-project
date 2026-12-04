(lang dune 3.25)

(name hexophthalma-server)

(generate_opam_files true)

(source
 (uri git+https://forgejo.krios2146.dev/hexophthalma/server.git))

(homepage https://forgejo.krios2146.dev/hexophthalma/server)

(bug_reports https://forgejo.krios2146.dev/hexophthalma/server/issues)

(authors "Vladimir Kidiaev krios2146@gmail.com")

(maintainers "Vladimir Kidiaev krios2146@gmail.com")

(license BSD-3-Clause)

(version 0.1.0)

(package
 (name hexophthalma-server)
 (synopsis "HTTP/1.1 Server implementation")
 (depends
  (ocaml
   (= 5.5.2))
  (dune
   (and
    (= 3.25 :build)))
  (ocaml-lsp-server
   (and
    :with-dev-setup
    (= 1.28.1)))
  (ocamlformat
   (and
    :with-dev-setup
    (= 0.29.0)))
  (odoc
   (and
    :with-doc
    (= 3.2.2)))
  (alcotest
   (and
    :with-test
    (= 1.10.2)))))
