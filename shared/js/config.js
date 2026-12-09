const GUEST_LOGIN = {
    "email": "kevin@kovacsi.de",
    "password": "asdasdasd"
}

// Same domain as the frontend: nginx forwards /api/ to Django.
// For a local backend use 'http://127.0.0.1:8000/api/'.
const API_BASE_URL = '/api/';

const LOGIN_URL = 'login/';

const REGISTER_URL = 'registration/';

const BOARDS_URL = 'boards/';

const MAIL_CHECK_URL = 'email-check/';

const TASKS_URL = 'tasks/';

const TASKS_ASSIGNED_URL = 'tasks/assigned-to-me/';

const TASKS_REVIEWER_URL = 'tasks/reviewing/';
