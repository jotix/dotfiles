;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; filofem.el

(setq lexical-binding 1)

(defvar printer "/dev/usb/lp1")
(defvar esc-init "\x1b\x40")
(defvar esc-code128 "\x1d\x6b\x49\x0a{B")
(defvar esc-code128-1 "\x1d\x6b\x49\x03{B")
(defvar esc-code128-3 "\x1d\x6b\x49\x05{B")
(defvar esc-altura-codigo "\x1d\x68\x75")
(defvar esc-normal-size "\x1b\x21\x00")
(defvar esc-double-size "\x1b\x21\x30")
(defvar esc-double-width "\x1b\x21\x20")
(defvar esc-double-height "\x1b\x21\x10")
(defvar esc-font-b "\x1b\x4d\x01")
(defvar esc-centered "\x1b\x61\x01")
(defvar esc-left-indent "\x1b\x61\x00")
(defvar filofem-home "/home/jotix/Projects/filofem/")
(defvar entradas-folder (concat filofem-home "entradas/"))
(defvar salidas-folder (concat filofem-home "salidas/"))
(defvar colores-file (concat filofem-home "colores.csv"))
(defvar talles-file (concat filofem-home "talles.csv"))
(defvar articulos-file (concat filofem-home "articulos.csv"))
(defvar proveedores-file (concat filofem-home "proveedores.csv"))
(setq print-label-p nil)
(setq completa-linea-venta-p nil)
(setq codigo-ingresado-es-cambio-p nil)
(setq fecha-de-hoy (format-time-string "%Y-%m-%d"))
(require 'dash)

(defun crea-etiqueta (codigo-string)
  (let* ((codigo (upcase codigo-string))
         (codigo-proveedor (substring codigo 0 2))
         (codigo-articulo  (substring codigo 0 4))
         (codigo-talle (substring codigo 4 6))
         (codigo-color (substring codigo 6 nil))

         (linea-proveedor (ffm/search-line-in-file proveedores-file codigo-proveedor))
         (proveedor (nth 1 (split-string linea-proveedor ";")))

         (linea-articulo (ffm/search-line-in-file articulos-file codigo-articulo))
         (articulo-dividido (split-string linea-articulo ";"))
         (detalle (nth 1 articulo-dividido))
         (precio-lista (nth 2 articulo-dividido))
         (precio-contado (nth 3 articulo-dividido))

         (linea-talle (ffm/search-line-in-file talles-file codigo-talle))
         (talle (nth 1 (split-string linea-talle ";")))
         
         (linea-color (ffm/search-line-in-file colores-file codigo-color))
         (color (nth 1 (split-string linea-color ";"))))
    
    (lambda (method &rest args)
      (pcase method
        ('codigo codigo)
        ('proveedor proveedor)
        ('detalle detalle)
        ('talle talle)
        ('color color)
        ('precio-lista precio-lista)
        ('precio-contado precio-contado)
        (_ (error "Unknown method: %s" method))))))

(defun crea-string-esc (etiqueta)
  (concat esc-double-size esc-centered "FILOfem\n"
          esc-altura-codigo esc-code128 (funcall etiqueta 'codigo)
          esc-double-width (funcall etiqueta 'codigo) "\n"
          esc-left-indent esc-normal-size (funcall etiqueta 'detalle) "\n"
          esc-double-width "TALLE " (funcall etiqueta 'talle) esc-normal-size " - " (funcall etiqueta 'color) "\n"
          esc-normal-size "P.LISTA: " esc-double-width (string-to-currency (funcall etiqueta 'precio-lista)) "\n"
          esc-normal-size "CONTADO: " esc-double-width (string-to-currency (funcall etiqueta 'precio-contado)) "\n\n"))

(defun imprime-formas-de-pago ()
  (interactive)
  (let* ((text (concat esc-init esc-centered esc-double-size
                       esc-code128-1 "e" "Efectivo" "\n" "\n"
                       esc-code128-1 "d" "Debito" "\n" "\n"
                       esc-code128-1 "c" "Credito" "\n" "\n"
                       esc-code128-1 "q" "QR" "\n" "\n"
                       esc-code128-1 "o" "Oferta" "\n" "\n"
                       esc-code128-1 "i" "Cambio = Valor" "\n" "\n"
                       esc-code128-1 "b" "Cambio" "\n" "\n"
                       esc-code128-1 "v" "Venta" "\n" "\n"
                       esc-code128-1 "a" "Adelanto" "\n" "\n"
                       esc-code128-1 "s" "Saldo" "\n" "\n")))
    (ffm/imprimir-esc text)))

(defun ffm/print-single-code (codigo-string)
  (if print-label-p
      (with-temp-file printer
        (insert (crea-string-esc codigo-string)))
    (message "La variable print-label-p esta seteada a nil, para activarla usar C-c p")))

(defun ffm/get-current-line ()
  (interactive)
  (buffer-substring-no-properties (line-beginning-position) (line-end-position)))

(defun ffm/inserta-return ()
  (message "Inserta Return")
  (newline))

(defun ffm/replace-current-line (text)
  (delete-region (line-beginning-position) (line-end-position))
  (insert text))

(defun ffm/imprimir-esc (esc-string)
  (with-temp-file printer
    (insert esc-string)))

(defun ffm/get-line-above ()
  "Return the string content of the line above the current line."
  (interactive)
  (save-excursion
    (forward-line -1)
    (buffer-substring-no-properties (line-beginning-position) (line-end-position))))

(setq operaciones
      '(( "b" . "cambio" )
        ( "v" . "venta" )
        ( "a" . "adelanto" )
        ( "s" . "saldo")
        ( "o" . "oferta")))

(defun lee-forma-pago ()
  (interactive)
  (let* ((formas-de-pago-alist
          '(("e" . "efectivo")
            ("d" . "debito")
            ("c" . "credito")
            ("q" . "qr")
            ("i" . "---")))
         (mensaje (concat (upcase (cdr (assoc siguiente-operacion operaciones))) ": "
                          "(E)fectivo (C)redito (D)ebito (Q)r --- Camio operacion (V)enta cambio-(I)gual-valor cam(B)io (A)delanto (S)aldo (O)ferta")))
    (setq lee-entrada (read-string mensaje))
    (when (string-match "[i]" lee-entrada)
      (setq siguiente-operacion "b"))
    (if (string-match "[ecdqi]" lee-entrada)
        (cdr (assoc lee-entrada formas-de-pago-alist))
      (if (string-match "[vbaso]" lee-entrada)
          (progn
            (setq siguiente-operacion lee-entrada)
            (lee-forma-pago))
        (lee-forma-pago)))))

(defun ingresa-importe()
  (interactive)
  (let* ((op-text (cdr (assoc siguiente-operacion operaciones)))
         (importe-ingresado (read-number (format "Ingrese el importe del %s: " op-text))))
    (number-to-string importe-ingresado)))

(defun calcula-importe (forma-pago etiqueta)  
  (if (string-equal siguiente-operacion "v")
      ;; then
      (if (string-equal forma-pago "credito") (funcall etiqueta 'precio-lista) (funcall etiqueta 'precio-contado))
    ;; else
    (if (string-equal "---" forma-pago)
        "0"
      (ingresa-importe))))

(defun completa-linea-compra (etiqueta)
  (let* ((forma-pago (lee-forma-pago))
         (tipo-movimiento (cdr (assoc siguiente-operacion operaciones)))
         (importe (calcula-importe forma-pago etiqueta)))
    
    (insert (concat ";" tipo-movimiento ";" forma-pago ";" importe))))

(defun ffm/procesa-linea-ingresada ()
  (let* ((current-line (ffm/get-current-line))
         (etiqueta (crea-etiqueta current-line))
         (esc-string (crea-string-esc etiqueta)))
    
    (if print-label-p
        (ffm/imprimir-esc esc-string)
      (message "La variable print-label-p esta seteada a nil, para activarla usar C-z f p"))
    
    (ffm/replace-current-line (funcall etiqueta 'codigo))
    
    (if completa-linea-venta-p
        (completa-linea-compra etiqueta))
    (newline)
    (setq siguiente-operacion "v")))

(defun ffm/completa-codigo ()
  (let* ((current-line (ffm/get-current-line))
         (line-above (ffm/get-line-above))
         (len-current-line (length current-line))
         (prefix (substring line-above 0 (- 8 len-current-line)))
         (new-line (concat prefix current-line)))
    (ffm/replace-current-line new-line)
    (ffm/procesa-linea-ingresada)))

(setq siguiente-operacion "v")

(defun ffm/return ()
  (interactive)
  (let* ((linea-ingresada (ffm/get-current-line))
         (lista-comandos
          `(("^#.*$" ffm/inserta-return)
            ("^$" ffm/completa-codigo)
            ("^[a-zA-z]\\{2\\}$" ffm/completa-codigo)
            ("^[a-zA-z0-9]\\{4\\}$" ffm/completa-codigo)
            ("^[a-zA-z0-9]\\{6\\}$" ffm/completa-codigo)
            ("^[a-zA-Z0-9]\\{8\\}$" ffm/procesa-linea-ingresada))))

    (-map (lambda (comando)
            (let* ((pattern (car comando))
                   (exec (cadr comando)))
              
              (when (and (stringp pattern) (string-match pattern linea-ingresada))
                (funcall exec))))
          lista-comandos)))

(defun string-to-currency (str)
  (shell-command-to-string (concat "printf \"$ %'.0f\" " str)))

(defun ffm/search-line-in-file (file to-find)
  (let ((buffer (find-file-noselect file)))
    (with-current-buffer buffer
      (setq case-fold-search nil)
      (goto-char (point-min))
      (if (search-forward to-find nil t)
          (buffer-substring-no-properties (line-beginning-position) (line-end-position))
        (error (format "ERROR. no se encontro %s en el archivo %s" to-find file))))))

;;(shell-command-to-string "awk -F\";\" \"\\$1 ~ /NE/ {print \\$2}\" ~/Nextcloud/filofem/colores.csv" )

(defun ffm/split-selection-by-lines ()
  "Splits the text in the active region into a list of lines. Each line is a separate string."
  (when (region-active-p)
    (let ((text (buffer-substring-no-properties (region-beginning) (region-end))))
      (split-string text "\n" t))))

(defun ffm/print-codes ()
  "Print the barcodes in the actual selection"
  (interactive)
  (upcase-region (region-beginning) (region-end) t)
  (exchange-point-and-mark)
  (dolist (line (ffm/split-selection-by-lines))
    (ffm/print-single-code line)))

;;; functions to keybind
(defun ffm/cambia-estado-impresion ()
  (interactive)
  (setq print-label-p (not print-label-p))
  (message (concat "print-label-p cambio a: " (if print-label-p "ACTIVADO" "DESACTIVADO"))))

(defun ffm/cambia-estado-completa-linea-venta ()
  (interactive)
  (setq completa-linea-venta-p (not completa-linea-venta-p))
  (message (concat "completa-linea-venta-p cambio a: " (if completa-linea-venta-p "ACTIVADO" "DESACTIVADO"))))

(defun ffm/suma-columna-csv (col)
  (interactive "nColumn to sum: ")
  (let* ((suma 0))
    (save-excursion
      (goto-char (point-min))       ; Go to the beginning of the buffer
      (while (not (eobp))            ; Loop until the end of the buffer (eobp)
        (let* ((line-start (point))
               (line-end (progn (forward-line) (point)))
               (current-line (buffer-substring-no-properties line-start line-end))
               (linea-dividida (split-string current-line ";"))
               (n (string-to-number (nth (- col 1) linea-dividida))))

          (setq suma (+ suma n))))
      (setq suma-string (number-to-string suma))
      (kill-new suma-string)
      (message (concat "Total de la columna "
                       (number-to-string col)
                       " = " suma-string)))))

(defun ffm/calcula-totales-ventas ()
  (interactive)
  (let* ((total-mp 0)
         (total-efvo 0)
         (total-vendidas 0))
    (save-excursion
      (goto-char (point-min))       ; Go to the beginning of the buffer
      (while (not (eobp))            ; Loop until the end of the buffer (eobp)
        (let* ((line-start (point))
               (line-end (progn (forward-line) (point)))
               (current-line (buffer-substring-no-properties line-start line-end))
               (es-comentario-p (string-match "^#.*$" current-line))
               (es-venta-p (or (string-match "\\bventa\\b" current-line)
                               (string-match "\\bsaldo\\b" current-line)
                               (string-match "\\boferta\\b" current-line)))
               (es-efectivo-p (string-match "\\befectivo\\b" current-line))
               (es-mercadopago-p (not es-efectivo-p))
               (last-column (string-match "[^;\n]+$" current-line))
               (importe (string-to-number (match-string 0 current-line))))
          (when (not es-comentario-p)
            (progn
              (when es-venta-p (setq total-vendidas (+ 1 total-vendidas)))
              (if es-mercadopago-p (setq total-mp (+ total-mp importe))
                (setq total-efvo (+ total-efvo importe))))))))
    
    (let* ((text (concat
                  (buffer-name) " - "
                  "EFVO " (string-to-currency (number-to-string total-efvo)) " - "
                  "MP   " (string-to-currency (number-to-string total-mp)) " - "
                  "VENTAS: " (number-to-string total-vendidas) " - "
                  "TOTAL" (string-to-currency (number-to-string (+ total-mp total-efvo))))))
      (message text)
      (ffm/imprimir-esc (concat esc-init esc-double-size (string-replace " - " "\n" text) "\n" "\n")))))

(defun ffm/abre-entradas-file ()
  (interactive)
  (let ((file-name (read-file-name "Archivo de entrada de mercaderia a editar:" entradas-folder nil 'confirm (concat fecha-de-hoy ".ffm"))))
    (find-file file-name)
    (setq print-label-p 1)
    (setq completa-linea-venta-p nil)))
;; TODO: aqui hay que definir print-label-p & completa-linea-venta-p segun el directorio en que se encuentra el archivo .ffm abierto

(defun ffm/abre-salidas-file ()
  (interactive)
  (let ((file-name (read-file-name "Archivo de salida de mercaderia a editar:" salidas-folder nil 'confirm (concat fecha-de-hoy ".ffm"))))
    (find-file file-name)
    (setq print-label-p nil)
    (setq completa-linea-venta-p 1)))
;; TODO: aqui hay que definir print-label-p & completa-linea-venta-p segun el directorio en que se encuentra el archivo .ffm abierto

;;; sum-region
(defun ffm/sum-region ()
  "Sum all the number in the current region"
  (interactive)
  (let* ((lines (ffm/split-selection-by-lines))
         (numbers (-map (lambda (s) (string-to-number s)) lines))
         (resultado (number-to-string (apply '+ numbers))))
    (kill-new resultado)
    (message resultado)))

;; Filofem Mode
(defvar-keymap filofem-mode-map
  "RET"   #'ffm/return
  "C-c p" #'ffm/cambia-estado-impresion
  "C-c v" #'ffm/cambia-estado-completa-linea-venta
  "C-c t" #'ffm/calcula-totales-ventas)

(define-derived-mode filofem-mode prog-mode "filofem"
  (setq font-lock-defaults '((("^#.*$" 0 font-lock-comment-face)
                              ("[A-Z0-9]\\{8\\}" 0 font-lock-function-name-face)
                              ("\\(venta\\|cambio\\|adelanto\\|saldo\\|oferta\\)" 0 font-lock-keyword-face)
                              ("\\(efectivo\\|credito\\|qr\\|debito\\|---\\)" 0 font-lock-type-face)
                              (";[0-9.].+$" 0 font-lock-string-face)))))

(add-to-list 'auto-mode-alist '("\\.ffm\\'" . filofem-mode))

;;; GLOBAL keybinds
(defun ffm/open-filofem-dired()
  (interactive)
  (dired filofem-home))

(defun ffm/edita-talles ()
  (interactive)
  (find-file talles-file))

(defun ffm/edita-colores ()
  (interactive)
  (find-file colores-file))

(defun ffm/edita-articulos ()
  (interactive)
  (find-file articulos-file))

(defun ffm/edita-proveedores ()
  (interactive)
  (find-file proveedores-file))

(if (fboundp 'jtx-modal-mode)
    (progn
      (define-key jtx-modal-mode-map (kbd "SPC f d") #'ffm/open-filofem-dired)
      (define-key jtx-modal-mode-map (kbd "SPC f t") #'ffm/edita-talles)
      (define-key jtx-modal-mode-map (kbd "SPC f c") #'ffm/edita-colores)
      (define-key jtx-modal-mode-map (kbd "SPC f a") #'ffm/edita-articulos)
      (define-key jtx-modal-mode-map (kbd "SPC f o") #'ffm/edita-proveedores)
      (define-key jtx-modal-mode-map (kbd "SPC f e") #'ffm/abre-entradas-file)
      (define-key jtx-modal-mode-map (kbd "SPC f s") #'ffm/abre-salidas-file)))

;; traditional C-z map
(define-keymap :keymap jtx/control-z-map
  "f d" #'ffm/open-filofem-dired
  "f t" #'ffm/edita-talles
  "f c" #'ffm/edita-colores
  "f a" #'ffm/edita-articulos
  "f p" #'ffm/edita-proveedores
  "f e" #'ffm/abre-entradas-file
  "f s" #'ffm/abre-salidas-file)
