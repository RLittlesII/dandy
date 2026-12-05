Feature: Allergen list
  As the owner of an allergic dog
  I want every source's allergen names translated to one list I recognise
  So that the dog's watch list and the day's readings can be compared without me

  Rule: Lookups and name resolution follow the list and its mappings

    Background:
      Given the allergen list holds the group "Tree pollen" with the species "Birch" and "Oak"
      And the allergen list holds the group "Catkin trees" with the species "Birch" and "Alder"
      And the allergen list holds the species "Ragweed", in no group
      And source "Alpha" names birch "Birch", tree pollen "Tree" and ragweed "Ragweed"
      And source "Beta" names birch "birch_pollen" and ragweed "ragweed_pollen"

    @ALG-NGAPCE
    Scenario: Every allergen has one display name
      When the allergen list is read
      Then each allergen is given with exactly one display name

    @ALG-LQN3GJ
    Scenario: Every allergen is a species or a group
      When the allergen list is read
      Then "Tree pollen" and "Catkin trees" are given as groups
      And "Birch", "Oak", "Alder" and "Ragweed" are given as species

    @ALG-MDZIZD
    Scenario: A group gives its species
      When the species in "Tree pollen" are asked for
      Then the answer is "Birch" and "Oak"

    @ALG-DEZRRG
    Scenario: A species gives its groups
      When the groups of "Birch" are asked for
      Then the answer is "Tree pollen" and "Catkin trees"

    @ALG-DEZRRG
    Scenario: A species in no group gives none
      When the groups of "Ragweed" are asked for
      Then the answer is none

    @ALG-TYMHUD
    Scenario: A source's species name resolves to the species
      When source "Alpha" reports "Birch"
      Then it resolves to the species "Birch"

    @ALG-JBZAAS
    Scenario: A source's group name resolves to the group
      When source "Alpha" reports "Tree"
      Then it resolves to the group "Tree pollen"

    @ALG-WYNKEE
    Scenario Outline: Two sources' names for one allergen resolve to the same one
      When source "<source>" reports "<name>"
      Then it resolves to the species "<allergen>"

      Examples:
        | source | name           | allergen |
        | Alpha  | Ragweed        | Ragweed  |
        | Beta   | ragweed_pollen | Ragweed  |
        | Alpha  | Birch          | Birch    |
        | Beta   | birch_pollen   | Birch    |

    @ALG-DQFGPE
    Scenario Outline: An unmapped source name resolves to none
      When source "Alpha" reports "<name>"
      Then it resolves to none

      Examples:
        | name    |
        | Mugwort |
        | birch   |
        | BIRCH   |

    @ALG-DQFGPE
    Scenario: A source name with extra white space resolves to none
      When source "Alpha" reports "Birch "
      Then it resolves to none

    @ALG-050MZB
    Scenario: An unresolved source name is carried in the result
      When source "Alpha" reports "Mugwort"
      Then the result carries the source name "Mugwort"

    @ALG-UXTXGQ
    Scenario Outline: A name mapped for one source does not resolve for another
      When source "Beta" reports "<name>"
      Then it resolves to none

      Examples:
        | name    |
        | Tree    |
        | Ragweed |

  Rule: The list that ships with the app is complete and unambiguous

    @ALG-Q1C6SK
    Scenario: No two allergens on the shipped list share a display name
      Given the allergen list that ships with the app
      When its display names are compared
      Then no display name appears twice

    @ALG-ME01GP
    Scenario: No source's mapping lists one name against two allergens
      Given the mappings that ship with the app
      When each source's mapping is read entry by entry
      Then no source name appears against more than one allergen

    @ALG-RYIQQ4
    Scenario: Every recorded name of a source Dandy uses is mapped
      Given a source Dandy uses for readings
      And the allergen names that source published, as recorded for the app's release
      When each recorded name is resolved for that source against the mappings that ship with the app
      Then every name resolves to an allergen on the list
