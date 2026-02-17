Feature: Inventory API tests

Background:
  * url baseUrl

Scenario: Get all menu items
  Given path 'inventory'
  When method GET
  Then status 200
  * def items = response.data
  * assert items.length >= 9
  And match each items contains
    """
    { id: '#present', name: '#present', price: '#present', image: '#present' }
    """

Scenario: Filter by id
  Given path 'inventory/filter'
  And param id = 3
  When method GET
  Then status 200
  And match response ==
    """
    { id: '3', name: 'Baked Rolls x 8', image: 'roll.png', price: '$10' }
    """

Scenario: Add item for non existent id
  Given path 'inventory/add'
  And request { id: '10', name: 'Hawaiian', image: 'hawaiian.png', price: '$14' }
  When method POST
  Then status 200

Scenario: Add item for existent id
  Given path 'inventory/add'
  And request { id: '10', name: 'Hawaiian', image: 'hawaiian.png', price: '$14' }
  When method POST
  Then status 400

Scenario: Try to add item with missing information
  Given path 'inventory/add'
  And request { name: 'Hawaiian', image: 'hawaiian.png', price: '$14' }
  When method POST
  Then status 400
  And match response contains 'Not all requirements are met'

Scenario: Validate recent added item is present in the inventory
  Given path 'inventory'
  When method GET
  Then status 200
  And match response.data contains { id: '10', name: 'Hawaiian', image: 'hawaiian.png', price: '$14' }