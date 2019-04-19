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
@[](Anyone Spot the bug?)
