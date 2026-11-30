
package pe.edu.utp.biblioteca.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import pe.edu.utp.biblioteca.dto.IngresoEjemplaresRequest;
import pe.edu.utp.biblioteca.dto.LibroRequest;
import pe.edu.utp.biblioteca.model.Libro;
import pe.edu.utp.biblioteca.service.LibroService;

@RestController
@RequestMapping("/api/libros")
public class LibroController {

    private final LibroService libroService;

    public LibroController(LibroService libroService) {
        this.libroService = libroService;
    }

    @GetMapping
    public List<Libro> obtenerLibros() {
        return libroService.listarTodos();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Libro> obtenerLibro(
            @PathVariable Integer id) {

        return libroService.buscarPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() ->
                        ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Libro> crearLibro(
            @RequestBody LibroRequest libro) {

        Libro libroGuardado = libroService.guardar(libro);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(libroGuardado);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Libro> actualizarLibro(
            @PathVariable Integer id,
            @RequestBody LibroRequest libro) {

        return libroService.buscarPorId(id)
                .map(existente ->
                        ResponseEntity.ok(
                                libroService.actualizar(id, libro)
                        )
                )
                .orElseGet(() ->
                        ResponseEntity.notFound().build());
    }

    @PostMapping("/{id}/ingreso-ejemplares")
    public ResponseEntity<Libro> ingresarEjemplares(
            @PathVariable Integer id,
            @RequestBody IngresoEjemplaresRequest datos) {

        Libro libroActualizado =
                libroService.ingresarEjemplares(id, datos);

        return ResponseEntity.ok(libroActualizado);
    }
}
