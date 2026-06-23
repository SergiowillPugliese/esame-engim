# Gestionale Prenotazioni Sale Riunioni

Soluzione di riferimento dell'esame finale — **MySQL · PHP · React (TypeScript) · CSS vanilla**.

## Requisiti
- Ubuntu con Apache, MySQL, PHP e phpMyAdmin già installati e avviati
- Node.js 18+ e npm

## Avvio (3 passi)

### 1. Database
Apri **phpMyAdmin** dal browser su **http://localhost/phpmyadmin** ed esegui il login (utente `root`, password vuota).
Vai sulla scheda **SQL**, copia e incolla tutto il contenuto del file `database/schema.sql`, poi clicca **Esegui**.

### 2. Backend (PHP)
Apri un terminale nella cartella `backend/` e avvia il server integrato di PHP:
```
cd backend
php -S localhost:8000
```
Endpoint disponibili:
- `GET  http://localhost:8000/sale.php`
- `GET  http://localhost:8000/prenotazioni.php`
- `POST http://localhost:8000/crea.php`

### 3. Frontend (React)
Apri un altro terminale nella cartella `frontend/`:
```
cd frontend
npm install      # solo la prima volta
npm run dev
```
Apri il browser su **http://localhost:5173**.

## Note
- Credenziali DB di default: utente `root`, password vuota. Si modificano in `backend/database.php`.
- Se MySQL rifiuta l'utente `root` senza password (es. errore "Access denied"), da terminale esegui:
  ```
  sudo mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY ''; FLUSH PRIVILEGES;"
  ```
- L'URL del backend usato dal frontend è in `frontend/src/api.ts` (`API_URL`).
- Documentazione tecnica completa: `docs/features/prenotazioni-sale.md`.
