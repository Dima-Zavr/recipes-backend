import http from 'k6/http';
import { check, sleep } from 'k6';

export const options = {
    stages: [
        { duration: '30s', target: 10 },  // Разогрев: 10 пользователей
        { duration: '1m', target: 50 },   // Нагрузка: 50 пользователей
        { duration: '30s', target: 100 }, // Пик: 100 пользователей
        { duration: '1m', target: 100 },  // Держим пик
        { duration: '30s', target: 0 },   // Спад
    ],
    thresholds: {
        http_req_duration: ['p(95)<2000'], // 95% запросов быстрее 2 секунд
        http_req_failed: ['rate<0.01'],    // Менее 1% ошибок
    },
};

const BASE_URL = 'http://localhost:8000';

export default function () {
    // 1. Получение списка рецептов (GET)
    let listResponse = http.get(`${BASE_URL}/api/recipes/card_recipes/allRecipes/?limit=10`);
    check(listResponse, {
        'список рецептов статус 200': (r) => r.status === 200,
        'список рецептов вернул данные': (r) => JSON.parse(r.body).recipes.length > 0,
    });
    
    // 2. Получение деталей рецепта (GET) - предположим, что рецепт с id=1 существует
    let detailResponse = http.get(`${BASE_URL}/api/recipes/inf_recipe/1/`);
    check(detailResponse, {
        'детали рецепта статус 200': (r) => r.status === 200,
    });
    
    // 3. Имитация поиска с фильтрами
    let searchResponse = http.get(`${BASE_URL}/api/recipes/card_recipes/allRecipes/?search=суп&times[min]=10&times[max]=60`);
    check(searchResponse, {
        'поиск рецептов статус 200': (r) => r.status === 200,
    });
    
    sleep(1); // Имитация паузы между действиями пользователя
}