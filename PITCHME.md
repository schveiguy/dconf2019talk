# @color[red](D) is for (De)serialization
### Steven Schveighoffer

---

# Payroll!!!

@ul

- In the fall of 2016, our HR manager gave her notice.
- Needed someone to handle Payroll
- Who could do such a task?

@ulend

---

### Payroll man!

@img[clean-img span-40](assets/img/payrollman1.png)

@snap[west span-20]
@box[bg-gold text-white rounded box-padding fragment](2 + 2 = 4)
@snapend

@snap[east span-35]
@img[clean-img fragment](assets/img/basic-flowchart.jpg)
@snapend

---

### Payroll man!

@img[clean-img span-40](assets/img/payrollman2.png)

@snap[west span-20]
@box[bg-gold text-white rounded box-padding](2 + 2 = 4)
@snapend

@snap[east span-35]
@img[clean-img](assets/img/basic-flowchart.jpg)
@snapend

---
# Steps for Payroll

---

## 1. Payroll Timesheet

@ul
- Print one at the start of every payroll
- Sorted intuitively by department
- Record hours
- Record changes
- Record sales commissions
@ulend

---

@img[clean-img span-80](assets/img/payroll_worksheet.png)

---

### 2. Individual Timesheets

@ul
- Time started and stopped each task
- Hours for each task
- Total hours for day
- Drive time (am/pm)
- Total hours for week (regular and overtime)
- Overnights
@ulend
---

@img[clean-img span-80](assets/img/timesheet-1.jpg)
---

@img[clean-img span-80](assets/img/timesheet-2.jpg)

---
### 3. Punchcards

@ul
- Office employees use RFID punchcards
- But must also manually write them down (because the system isn't perfect)
- Shore up punch card log with written data
@ulend

---

### 4. Prevailing Wage

@ul
- Certain jobs are paid at a "prevailing wage"
- Wage sheet obtained from the state
- Different rates for different jobs
- All info goes onto payroll timesheet.
@ulend

---

### 5. Enter data

@ul

- Copy all data from the payroll timesheet to the web site
- Double check all numbers by adding on a calculator!
- Adjust anything that needs adjusting (salary, tax witholdings, etc)

@ulend

---

### 6. Other stuff

@ul
- Commissions
- Time off report
- Run post-payroll reports
- Print everything, put in a folder
@ulend

---

### 6. Other stuff
@ul
- Separate folder for each PW job
- Extract 401k report from payroll system
- Update 401k CSV file... BY HAND
- 401k loan updates
@ulend

---

### 6. Oh God it keeps going
@ul
- Print 401k report for separate folder
- Send commission sheets to salespeople
- Certified payroll
- Print out timesheet for next payroll
@ulend

---

### Time needed to prepare payroll

@box[bg-orange text-white fragment](3-4 days)

### @css[fragment](Time available to prepare payroll)

@box[bg-gray text-red fragment](2 days)

---

# The Moral
@ul

- "You have a computer, why not use it?"
- Use computers for everything they are good at

@ulend

---

@snap[north span-100]
## Timecard App
@snapend

@snap[west span-50]
@img[clean-img span-50](assets/img/tcapp1.png)
@snapend

@snap[midpoint span-50]
@img[clean-img span-50](assets/img/tcapp2.png)
@snapend

@snap[east span-30 text-08]
@ul
- No more time math
- Always have it with them
- Links to jobs in our tracking system
- Replace unreliable punchcard system
@ulend
@snapend
---

## Payroll Timesheet

@ul
- Use Excel to track everything instead of paper
- VBA macro to generate CSV for upload to payroll system
- No more clunky transfer, one button push
- All totals calculated instantly.
@ulend
---

# D Serialization

@css[fragment](You have a computer, why not use it?)

---

# D Serialization

You have a ~~computer~~ @color[red](D Compiler), why not use it?

---

A Simple Example

@code[d](serialize/serialize1.d)
 
@[3-7]()
@[9-11](Initialize Record)
@[5,12](Parse integer field)
@[6,13](Parse string field)
@[14](Return)
@[1-15](Does it work?)

---

# A Generative Approach
@ul
- `static foreach`
- `__traits`/`std.traits`
- `static if`
@ulend

---

A Generative Approach

@code[d zoom-07](serialize/serialize2.d)

@[3-7, zoom-12](Same definition)
@[9-11, zoom-12](Initialize Record)
@[12, zoom-12](Import some generative magic)
@[13-14,17, zoom-12](Get all the field member names)
@[15, zoom-12](Assign the field to...)
@[15-16, zoom-12](The exact conversion expected)
@[9-18, zoom-12](The whole function)

---
A More complicated case

@code[d zoom-07](serialize/serialize3.d)

@[3-14](Enums and Types)
@[16-20](Enums and Types)
@[22-31](More complex, more convenient)
@[33-35](Declare the result)
@[24-25,36-37](Same as before)
@[26,38-39](Need to parse this as an integer)

---
A More complicated case

@code[d zoom-07 code-reveal-fast](serialize/serialize3-2.d)

@[27,36-39](Parse as location_x, location_y)

---
A More complicated case

@code[d zoom-07 code-reveal-fast](serialize/serialize3-3.d)

@[28,38-40](Only store comment if present)

---
A More complicated case

@code[d zoom-07 code-reveal-fast](serialize/serialize3-4.d)

@[29,36-40](Comma-seperated map parsing)

---

A More complicated case

@code[d zoom-07 code-reveal-fast](serialize/serialize3-4.d)

@[30,41](avoid keyword collision)

---

@code[d zoom-07 code-reveal-fast](serialize/serialize3.d)

@[38-53](Can you spot the bug?)

---

@code[d zoom-07 code-reveal-fast](serialize/serialize3-5.d)

@[16-20,27-30](How about now?)

---

# More generative approach

@ul
- User Data Attributes (UDAs) instead of comments
- Compiler can react to them, just like we react to the comments.
@ulend

---

Replace comments with UDAs
@code[d](serialize/serialize4-1.d)

---

Replace comments with UDAs
@code[d code-reveal-fast](serialize/serialize4-2.d)

@[6-7](You can pass types to UDAs)

---

Replace comments with UDAs
@code[d code-reveal-fast](serialize/serialize4-3.d)

@[9-10](And lambdas)

---

Replace comments with UDAs
@code[d code-reveal-fast](serialize/serialize4-4.d)

@[12-13](Simple tag)

---

Replace comments with UDAs
@code[d code-reveal-fast](serialize/serialize4-5.d)

@[15-16](Pass a normal function)

---

Replace comments with UDAs
@code[d code-reveal-fast](serialize/serialize4-final.d)

@[18-19](and so on...)
@[1-20, zoom-06](The result)

---

# The Generative Function

@ul
- React to each member's UDAs
- Use all available knowledge -- member name, etc.
@ulend

---

Generative serialization

@code[d zoom-07](serialize/serialize5.d)

@[1-5](Begins the same as our other functions)
@[6-7](use NORMAL foreach?)
@[8-12](skip members if they are optional and not present)
@[13-17](skip members if some predicate says we should)
@[18-22](custom function to proceess the data from the row)
@[23](Otherwise, we are going to read it normally, but...)
@[24-30](Use the correct type for reading)
@[31-35](Check for an override of the name in the DB)
@[36-37](Do the actual read)
@[41-42](After the loop, return the result)

---

## Generative vs. Manual

@ul
- 41 lines (Generative) vs. 21 (Manual)
- Generative version DRYer than Manual
- Generative version does not need updating when struct updates
- Generative tends to compile if correct
- Manual function bugs tend to be more subtle
@ulend

---

## Mixins and CTFE

@ul
- String manupulation in D is strong, and mostly available for CTFE
- You truly can generate code!
- More difficult to follow
- More difficult to debug
- Allows for modular usage
@ulend

---

# Other languages

---

## Java

@ul
- Statically compiled
- Supports generics, but not templates
- Strong Runtime Type Info
@ulend

---

```Java
public interface Serializable {}
```

@ul
- Java uses reflection for introspection
- Serializable interface is just a tag
- There are some hooks, but not statically defined.
- Optimization must rely on JIT
@ulend

---

```Java
public interface Externalizable extends java.io.Serializable {
    void writeExternal(ObjectOutput out) throws IOException;
    void readExternal(ObjectInput in) throws IOException,
                                      ClassNotFoundException;
}
```

@ul
- Roll-your-own!
- Infinitely customizable!
- You get to write all the boilerplate!
@ulend

---

### Other Java solutions

@ul
- JAXB - use annotations to instruct the serialization to XML
- JSON-P - manually transform your class into JSON using calls
- Other external libraries (e.g. protocol buffers)
@ulend

---

## Dynamic Languages

---

### Everything is a Variant!

@ul
- Reflection is mandatory, objects are dynamic at runtime
- Because types don't matter, everything is serializable
- Class type selection (for member functions) is the only tricky part
@ulend


---

## C/C++

@ul
- Generative template capabilities
- But not as useful introspection capabilities!
- No good way to loop through members
@ulend

---

@snap[north span-100]

### Traditional serialization

@snapend

@snap[middle span-100]

@code[c++ zoom-09](cpparchive/archive1.cpp)

@snapend

---

@snap[north span-100]
### Traditional serialization
@snapend

@snap[west span-55]
@code[c++ code-max zoom-06](cpparchive/archive1.cpp)
@snapend

@snap[east span-40 text-07]
@ul
- Abstracts what the archiver does
- You define how to serialize all the members
- Focused more on supporting multiple formats than eliminating boilerplate
@ulend
@snapend

---
## What about C?

@ul
- No introspection capabilities, but has preprocessor!
- Most projects focused on serialization format, not ease of use
@ulend

---

# IOPipe and JSON Serialization

---

## JSON Tokenizer
@ul
- Processor that provides JSON items out of an iopipe stream
- Direct access to data from the stream
- No intermediate objects
@ulend

---

Demo of tokenizer

@code[d](jiotest/source/app.d)

@[1-5](Declare a message (input iopipe))
@[6](Create a tokenizer for that iopipe)
@[5,7-8](The object starts!)
@[5,9-13](First member and colon)
@[5,14-16](The first member's value)
@[17-18](And we can continue parsing data)

---

## Deserialization
