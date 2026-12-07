document.addEventListener("DOMContentLoaded", () => {
    // 1. EFECTO PARALLAX REFORZADO (index.jsp)
    const layerBg = document.getElementById('layerBg');
    const layerGrid = document.getElementById('layerGrid');
    const heroContent = document.getElementById('heroContent');

    if (layerBg && layerGrid && heroContent) {
        window.addEventListener('scroll', () => {
            const scrollY = window.pageYOffset || document.documentElement.scrollTop;
            layerBg.style.transform = `translateY(${scrollY * 0.2}px)`;
            layerGrid.style.transform = `translateY(${scrollY * 0.45}px)`;
            heroContent.style.transform = `translateY(${scrollY * 0.3}px)`;
            heroContent.style.opacity = Math.max(1 - scrollY / 450, 0);
        });

        document.addEventListener('mousemove', (e) => {
            const x = (window.innerWidth / 2 - e.clientX) / 18;
            const y = (window.innerHeight / 2 - e.clientY) / 18;
            const scrollY = window.pageYOffset || document.documentElement.scrollTop;
            layerGrid.style.transform = `translate(${x}px, ${y + scrollY * 0.45}px)`;
        });
    }

    // 2. EFECTO MOVIMIENTO MOUSE PARA CAPAS PARALLAX GLOBALES (Si existen)
    document.addEventListener("mousemove", (e) => {
        let x = (e.clientX / window.innerWidth) - 0.5;
        let y = (e.clientY / window.innerHeight) - 0.5;

        const bg1 = document.querySelector(".parallax-bg");
        const bg2 = document.querySelector(".parallax-grid");

        if (bg1 && bg2) {
            bg1.style.transform = `translate(${x * 20}px, ${y * 20}px)`;
            bg2.style.transform = `translate(${x * 40}px, ${y * 40}px)`;
        }
    });

    // 3. BOTÓN FLOTANTE PARA SUBIR
    const btnSubir = document.getElementById("btnSubir");
    if (btnSubir) {
        const controlarBotonSubir = () => {
            const scrollActual = window.pageYOffset || document.documentElement.scrollTop || document.body.scrollTop || 0;
            if (scrollActual > 40) {
                btnSubir.style.setProperty("display", "flex", "important");
            } else {
                btnSubir.style.setProperty("display", "none", "important");
            }
        };

        window.addEventListener("scroll", controlarBotonSubir);
        controlarBotonSubir();

        btnSubir.addEventListener("click", () => {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    // 4. BUSCADOR Y FILTRO EN TIEMPO REAL (Guías, Tips, Consejos, Normatividades)
    const buscador = document.getElementById("buscadorModulo");
    const filtroSelect = document.getElementById("filtroModulo");
    const tarjetas = document.querySelectorAll(".card.filtrable");
    const mensajeVacio = document.getElementById("sinResultados");

    if (buscador && tarjetas.length > 0) {
        const filtrarTarjetas = () => {
            const texto = buscador.value.toLowerCase().trim();
            const categoria = filtroSelect ? filtroSelect.value.toLowerCase() : "todos";
            let visibles = 0;

            tarjetas.forEach(card => {
                const contenidoCard = card.textContent.toLowerCase();
                const catCard = (card.getAttribute("data-categoria") || "").toLowerCase();

                const coincideTexto = contenidoCard.includes(texto);
                const coincideCategoria = (categoria === "todos") || (catCard === categoria);

                if (coincideTexto && coincideCategoria) {
                    card.style.display = "block";
                    visibles++;
                } else {
                    card.style.display = "none";
                }
            });

            if (mensajeVacio) {
                mensajeVacio.style.display = (visibles === 0) ? "block" : "none";
            }
        };

        buscador.addEventListener("input", filtrarTarjetas);
        if (filtroSelect) {
            filtroSelect.addEventListener("change", filtrarTarjetas);
        }
    }
});

// 5. COPIAR PROMPTS (Módulo Tips)
function copiarPromptSeguro(button) {
    const texto = button.getAttribute("data-prompt");
    navigator.clipboard.writeText(texto).then(() => {
        mostrarNotificacion("¡Prompt copiado al portapapeles con éxito!");
    }).catch((err) => {
        console.error("Error al copiar el prompt: ", err);
        mostrarNotificacion("Error al copiar el prompt");
    });
}

// Función visual para la notificación flotante (Estilo Ecco)
function mostrarNotificacion(mensaje) {
    let toastExistente = document.getElementById('toast-ecco');
    if (toastExistente) {
        toastExistente.remove();
    }

    const toast = document.createElement('div');
    toast.id = 'toast-ecco';
    toast.textContent = mensaje;
    
    toast.style.position = 'fixed';
    toast.style.bottom = '25px';
    toast.style.right = '25px';
    toast.style.backgroundColor = 'var(--ecco-verde-oscuro)';
    toast.style.color = 'var(--ecco-celeste)';
    toast.style.border = '1px solid var(--ecco-azul-cielo)';
    toast.style.padding = '12px 20px';
    toast.style.borderRadius = '8px';
    toast.style.boxShadow = '0 8px 25px rgba(0,0,0,0.6)';
    toast.style.zIndex = '99999';
    toast.style.fontSize = '0.9rem';
    toast.style.fontWeight = 'bold';
    toast.style.animation = 'fadeInUp 0.3s ease forwards';

    document.body.appendChild(toast);

    setTimeout(() => {
        toast.style.opacity = '0';
        toast.style.transition = 'opacity 0.4s ease';
        setTimeout(() => toast.remove(), 400);
    }, 2500);
}