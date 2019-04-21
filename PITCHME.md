# D is for (De)serialization
### Steven Schveighoffer

---

# A Payroll Story

@ul

- In the fall of 2016, our HR manager gave her notice.
- One of the duties that could not be neglected was running Payroll
- Who could do such a task?

@ulend

---

Payroll man!
![](assets/img/payrollman1.jpg)

---

Payroll man!
![](assets/img/payrollman2.jpg)

---

# The Moral
@ul

- "You have a computer, why not use it?"
- Use computers for everything they are good at

@ulend

---

# D Serialization

---?code=serialize/serialize1.d&lang=d&title=A Simple Example
 
@[3-7]()
@[9-11](Initialize Record)
@[5,12](Parse integer field)
@[6,13](Parse string field)
@[14](Return)
@[](Does it work?)

---

# A Generative Approach
@ul
- static foreach
- `__traits`/`std.traits`
- `static if`
@ulend

---?code=serialize/serialize2.d&lang=d&title=A Generative Approach

@[3-7](Same definition)
@[9-11](Initialize Record)
@[12](Import some generative magic)
@[13](Get all the field member names)
@[15](Assign the field to...)
@[15-16](The exact conversion expected)
@[9-18](The whole function)

---?code=serialize/serialize3.d&lang=d&title=A More complicated case

@[3-14](Enums and types)
@[16-20](Enums and Types)
@[22-31](More complex, more convenient)
@[33-35](Declare the result)
@[24-25,36-37](Same as before)
@[26,38-39](Need to parse this as an integer)
@[27,40-43](Parse as location_x, location_y)
@[28,44-46](Only store comment if present)
@[29,48-52](Comma-seperated map parsing)
@[30,53](avoid keyword collision)
@[33-53](Can you spot the bug?)
@[16-20](Now do you see it?)

---

# More generative approach

@ul
- User Data Attributes (UDAs) instead of comments
- Compiler can react to them, just like we reacted to the comments.
@ulend

---?code=serialize/serialize4-1.d&lang=d&title=Replace comments with UDAs
---?code=serialize/serialize4-2.d&lang=d&title=Replace comments with UDAs
---?code=serialize/serialize4-3.d&lang=d&title=Replace comments with UDAs
---?code=serialize/serialize4-4.d&lang=d&title=Replace comments with UDAs
---?code=serialize/serialize4-5.d&lang=d&title=Replace comments with UDAs
---?code=serialize/serialize4-final.d&lang=d&title=Replace comments with UDAs
