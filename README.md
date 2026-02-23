# PanManager: Order and Inventory Management

## Group Members L4-OMD-6

1. Gamito Moreno, Carlos
2. Godoy Nava, Moises Guillermo
3. Copete Jiménez, Javier
4. Trujillo Ramos, Antonio

## 1. Problem Introduction

The goal is to introduce an application from which users can log in with different user types. On one hand, there are customers, who access a catalogue of available products from which they can place orders for a specific day. Regarding the bakery's own users, there is a manager, who has access to the product and ingredient inventory and to orders, in order to efficiently manage their production. The second bakery user is the delivery driver, who has access to the orders that need to be delivered, being able to see the delivery address of each order to carry out an efficient distribution.

Currently, the business handles all sales, orders, and inventory by hand, so the introduction of this system is expected to be an effective solution to this problem, making these management tasks much faster and more convenient.

## 2. Glossary of Terms

- **Customer**: User with a delivery address who can place orders for various products.
- **Manager**: User who manages orders and inventory.
- **Ingredients**: Elements used in the production of a product.
- **Inventory**: Set of products and ingredients available for sale/production.
- **Order line**: Includes information about a selected product such as quantity and unit price.
- **Order**: Composed of order lines, as well as the total price, placed by a customer for a specific date.
- **Product**: Name and price of the product to be added to an order.
- **Delivery driver**: User who can access orders to check which ones must be delivered.
- **User**: Person who registers with an email and password.

## 3. System Overview

The proposed management system aims to centralise and automate the administration of orders placed between customers and the business, as well as to efficiently manage resources. This is achieved through a database where all details related to orders, products, inventories, and sales history are recorded, enabling more efficient and organised control.

### 3.1. General Requirements

### R.G.01 Order Requests
As a manager,
I want orders to be placeable online,
to make it easier for customers to purchase products.

### R.G.02 User and Customer Management
As a system administrator,
I want to manage the data of users and customers,
to maintain efficient and up-to-date control of the people involved in the buying and selling process.

### R.G.03 Order Registration and Tracking
As a manager,
I want to register and track the status of orders,
to ensure that products are delivered on time and in the correct conditions.

### R.G.04 Inventory Control
As an inventory manager,
I want to manage the product inventory,
to ensure there is sufficient stock and avoid shortages or overstock.

### R.G.05 Efficient Communication
As a system user,
I want to be able to communicate efficiently with the parties involved in the buying and selling process,
to resolve doubts or issues quickly and ensure the smooth running of the process.

### 3.2. System Users

- **Manager**: User whose purpose is to consult and manage orders and review the inventory status.
- **Delivery driver**: User whose function is to review the orders that need to be delivered each day.
- **Customer**: User who must be able to browse available products and place orders for them.

## 4. Requirements Catalogue

### 4.1. Functional Requirements

### R.F.01. Ingredient Expiry Alert
As a manager,
I want to receive a mobile notification for ingredients that are within 1 week of their expiry date,
to use them as soon as possible and avoid having to discard them.

#### **Acceptance Tests**:
- A notification is received on the mobile when an ingredient is within 1 week of its expiry date.
- No notification is received if the ingredient is not within 1 week of its expiry date.

### R.F.02. Product Listing
As a manager,
I want to have a real-time listing of products,
to monitor availability.

#### **Acceptance Tests**:
- A listing of available products is requested and all products and their quantities are displayed.
- If values such as quantity are modified or new products are added, these changes are reflected when the list is requested again.
- If a product is deleted, it does not appear when the list is requested again.

### R.F.03. Ingredient Shortage
As a manager,
I want to receive a mobile notification listing the products that cannot be manufactured,
to restock ingredients.

#### **Acceptance Tests**:
- A list is received with the products whose ingredients are insufficient for their production.
- If there are enough ingredients for the production of all products, no list will be received.

### R.F.04. Product Viewing
As a customer,
I want to see the catalogue with images and descriptions,
to decide what to buy.

#### **Acceptance Tests**:
- When starting an order, all available products will be displayed along with their image and description.
- If a product is unavailable, it will not be shown to the customer when placing an order.

### R.F.05. Online Order Placement
As a customer,
I want to place orders online,
to collect them or have them delivered to my address.

#### **Acceptance Tests**:
- Upon completing the order, the customer will be able to choose between home delivery or in-person collection.
- If an order with 0 or fewer products is attempted, an error will occur (R.N.01).
- If the delivery date is less than 32 hours from the time the order is placed, an error will occur (R.N.03).
- If the delivery address is outside the province of Seville, an error will occur (R.N.06).
- If an order of more than 100 products is attempted, an error will occur (R.N.07).

### R.F.06. Surplus Products
As a manager,
I want to receive a list of products that are no longer in optimal condition for sale,
to donate them to social canteens.

#### **Acceptance Tests**:
- A list of products not in optimal condition is requested and only those products are displayed.
- When requesting the list, products that are in good condition will not appear.
- When the donation of said products is completed, they must be removed from the list and will not appear when the list is requested again.

### R.F.07. Discard Ingredient
As a manager,
I want to receive a list of expired ingredients,
to discard them.

#### **Acceptance Tests**:
- A notification is received on the mobile when an ingredient has expired.
- No notification is received when an ingredient has not expired.

### R.F.08. View Sales History
As a manager,
I want to have a listing of the online sales history available at all times,
to maintain better control.

#### **Acceptance Tests**:
- A list of completed orders is requested and all orders are displayed with their products and total price.
- If new orders are completed, they will appear when the list is requested again.
- If an order is deleted, it does not appear when the list is requested again.

### R.F.09. Cancel Order
As a customer,
I want to be able to cancel my order,
to be able to change my mind about my purchase.

#### **Acceptance Tests**
- If the order is cancelled, it will be deleted.
- If cancellation is attempted less than 24 hours before the delivery date, an error will occur (R.N.02).

### R.F.10 Add Product
As a manager,
I want to be able to add new products,
to expand the offering.

#### **Acceptance Tests**
- If a new product is added, it will appear in the product listing.
- The price of a product cannot be negative (R.N.04).

### R.F.11 Change Product Availability
As a manager,
I want to be able to change the availability of products,
to decide which products to sell and which not to at any given time.

#### **Acceptance Tests**
- If a product that is available for sale is changed to unavailable, it cannot be added to an order until its availability is changed back.

### R.F.12 Modify Product Information
As a manager,
I want to be able to modify product information,
to address any changes that occur.

#### **Acceptance Tests**
- If the information about a product is modified, this change will be reflected for all users.

### R.F.13 Create User
As a customer,
I want to be able to register,
to be able to place orders.

#### **Acceptance Test**
- Once the customer registers successfully and accesses their account, they will be able to place orders.

### 4.1.1. Information Requirements

### R.I.01. Order Information

As a manager,
I want to have all relevant information about orders available, to be able to manage them properly.
Required information:
- Customer: Name, contact details (phone or email) and address of the customer for each order.
- Ordered Products: A list of the requested products, with details such as product name, quantity ordered and unit price.
- Order Date: The date on which the order was placed, to keep a clear record and be able to organise deliveries.
- Order Status: Current status of the order (pending, in preparation, delivered), to have real-time visibility of its progress.
- Estimated Delivery Date: The estimated date for delivering the order to the customer, allowing all parties involved to coordinate timing.

#### **Acceptance Tests**:
- When consulting a customer's information, their name, address, and contact details must be displayed correctly.
- When consulting an order, a list of the ordered products must be viewable, with their names, quantities, and corresponding prices.
- It is possible to obtain a list of orders placed on a specific date, along with their order date, current status, and estimated delivery date.
- The system must allow consultation of order statuses and display of the estimated delivery date.

### R.I.02. Customer Information

As a customer,
I want to be able to access all the necessary information about my orders, to manage the orders I have placed.
Required information:
- Order Date: The date on which the order was placed, to keep a clear record and be able to organise deliveries.
- Order Status: Current status of the order (pending, in preparation, delivered), to have real-time visibility of its progress.
- Estimated Delivery Date: The estimated date for delivering the order to the customer, allowing all parties involved to coordinate timing.

#### **Acceptance Tests**:
- It is possible to obtain a list of orders placed on a specific date, along with their order date, current status, and estimated delivery date.
- The system must allow consultation of order statuses and display of the estimated delivery date.
- Customers must be able to access their past order history, with details such as products purchased, quantities, dates, and total spent, in order to track their purchases and easily repeat orders.

### R.I.03. Product Information
As a manager,
I want to have all details about the products offered available, to organise the inventory.
Required information:
- Ordered Products: A list of the requested products, with details such as product name, quantity ordered and unit price.

#### **Acceptance Tests**:
- When consulting an order, a list of the ordered products must be viewable, with their names, quantities, and corresponding prices.

### 4.1.2. Business Rules

### R.N.01. Order Cancellation with Prior Notice
- A user will not be able to request cancellation of their order if they do not do so more than 24 hours before delivery, meaning an order cannot be cancelled the day before its delivery.

#### **Acceptance Tests**:
- If cancellation of an order is attempted 24 hours or less before its delivery, a notice will appear stating it is too late to cancel, preventing the deletion of said order.

### R.N.02. Order Request with Prior Notice
- A user will not be able to request an order if they do not do so more than 36 hours before the selected delivery date.

#### **Acceptance Tests**:
- If a delivery date is selected that is 36 hours or less from the moment the order is being placed, a message will appear warning that the date is too close to the selected delivery date.

### R.N.03. Price
- The unit price of a product cannot be negative.

#### **Acceptance Tests**:
- If an attempt is made to assign a price of less than 0 to a product, a notice will appear preventing the operation from proceeding.

### R.N.04. Location
- Orders will only be delivered to addresses within Seville, so customers wishing to place an order from another province will not be served.

#### **Acceptance Tests**:
- If the specified delivery address does not belong to the province of Seville, an error message will appear and the order cannot be confirmed.

### R.N.05. Maximum
- No more than 100 products can be added to a single order.

#### **Acceptance Tests**:
- Once 100 products have been reached in the order, a notice will appear stating that the product limit has been reached and the option to add more products to the order will be disabled.

### R.N.06. Unique Email Addresses
- An email address can only be registered by a single user.

#### **Acceptance Tests**:
- If a user attempts to register with an email address that is already in use, a notice will appear stating that said email is already in use, preventing the user's registration.

### 4.2. User Story Map (optional)

### 4.3. Non-Functional Requirements (optional)

### R.N.F.01. Waiting Time
As a manager,
I want a customer not to have to wait more than half an hour for their order to change from pending status to Confirmed/Cancelled,
to guarantee a quick response to consumers.

### R.N.F.02. Product Condition
As a manager,
I want the product delivered to the consumer to be in optimal condition, and for that reason not too much time should pass between when it is made and when it is delivered,
to ensure customers receive a quality product.

### R.N.F.03. Security
As a customer,
I want my orders to be private, so a username and password will be used for authentication,
to guarantee the privacy of my orders, address, etc.

### R.N.F.04. Performance
As a customer,
I want my orders to be private, so a username and password will be used for authentication,
to guarantee the privacy of my orders, address, etc.

### R.N.F.05. Data Integrity
As a manager,
I want to ensure that stored data is accurate, consistent, and reliable, through the implementation of appropriate constraints and validations,
to avoid providing false information.

### R.N.F.06. Scalability
As a manager,
I want to allow the database to grow,
to adequately handle an increase in the volume of orders and products.

### R.N.F.07. Password
As a manager,
I want to ensure the security of user data,
through the implementation of a restriction whereby passwords must be at least 8 characters in length,
to guarantee the security of my users' accounts.

-- end of deliverable 1 --

## 5. Conceptual Model

### 5.1. UML Class Diagrams

![Flow diagram](./PANADERIA.drawio.png)

### 5.2. Test Scenarios

Customer Pepito registers with an email and phone number. Pepito places an order on 04/11/2024, with a delivery date of 15/11/2024, to the address C/Calle1. The order contains 5 units of pan1 at €2.00, and 10 units of pan2 at €3.00, giving a total price of €40. Both products are made from the ingredient "flour", whose expiry date is 01/01/2025; additionally, a quantity available for sale/use is recorded for each product and ingredient. On the other hand, delivery driver Mario, another registered user with an email, who has a salary, will deliver the order on the established date. The current order status is InPreparation, and it is therefore waiting to be dispatched.

![Flow diagram](./escenarioPanaderia.drawio.png)

## 6. Traceability Matrices

- Traceability matrix between conceptual model elements and requirements.

|      | Customer | Delivery Driver | Order | Order Line | Product | Ingredient |
|------|----------|-----------------|-------|------------|---------|------------|
| RI-1 | X        |                 | X     |            |         |            |
| RI-2 | X        |                 | X     |            |         |            |
| RI-3 |          |                 | X     |            | X       |            |
| RF-1 |          |                 |       |            |         | X          |
| RF-2 |          |                 |       |            | X       |            |
| RF-3 |          |                 |       |            | X       | X          |
| RF-4 | X        |                 |       |            | X       |            |
| RF-5 | X        |                 | X     |            |         |            |
| RF-6 |          |                 |       |            |         | X          |
| RF-7 |          |                 |       |            |         | X          |
| RF-8 |          |                 | X     |            |         |            |
| RF-9 | X        |                 | X     |            |         |            |
| RF-10|          |                 |       |            | X       |            |
| RF-11|          |                 |       |            | X       |            |
| RF-12|          |                 |       |            | X       |            |
| RF-13| X        |                 |       |            |         |            |
| RN-1 |          |                 | X     | X          |         |            |
| RN-2 |          |                 | X     |            |         |            |
| RN-3 |          |                 |       |            | X       |            |
| RN-4 | X        | X               |       |            |         |            |
| RN-5 |          |                 | X     | X          |         |            |
| RN-6 | X        | X               |       |            |         |            |




| TRIGGERS             | RN-1   | RN-2   | RN-3   | RN-4   | RN-5   | RN-6   |
|:---------------------|:-------|:-------|:-------|:-------|:-------|:-------|
| cancellationRestricted |  X   |        |        |        |        |        |
| requestRestricted    |        |   X    |        |   X    |        |        |
| maximumUnits         |        |        |        |        |   X    |        |

| CONSTRAINTS          | RN-1   | RN-2   | RN-3   | RN-4   | RN-5   | RN-6   |
|:---------------------|:-------|:-------|:-------|:-------|:-------|:-------|
| negativePrice        |        |        |   X    |        |        |        |
| maximumUnits         |        |        |        |        |   X    |        |
| uniqueEmail          |        |        |        |        |        |   X    |



## 7. Relational Model in 3NF

- Customers(!id, @email, name, phone)
- DeliveryDrivers(!id, @email, name, salary, schedule)
- Products(!id, @name, price, quantity)
- Ingredients(!id, @name, expiryDate, quantity)
- ProductIngredients(!id, @(#ingredientId, #productId), #ingredientId, #productId)
- Orders(!id, #deliveryDriverId, #customerId, deliveryDate, status, address, orderDate, totalPrice)
- OrderLines(!id, @(#orderId, #productId), #orderId, #productId, units, unitPrice)

### 7.1. Justification of the Hierarchy Transformation Strategy

For the hierarchies of Person and Resources, we have opted for the second strategy, resulting in 2 tables for each hierarchy (Customers, DeliveryDrivers, Products, and Ingredients), as this gives us the fewest possible tables without having attributes with a "Null" value.


## References

Course lecture notes:
- T4. Requirements.
- T5. Introduction to Conceptual Modelling.
- T6. Introduction to Databases and Relational Modelling.
- T7. Normalisation.
- T8. Conceptual Model to Relational Model Transformations.
- T10. Introduction to SQL.
- T11. Advanced SQL.
- Laboratory

MariaDB Manual:
- https://mariadb.com/kb/es/mariadb-spanish/