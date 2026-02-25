--USE pubs;

/*1. .請列出所有員工名稱、職稱、所屬出版社 */
--SELECT CONCAT(E.fname,' ',E.lname) '員工名稱', J.job_desc '職稱', P.pub_name '所屬出版社'
--FROM employee AS E
--LEFT JOIN jobs AS J ON E.job_id = J.job_id
--LEFT JOIN publishers AS P ON E.pub_id = P.pub_id;

/*2. 請列出所有書籍，並依照價格由大到小排序，若價格一樣，請用日期排序(大到小)*/
--SELECT title '書名', price '價格', pubdate '日期'
--FROM titles AS T
--ORDER BY price DESC, pubdate DESC;

/*3. 請列出價格大於15的書籍，請在價格後，加上元(例如15元) */
--SELECT title '書名', CONCAT(price,'元') '價格'
--FROM titles
--WHERE price > 15;

/*4. 請列出沒有價格的書籍，請把價格改成0，請用日期排序(大到小)(資料庫內容不能更改，是把顯示的價格NULL變成0) */
--SELECT title '書名', ISNULL(price, 0) '價格', pubdate '日期'
--FROM titles
--WHERE price IS NULL
--ORDER BY pubdate DESC;

/*5. 請列出價格大於15且小於20的書籍(無價格不要列出)，並依照價格由小到大排序，若價格一樣，請用日期排序(大到小) */
--SELECT title '書名', price '價格', pubdate '日期'
--FROM titles
--WHERE price > 15 AND price < 20
--ORDER BY price ASC, pubdate DESC;

/*6. 請列出類型為business、trad_cook、psychology的書籍，並依照價格由小到大排序，若價格一樣，請用日期排序(大到小) */
--SELECT title '書名', type '類型', price '價格', pubdate '日期'
--FROM titles
--WHERE type IN ('business', 'trad_cook','psychology')
--ORDER BY price ASC, pubdate DESC;

/*7. 請列出書名有 The 的書籍且為6月出版的書籍，並依照價格由小到大排序，若價格一樣，請用日期排序(大到小) */
--SELECT title '書名', price '價格', pubdate '日期'
--FROM titles
--WHERE title LIKE '%The%' AND MONTH(pubdate) = 6
--ORDER BY price ASC, pubdate DESC;

/*8. 請列出排除 價格大於20且類型為 business 的書籍 */
--SELECT title '書名', price '價格', type '類型'
--FROM titles
--WHERE price <= 20 AND type NOT LIKE 'business';

/*9. 請列出所有銷售資料(賣出的書籍名稱、數量、單價、總價)，並依照賣出金額大到小排序*/
--SELECT T.title '書籍名稱', SUM(S.qty) '數量', T.price '單價', SUM(S.qty * T.price) '總價'
--FROM sales AS S
--LEFT JOIN titles AS T ON S.title_id = T.title_id
--GROUP BY T.title_id, T.title, T.price
--ORDER BY [總價] DESC;

/*10. 請列出總銷售金額大於700的出版社，並依照賣出金額大到小排序 */
--WITH titleSales
--AS
--(
--	SELECT T.title_id, SUM(S.qty * T.price) 'tprice', T.pub_id
--	FROM sales AS S
--	LEFT JOIN titles AS T ON S.title_id = T.title_id
--	GROUP BY T.title_id, T.pub_id
--)

--SELECT P.pub_name '出版社名稱', SUM(TS.tprice) '總銷售金額'
--FROM publishers AS P
--JOIN titleSales AS TS ON P.pub_id = TS.pub_id
--GROUP BY P.pub_id, P.pub_name
--HAVING SUM(TS.tprice) > 700
--ORDER BY 總銷售金額 DESC;

/*11. 請列出所有出版社每一年總銷售金額*/
--WITH pubSales AS
--(
--	SELECT T.pub_id, DATEPART(YEAR, pubdate) 'YEAR', SUM(S.qty * T.price) 'Total Price'
--	FROM sales AS S
--	LEFT JOIN titles AS T ON S.title_id = T.title_id
--	GROUP BY T.pub_id, DATEPART(YEAR, pubdate)
--)

--SELECT P.pub_name '出版社名稱', PS.YEAR '年', PS.[Total Price] '總銷售金額'
--FROM publishers AS P
--LEFT JOIN pubSales AS PS ON P.pub_id = PS.pub_id;

/*12. 請列出每一個作者的總銷售金額，並依照賣出金額大到小排序 */
--WITH AuthorTitle AS
--(
--SELECT A.au_id, A.au_fname, A.au_lname, T.title_id, T.price
--FROM authors AS A
--LEFT JOIN titleauthor AS TA ON A.au_id = TA.au_id
--LEFT JOIN titles AS T ON TA.title_id = T.title_id
--)

--SELECT A.au_id '作者ID',CONCAT(au_fname,' ',au_lname) '作者姓名', SUM(A.price * S.qty) '總銷售金額'
--FROM AuthorTitle AS A
--LEFT JOIN sales AS S ON A.title_id = S.title_id
--GROUP BY A.au_id, A.au_fname, A.au_lname
--ORDER BY 總銷售金額 DESC;

/*13. 請列出所有出版社的資料(出版社名稱、城市、國家、員工數量) */
--SELECT P.pub_name '出版社名稱', P.city '城市', P.country '國家', COUNT(E.emp_id) '員工數量'
--FROM publishers AS P
--LEFT JOIN employee AS E ON P.pub_id = E.pub_id
--GROUP BY P.pub_id, P.pub_name, P.city, P.country;

/*14. 請查出出版社名稱，其賣的書籍是1991年出版的*/
--SELECT DISTINCT P.pub_name '出版社名稱'
--FROM titles AS T
--JOIN publishers AS P ON T.pub_id = P.pub_id
--WHERE DATEPART(YEAR, pubdate) = 1991;

/*15. 請查出哪幾本書賣出去過(只要顯示書名，不可重複)*/
--SELECT DISTINCT T.title '書名'
--FROM sales AS S
--JOIN titles AS T ON S.title_id = T.title_id;

/*16. 請查出賣出去書過的出版社名稱*/
--SELECT DISTINCT P.pub_name '有賣出書過的出版社名稱'
--FROM sales AS S
--LEFT JOIN titles AS T ON S.title_id = T.title_id
--JOIN publishers AS P ON T.pub_id = P.pub_id

/*17. 請列出 書店編號為7067賣過的所有書*/
/*還有價格、總銷售量、如果總銷售量>=20，請顯示出"銷售良好"，如果<20則顯示出"正常銷售"*/

--WITH temp AS
--(
--SELECT T.title, T.price, S.qty
--FROM sales AS S
--LEFT JOIN stores AS ST ON S.stor_id = ST.stor_id
--LEFT JOIN titles AS T ON S.title_id = T.title_id
--WHERE ST.stor_id = '7067')

--SELECT title '書名', price '價格', SUM(qty) '總銷售量',
--	[銷售狀況] = CASE
--	WHEN SUM(qty) >= 20 THEN '銷售良好'
--	WHEN SUM(qty) < 20 THEN '正常銷售'
--	END
--FROM temp
--GROUP BY title, price


/*18. 列出至少有一本書售出的所有書局的編號和名稱*/
--SELECT DISTINCT ST.stor_id '書局編號', ST.stor_name '書局名稱'
--FROM sales AS S
--LEFT JOIN stores AS ST ON S.stor_id = ST.stor_id;

/*19. 請查出在1991年6月份前(包含六月)出版的所有書名、作者(全名)和出版日期(只會有3個欄位)*/
--SELECT T.title '書名', CONCAT(A.au_fname,' ',A.au_lname) '作者(全名)', T.pubdate '出版日期'
--FROM titles AS T
--LEFT JOIN titleauthor AS TA ON T.title_id = TA.title_id
--JOIN authors AS A ON TA.au_id = A.au_id
--WHERE pubdate <= '1991-06-30';

/*20. 請列出每位作者的姓名及他們出版的書籍數量*/
--SELECT CONCAT(A.au_fname, ' ', A.au_lname) '作者姓名', COUNT(TA.title_id) '出版書籍數量' 
--FROM authors AS A
--LEFT JOIN titleauthor AS TA ON A.au_id = TA.au_id
--GROUP BY A.au_id, A.au_fname, A.au_lname;

/*21. 請列出書籍中前5本版稅(royalty)最高的書籍名稱跟版稅，且介於版稅介於16跟20之間，包含16跟20*/
--SELECT TOP 5 title '書籍名稱', royalty '版稅'
--FROM titles
--WHERE royalty <= 20 AND royalty >= 16
--ORDER BY royalty DESC;

/*22. 請列出書籍中沒有價格的資料*/
--SELECT * 
--FROM titles
--WHERE price IS NULL;

/*23. 請列出哪些書的售價高於其版稅*/
--SELECT *
--FROM titles
--WHERE price > royalty;

/*24. 請查出價格高於平均價格的書名及售價*/
--SELECT title '書名', price '售價'
--FROM titles
--WHERE price > (SELECT AVG(price) FROM titles);

/*25. 請列出沒有 minit 的員工id跟職稱*/
--SELECT E.emp_id, J.job_desc
--FROM employee AS E
--LEFT JOIN jobs AS J ON E.job_id = J.job_id
--WHERE TRIM(minit) = '';