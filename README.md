# Stationery Hub BD

A fresh Laravel 11 stationery e-commerce starter built for PHP 8.2+, MySQL and XAMPP on Windows.

## Included
- Customer registration, login, logout and per-user order history
- Product catalogue, category browsing, search, price filters and sorting
- Session-based shopping cart
- Checkout with cash on delivery, stock validation and database transactions
- Admin dashboard, product creation/deletion and order status management
- Responsive storefront and persistent light/dark theme toggle
- MySQL migrations and sample catalogue seeder
- SQL database backup for quick database setup

## Requirements
- XAMPP with PHP 8.2+ and MySQL
- Composer 2
- Apache `mod_rewrite` enabled

## Install on XAMPP
1. Extract this folder to `C:\xampp\htdocs\stationery-hub-bd`.
2. Start Apache and MySQL in XAMPP.
3. Open phpMyAdmin at `http://localhost/phpmyadmin` and create a database named `stationery_hub_bd` using `utf8mb4_unicode_ci`.
4. Open Command Prompt in `C:\xampp\htdocs\stationery-hub-bd`.
5. Run:
   ```bat
   composer install
   copy .env.example .env
   ```
6. Edit `.env` and confirm:
   ```env
   APP_NAME="Stationery Hub BD"
   APP_URL=http://localhost/stationery-hub-bd/public
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=stationery_hub_bd
   DB_USERNAME=root
   DB_PASSWORD=
   SESSION_DRIVER=file
   CACHE_STORE=file
   ```
   If your MySQL root account has a password, enter it in `DB_PASSWORD`.
7. Run:
   ```bat
   C:\xampp\php\php.exe artisan key:generate
   C:\xampp\php\php.exe artisan migrate --seed
   ```
8. Open `http://localhost/Stationery-Store-main/Stationery-Store-main/public/`

## Database Backup and Import

The repository includes an SQL database backup file:

- **Backup File:** `stationary_hub_bd.sql`
- **Database Name:** `stationery_hub_bd`
- **Database System:** MySQL

You can use this backup to restore the database instead of creating all the tables and sample records manually.

### Import the Database

1. Start Apache and MySQL from the XAMPP Control Panel.
2. Open phpMyAdmin at `http://localhost/phpmyadmin`.
3. Create a new database named `stationery_hub_bd` using `utf8mb4_unicode_ci`.
4. Select the newly created database.
5. Navigate to the **Import** tab.
6. Click **Choose File** and select `stationary_hub_bd.sql` from the project repository.
7. Keep the format as **SQL** and click **Import** (or **Go**).
8. After successful import, the database tables and records will be available.

**Important:** If you import the SQL backup, do not run `php artisan migrate --seed` again unless you specifically need to run new migrations or seed data. The backup may already contain the tables and sample records.

### Database Configuration

Make sure the `.env` file contains the correct database configuration:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=stationery_hub_bd
DB_USERNAME=root
DB_PASSWORD=
```

After updating the database configuration, run:

```bat
php artisan config:clear
```

## Admin login
- Email: `admin@stationeryhub.local`
- Password: `avada kedavra`

**Immediately change the seeded admin password before using this on any network or production server.** This is a local-development starter, not a production deployment.

## Cleaner localhost URL (optional)
To use `http://stationery-hub-bd.test` without `/public`, configure an Apache VirtualHost with `DocumentRoot "C:/xampp/htdocs/stationery-hub-bd/public"`, enable `mod_rewrite`, add `AllowOverride All`, and add `127.0.0.1 stationery-hub-bd.test` to the Windows hosts file. Restart Apache. Set `APP_URL=http://stationery-hub-bd.test` in `.env`.

## Notes
- This archive contains the application source, not Laravel's `vendor` dependencies. `composer install` downloads those dependencies.
- Product images are optional. Products without uploaded image URLs display designed placeholder artwork.
- The payment flow currently supports cash on delivery only. No payment gateway, email/SMS service, coupon engine, or image upload workflow is configured.
- The admin interface currently supports adding products by image URL and deleting products. Category creation/editing, customer management and inventory reports are not included yet.
- Use HTTPS, a unique strong admin password, secure environment settings, backups and proper payment integration before any public launch.