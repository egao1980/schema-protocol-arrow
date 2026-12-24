(defsystem "schema-protocol-arrow"
  :version "0.1.2"
  :description "Arrow schema emit/parse + table↔objects for schema-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("schema-protocol" "arrow-protocol" "closer-mop")
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "conditions")
               (:file "emit")
               (:file "compile")
               (:file "table")
               (:file "protocol"))
  :in-order-to ((test-op (test-op "schema-protocol-arrow/tests"))))

(defsystem "schema-protocol-arrow/tests"
  :depends-on ("schema-protocol-arrow" (:version "rove" "0.15.1")
               (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "emit-test")
               (:file "table-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
