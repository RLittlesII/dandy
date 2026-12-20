Feature: Allergen list
  As the owner of an allergic dog
  I want every source's allergen names translated to one list I recognise
  So that the dog's watch list and the day's readings can be compared without me

  Rule: Lookups and name resolution follow the list and its mappings

    Background:
      Given the allergen list holds the group "Tree pollen" with the species "Birch" and "Oak"
      And the allergen list holds the group "Catkin trees" with the species "Birch" and "Alder"
      And the allergen list holds the species "Ragweed", in no group
      And the allergen list holds the retired species "Cedar", in no group
      And source "Alpha" names birch "Birch", tree pollen "Tree" and ragweed "Ragweed"
      And source "Beta" names birch "birch_pollen" and ragweed "ragweed_pollen"

    @ALG-NGAPCE
    Scenario: Every allergen has one display name
      When the allergen list is read
      Then each allergen is given with exactly one display name

    @ALG-LC8B2Z
    Scenario: Every allergen has an id
      When the allergen list is read
      Then each allergen is given with its id, retired "Cedar" included

    @ALG-H2LW69
    Scenario: An allergen says whether it is retired
      When the allergen list is read
      Then "Cedar" is given as retired
      And "Tree pollen", "Catkin trees", "Birch", "Oak", "Alder" and "Ragweed" are given as not retired

    @ALG-LQN3GJ
    Scenario: Every allergen is a species or a group
      When the allergen list is read
      Then "Tree pollen" and "Catkin trees" are given as groups
      And "Birch", "Oak", "Alder", "Ragweed" and "Cedar" are given as species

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

    @ALG-B2D5FU
    Scenario: A source's species name resolves to the species
      When source "Alpha" reports "Birch"
      Then it resolves to the species "Birch"

    @ALG-OKRYNC
    Scenario: A source's group name resolves to the group
      When source "Alpha" reports "Tree"
      Then it resolves to the group "Tree pollen"

    @ALG-M1SX9X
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
        | Cedar   |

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
      Then no display name appears twice, retired allergens included

    @ALG-ME01GP
    Scenario: No source's mapping lists one name against two allergens
      Given the mappings that ship with the app
      When each source's mapping is read entry by entry
      Then no source name appears against more than one allergen

    @ALG-CQR0Y8
    Scenario: Every recorded name of a source Dandy uses is mapped, unless it names a retired allergen
      Given a source Dandy uses for readings
      And the allergen names that source published, as recorded for the app's release
      When each recorded name not marked as naming a retired allergen is resolved for that source against the mappings that ship with the app
      Then every such name resolves to an allergen on the list

    @ALG-XE4UR3
    Scenario: A recorded name of a retired allergen resolves to none
      Given a source Dandy uses for readings
      And a name that source published, recorded for the app's release as naming a retired allergen
      When the name is resolved for that source against the mappings that ship with the app
      Then it resolves to none

    @ALG-QY747E
    Scenario: A name recorded as naming a retired allergen names one retired on the shipped list
      Given a source Dandy uses for readings
      And a name that source published, recorded for the app's release as naming a retired allergen
      When the allergen the record names is looked up on the allergen list that ships with the app
      Then it is given as retired

    @ALG-7MEJVW
    Scenario: No two allergens on the shipped list share an id
      Given the allergen list that ships with the app
      When its ids are compared
      Then no id appears twice, retired allergens included

    @ALG-WELIZZ
    Scenario: No shipped mapping lists a name against a retired allergen
      Given the allergen list and the mappings that ship with the app
      When each source's mapping is read entry by entry
      Then no entry names a retired allergen

    @ALG-NJU43L
    Scenario: No retired allergen on the shipped list is linked to a group or a species
      Given the allergen list that ships with the app
      When the species of each group and the groups of each species are read
      Then no retired allergen is among them
      And no retired group gives a species
      And no retired species gives a group

  Rule: Every allergen of the previous release survives on the shipped list

    Background:
      Given the allergen list recorded for the previous release
      And the allergen list that ships with the app

    @ALG-ZYBBK7
    Scenario: Every allergen of the previous release keeps its id
      When each allergen of the previous release is looked up by its id on the shipped list
      Then every one is found, retired or not

    @ALG-MPAOWW
    Scenario: Every allergen of the previous release keeps its kind
      When each allergen of the previous release is compared with the shipped allergen of the same id
      Then each has the same kind, species or group

    @ALG-UKV1DN
    Scenario: Every allergen retired in the previous release keeps its display name
      When each allergen retired in the previous release is compared with the shipped allergen of the same id
      Then each has the same display name, whether it is still retired or active again

    @ALG-GFMLO9
    Scenario: An allergen retired on the shipped list keeps its previous display name
      When each allergen of the previous release that is retired on the shipped list is compared with its previous entry
      Then each has the same display name on both
