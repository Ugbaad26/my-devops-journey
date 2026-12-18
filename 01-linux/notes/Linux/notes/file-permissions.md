Linux file permissions can be displayed in three different formats **string**, **binary**, and **octal**.

**String format** —  `r` (read), `w` (write), `x` (execute), with `-` meaning no permission.

**Binary format** — each permission is a 0 or 1:

- Permission granted → `1`
- Permission denied → `0`

So `rwx` = `111`, and `---` = `000`
Octal

* Each set of permissions is written as one compact digit (0-7).
* The values are based on powers of 2:
  * Read (r) = 4 (2²)
  * Write (w) = 2 (2¹)
  * Execute (x) = 1 (2⁰)
* Add the values of the permissions that are on.
* Examples: 7 = all permissions (4+2+1), 6 = read + write, 4 = read only.
Add up the values for whichever permissions are granted to get the octal digit.

![alt text](image.png)

Octal File Permissions CHmod Calculator

![alt text](image-1.png)