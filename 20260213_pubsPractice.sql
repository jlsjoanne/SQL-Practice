USE pubs

/*練習1*/
/*1. 獲取 employee 表中所有員工的首字母縮寫(minit)、名字(lname)和姓氏(fname)*/
--SELECT e.minit, e.lname, e.fname
--FROM employee AS e

/*2.查詢 authors 表中所有作者的 au_id、au_lname 和 au_fname，並按 au_lname 排序*/
--SELECT au_id, au_lname, au_fname
--FROM authors
--ORDER BY au_lname

/*3. 從 titles 表中選取所有以「The」開頭的書名。*/
--SELECT title
--FROM titles
--WHERE title LIKE 'The%'

/*4. 查詢 employee & jobs表中職稱(job_desc)包含「Manager」的員工Id*/
--SELECT e.emp_id
--FROM employee AS e
--JOIN jobs AS j ON e.job_id = j.job_id
--WHERE j.job_desc LIKE '%Manager%'

/*5. 獲取 publishers 表中所有出版社的 pub_name 和 country*/
--SELECT pub_name, country
--FROM publishers

/*6. 從 sales 表中選取 ord_num 為 'QA7442.3' 的訂單信息*/
--SELECT *
--FROM sales
--WHERE ord_num LIKE 'QA7442.3'

/*7. 查詢 roysched 表中所有以 royalty 降序排列的信息*/
--SELECT *
--FROM roysched
--ORDER BY royalty DESC

/*8. 獲取 titles 表中 price 大於等於 $20 的所有書名(title)和價格(price)*/
--SELECT title, price
--FROM titles
--WHERE price > 20

/*9. 查詢 employee 表中入職時間在 1991 年的員工姓名*/
--SELECT CONCAT(fname, ' ', lname) 'Name'
--FROM employee
--WHERE DATEPART(YEAR,hire_date) = 1991

/*10. 獲取 titles 表中銷量(ytd_sales)最高的書名*/
--SELECT TOP 1 title
--FROM titles
--ORDER BY ytd_sales DESC

/*11. 從 publishers 表中選取所有國家為「USA」或「France」的出版社*/
--SELECT *
--FROM publishers
--WHERE country = 'USA' OR country = 'France'

/*12. 統計 job 表中職位種類的數量*/
--SELECT COUNT(*) 'job count'
--FROM jobs

/*13. 查詢 publishers 表中 pub_name 包含「book」的出版社*/
--SELECT *
--FROM publishers
--WHERE pub_name LIKE '%book%'

/*????14. 查詢 employee 表中員工編號在 '0736' 到 '1389' 之間的員工信息 */
--SELECT *
--FROM employee
--WHERE emp_id BETWEEN '0736' AND '1389'

/*練習2*/
/*1. 查詢所有書目的書名、作者姓名和出版社名稱。*/
--SELECT t.title, CONCAT(a.au_fname, ' ', a.au_lname) 'Author Name', p.pub_name
--FROM titles AS t
--LEFT JOIN titleauthor AS tAnda ON t.title_id = tAnda.title_id
--LEFT JOIN authors AS a ON tAnda.au_id = a.au_id
--LEFT JOIN publishers AS p ON t.pub_id = p.pub_id

/*2. 查詢每個出版社出版的書籍數量*/
--SELECT p.pub_id, COUNT(t.title_id) 'books amount'
--FROM publishers AS p
--JOIN titles AS t ON p.pub_id = t.pub_id
--GROUP BY p.pub_id

/*3. 查詢每本書的銷量及售價*/
--SELECT title_id, title, ytd_sales, price
--FROM titles

/*4. 查詢每位作者的姓名及他們出版的書籍數量*/
--SELECT CONCAT(au.au_fname,' ',au.au_lname) 'Author Name', COUNT(t.title_id) 'published amount'
--FROM titles AS t
--JOIN titleauthor AS tau ON t.title_id = tau.title_id
--JOIN authors AS au ON tau.au_id = au.au_id
--GROUP BY au.au_fname, au.au_lname

/*5. 查詢所有員工的名字、部門和職位*/
--SELECT CONCAT(e.fname, ' ',e.lname) 'Employee Name', p.pub_name, j.job_desc
--FROM employee AS e
--JOIN jobs AS j ON e.job_id = j.job_id
--JOIN publishers AS p ON e.pub_id = p.pub_id

/*6. 查詢每個部門的平均工資*/
--SELECT p.pub_name, AVG(e.job_lvl) 'Avg salary'
--FROM employee AS e
--JOIN publishers AS p ON e.pub_id = p.pub_id 
--GROUP BY p.pub_id, p.pub_name


/*7. 查詢價格高於平均價格的書名及售價*/
--SELECT title, price
--FROM titles
--WHERE price > (SELECT AVG(price) FROM titles)

/*8. 查詢在 1991 年出版的所有書名、作者和出版日期*/
--SELECT t.title, CONCAT(au.au_fname,' ',au.au_lname) 'Author Name', t.pubdate
--FROM titles AS t
--JOIN titleauthor AS tau ON t.title_id = tau.title_id
--JOIN authors AS au ON tau.au_id = au.au_id
--WHERE DATEPART(YEAR, t.pubdate) = 1991

/*9. 查詢每本書收取的最高版稅*/
--SELECT t.title_id, t.title, MAX(r.royalty) 'Max royalty'
--FROM titles AS t
--JOIN roysched AS r ON t.title_id = r.title_id
--GROUP BY t.title_id, t.title

/*10. 查詢著有多本書的作者姓名*/
--SELECT CONCAT(au.au_fname,' ',au.au_lname) 'Author Name'
--FROM authors AS au
--JOIN titleauthor AS tau ON au.au_id = tau.au_id
--GROUP BY au.au_fname, au.au_lname
--HAVING COUNT(tau.title_id) > 1

/*11. 查詢所有的折扣信息*/
--SELECT *
--FROM discounts

/*12. 查詢哪些書的售價高於其版稅*/
--SELECT title
--FROM titles
--WHERE price > royalty

/*13. 查詢每本書的全部版稅信息*/
--SELECT r.title_id, t.title, r.lorange, r.hirange, r.royalty
--FROM titles AS t
--JOIN roysched AS r ON t.title_id = r.title_id

/*14. 查詢各個城市的書店名稱*/
--SELECT city, stor_name
--FROM stores

/*15. 查詢各部門的員工人數*/
--SELECT p.pub_name, COUNT(e.emp_id) 'Employee Amount'
--FROM employee AS e
--JOIN publishers AS p ON e.pub_id = p.pub_id
--GROUP BY p.pub_id, p.pub_name