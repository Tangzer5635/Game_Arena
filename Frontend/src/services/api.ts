import axios from "axios";

const api = axios.create({
    // En dev, Vite tourne sur :5173 et l API sur :8080. En production, nginx
    // sert le front et relaie /api vers le backend : meme origine.
    baseURL: import.meta.env.DEV
        ? `http://${window.location.hostname}:8080/api/v1`
        : "/api/v1",
    headers: {
        "Content-Type": "application/json",
    },
});

api.interceptors.request.use((config) => {
    const token = localStorage.getItem("token");

    if (token) {
        config.headers.Authorization = `Bearer ${token}`;
    }

    return config;
});

export default api;