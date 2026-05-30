<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Announcement System Login</title>
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            display: grid;
            place-items: center;
            background: #f4f7fb;
            color: #172033;
            font-family: Arial, Helvetica, sans-serif;
        }

        main {
            width: min(420px, calc(100% - 32px));
            background: #ffffff;
            border: 1px solid #d9e2ef;
            border-radius: 8px;
            padding: 28px;
            box-shadow: 0 16px 40px rgba(23, 32, 51, 0.08);
        }

        h1 {
            margin: 0 0 6px;
            font-size: 24px;
        }

        p {
            margin: 0 0 20px;
            color: #607089;
            line-height: 1.5;
        }

        label {
            display: block;
            margin-bottom: 14px;
            font-size: 14px;
            font-weight: 700;
        }

        input {
            width: 100%;
            box-sizing: border-box;
            margin-top: 6px;
            padding: 12px;
            border: 1px solid #bfcbda;
            border-radius: 6px;
            font-size: 15px;
        }

        button {
            width: 100%;
            padding: 12px 14px;
            border: 0;
            border-radius: 6px;
            background: #1f7a5c;
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
        }

        pre {
            display: none;
            white-space: pre-wrap;
            margin: 18px 0 0;
            padding: 12px;
            border-radius: 6px;
            background: #eef3f8;
            color: #172033;
            font-size: 13px;
        }
    </style>
</head>
<body>
    <main>
        <h1>Announcement System</h1>
        <p>This temporary page tests the Laravel Sanctum API. The final login screen will be built in Flutter.</p>

        <form id="loginForm">
            <label>
                Email
                <input name="email" type="email" value="admin@example.com" required>
            </label>

            <label>
                Password
                <input name="password" type="password" value="password123" required>
            </label>

            <button type="submit">Log in</button>
        </form>

        <pre id="result"></pre>
    </main>

    <script>
        const form = document.getElementById('loginForm');
        const result = document.getElementById('result');

        form.addEventListener('submit', async (event) => {
            event.preventDefault();
            result.style.display = 'block';
            result.textContent = 'Logging in...';

            const formData = new FormData(form);

            try {
                const response = await fetch('/api/login', {
                    method: 'POST',
                    headers: {
                        Accept: 'application/json',
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        email: formData.get('email'),
                        password: formData.get('password'),
                    }),
                });

                const data = await response.json();
                result.textContent = JSON.stringify(data, null, 2);
            } catch (error) {
                result.textContent = 'Login request failed. Check that Laravel is running.';
            }
        });
    </script>
</body>
</html>
