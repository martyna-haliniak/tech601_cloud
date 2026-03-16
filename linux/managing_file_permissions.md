# Linux – Managing File Permissions

## What command changes file permissions?

The command used to change file permissions is:

```
chmod
```

Example:

```
chmod 755 file.txt
```

This modifies the **read, write, and execute permissions** for the file.

---

# Who Must the End User Be to Change File Permissions?

To change permissions on a file, the user must be either:

1. **The owner of the file**
2. **The root (superuser)**

The root user can modify permissions on **any file in the system**.

---

# Examples of Setting Permissions

We will use a file called:

```
testfile.txt
```

---

# Set User to read, Group to read + write + execute, and Other to read and write only

Permissions required:

| Entity | Permissions |
|---|---|
| User | read |
| Group | read, write, execute |
| Other | read, write |

Command:

```
chmod u=r,g=rwx,o=rw testfile.txt
```

Resulting permissions:

```
-r--rwxrw-
```

---

# Add execute permissions to all entities

Command:

```
chmod +x testfile.txt
```

This adds **execute permission for User, Group, and Other**.

Equivalent syntax:

```
chmod a+x testfile.txt
```

`a` means **all users**.

---

# Take write permissions away from Group

Command:

```
chmod g-w testfile.txt
```

This removes the **write permission from the group entity**.

---

# Use numeric values to set permissions

Goal:

| Entity | Permissions |
|---|---|
| User | read + write |
| Group | read |
| Other | none |

Numeric values:

| Permission | Value |
|---|---|
| Read | 4 |
| Write | 2 |
| Execute | 1 |

Calculation:

- User → `4 + 2 = 6`
- Group → `4`
- Other → `0`

Command:

```
chmod 640 testfile.txt
```

Result:

```
rw-r-----
```

---

# Useful Commands for Testing on Your Cloud VM

Create a file:

```
touch testfile.txt
```

View permissions:

```
ls -l
```

Change permissions:

```
chmod u=r,g=rwx,o=rw testfile.txt
```

Check again:

```
ls -l testfile.txt
```

---

# Key Commands Summary

| Command | Purpose |
|---|---|
| `chmod` | change file permissions |
| `ls -l` | view permissions |
| `touch` | create a file |
| `chown` | change file owner |