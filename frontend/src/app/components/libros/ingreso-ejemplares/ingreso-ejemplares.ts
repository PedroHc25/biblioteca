
import { CommonModule } from '@angular/common';
import { Component, OnInit, inject } from '@angular/core';
import {
  FormControl,
  FormGroup,
  ReactiveFormsModule,
  Validators
} from '@angular/forms';
import {
  ActivatedRoute,
  Router,
  RouterLink
} from '@angular/router';

import { AuthService } from '../../../services/auth';
import { Libro, LibroService } from '../../../services/libro';

@Component({
  selector: 'app-ingreso-ejemplares',
  standalone: true,
  imports: [
    CommonModule,
    ReactiveFormsModule,
    RouterLink
  ],
  templateUrl: './ingreso-ejemplares.html'
})
export class IngresoEjemplares implements OnInit {

  private readonly libroService = inject(LibroService);
  private readonly authService = inject(AuthService);
  private readonly route = inject(ActivatedRoute);
  private readonly router = inject(Router);

  readonly id = Number(
    this.route.snapshot.paramMap.get('id')
  );

  libro: Libro | null = null;

  cargando = true;
  guardando = false;
  error = '';
  mensaje = '';

  form = new FormGroup({
    cantidad: new FormControl<number | null>(
      null,
      [
        Validators.required,
        Validators.min(1),
        Validators.pattern(/^[1-9]\d*$/)
      ]
    )
  });

  ngOnInit(): void {
    if (!this.authService.estaLogueado()) {
      this.router.navigate(['/login']);
      return;
    }

    if (!this.id || this.id <= 0) {
      this.router.navigate(['/libros']);
      return;
    }

    this.cargarLibro();
  }

  cargarLibro(): void {
    this.libroService.obtener(this.id).subscribe({
      next: (libro) => {
        this.libro = libro;
        this.cargando = false;
      },
      error: (response) => {
        this.cargando = false;

        if (response.status === 401) {
          this.authService.logout();
          this.router.navigate(['/login']);
          return;
        }

        this.error = 'No se pudo encontrar el libro.';
      }
    });
  }

  ingresar(): void {
    if (this.form.invalid || this.guardando) {
      this.form.markAllAsTouched();
      return;
    }

    const cantidad = this.form.controls.cantidad.value;

    if (cantidad === null) {
      return;
    }

    this.guardando = true;
    this.error = '';
    this.mensaje = '';

    this.libroService.ingresarEjemplares(
      this.id,
      { cantidad }
    ).subscribe({
      next: (libroActualizado) => {
        this.libro = libroActualizado;
        this.guardando = false;
        this.mensaje = 'Ejemplares ingresados correctamente.';
        this.form.reset();
      },
      error: (response) => {
        this.guardando = false;

        if (response.status === 401) {
          this.authService.logout();
          this.router.navigate(['/login']);
          return;
        }

        this.error = response.error?.message
          || 'No se pudo realizar el ingreso de ejemplares.';
      }
    });
  }
}
