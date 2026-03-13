# Linux – Managing File Permissions

## Does being the owner of a file mean you have full permissions on that file?

No, being the owner of a file does **not automatically give full permissions**.

Permissions in Linux are **explicitly set** using the permission system (`r`, `w`, `x`). Even the owner can only perform actions that the file’s permissions allow.

For example:

```
-r--r--r--
```

The owner can **only read the file**, even though they are the owner. They cannot modify or execute it unless write (`w`) or execute (`x`) permissions are granted.

The owner can usually **change permissions** using the `chmod` command.

---

# User, Group, and Other Permissions

Linux permissions are divided into **three entities**:

| Entity | Meaning |
|------|------|
| User (u) | The owner of the file |
| Group (g) | Users who belong to the file's group |
| Other (o) | All other users on the system |

---

# If you give permissions to the User entity, what does this mean?

User permissions apply **only to the owner of the file**.

The owner can:

- read (`r`)
- write (`w`)
- execute (`x`)

depending on the permissions set.

Example:

```
rw-------
```

The owner can read and write the file, but **no one else can access it**.

---

# If you give permissions to the Group entity, what does this mean?

Group permissions apply to **all users who belong to the file’s group**.

Example:

```
rw-rw----
```

- Owner can read and write
- Group members can read and write
- Other users cannot access the file

Group permissions are useful when **multiple users need shared access to files**.

---

# If you give permissions to the Other entity, what does this mean?

Other permissions apply to **all users who are not the owner and not in the group**.

Example:

```
rw-r--r--
```

- Owner can read and write
- Group can read
- Everyone else can read

This determines **public access on the system**.

---

# Scenario Question

Permissions:

- User → read only
- Group → read and write
- Other → read, write, execute

Permission format:

```
r--rw-rwx
```

You are logged in as the **owner of the file**.

Your permissions are determined by the **User permissions**, not Group or Other.

Therefore:

You will only have **read permission**.

Even though group and other users have more permissions, Linux **only applies the owner permissions first if you are the owner**.

---

# Understanding This ls -l Output

Example:

```
-rwxr-xr-- 1 tcboony staff 123 Nov 25 18:36 keeprunning.sh
```

Breakdown:

## File Type

```
-
```

`-` means it is a **regular file**.

Other examples:

| Symbol | Meaning |
|------|------|
| `-` | regular file |
| `d` | directory |
| `l` | symbolic link |

---

## Permissions

```
rwxr-xr--
```

Split into three sections:

```
rwx   r-x   r--
user  group other
```

Meaning:

| Entity | Permissions |
|------|------|
| User | read, write, execute |
| Group | read, execute |
| Other | read only |

---

## Owner

```
tcboony
```

The owner of the file is **tcboony**.

---

## Group

```
staff
```

The file belongs to the **staff group**.

Any user in the **staff group** gets the group permissions.

---

## Number of Links

```
1
```

This shows how many **hard links** point to this file.

---

## File Size

```
123
```

The file size is **123 bytes**.

---

## Last Modified Date

```
Nov 25 18:36
```

The file was last modified on **November 25 at 18:36**.

---

## File Name

```
keeprunning.sh
```

The `.sh` extension indicates it is a **shell script**.

Since the owner has `x` permission, the script can be executed.

Example command:

```
./keeprunning.sh
```

---

# Commands to Test on Your EC2 VM

Create a test file:

```
touch testfile.txt
```

Check permissions:

```
ls -l
```

Change permissions:

```
chmod 744 testfile.txt
```

Check again:

```
ls -l
```

You should see something like:

```
-rwxr--r-- 1 ubuntu ubuntu 0 Mar 13 testfile.txt
```

Try removing permissions:

```
chmod 400 testfile.txt
```

This makes the file **read-only for the owner**.

---

# Useful Permission Commands

| Command | Purpose |
|------|------|
| `ls -l` | view file permissions |
| `chmod` | change file permissions |
| `chown` | change file owner |
| `chgrp` | change file group |
| `groups` | show groups for current user |




# Linux File Permission Numbers

Linux permissions can be represented using **numbers instead of letters**.

Each permission has a numeric value:

| Permission | Value |
|---|---|
| Read (r) | 4 |
| Write (w) | 2 |
| Execute (x) | 1 |

Permissions are calculated by **adding the values together**.

---

## Common Permission Combinations

| Number | Permission | Meaning |
|---|---|---|
| 7 | rwx | read, write, execute |
| 6 | rw- | read, write |
| 5 | r-x | read, execute |
| 4 | r-- | read only |
| 3 | -wx | write, execute |
| 2 | -w- | write only |
| 1 | --x | execute only |
| 0 | --- | no permissions |

---

## Example

```
chmod 755 file
```

Breakdown:

| Entity | Number | Permission |
|---|---|---|
| User | 7 | rwx |
| Group | 5 | r-x |
| Other | 5 | r-x |

Resulting permission string:

```
rwxr-xr-x
```

