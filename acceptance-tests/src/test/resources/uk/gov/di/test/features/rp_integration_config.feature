Feature: RP Integration Config - ClientName

  # scenario-1-acceptance-test: private_key_jwt, STATIC public key, ES256
  Scenario: User can sign in with scenario-1 client (private_key_jwt, static key, ES256)
    Given the user comes from the stub relying party with client name "scenario-1-acceptance-test"
    And the user comes from the stub relying party with options: "claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-2-acceptance-test: private_key_jwt, STATIC public key, ES256
  Scenario: User can sign in with scenario-2 client (private_key_jwt, static key, ES256)
    Given the user comes from the stub relying party with client name "scenario-2-acceptance-test"
    And the user comes from the stub relying party with options: "claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-3-acceptance-test: client_secret_post, no public key, PermitMissingNonce
  Scenario: User can sign in with scenario-3 client (client_secret_post)
    Given the user comes from the stub relying party with client name "scenario-3-acceptance-test"
    And the user comes from the stub relying party with options: "claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-4-acceptance-test: private_key_jwt, JWKS public key source, JarValidationRequired, PKCEEnforced
  Scenario: User can sign in with scenario-4 client (private_key_jwt, JWKS key source, JAR required, PKCE enforced)
    Given the user comes from the stub relying party with client name "scenario-4-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-5-acceptance-test: client_secret_post, STATIC key, RS256
  Scenario: User can sign in with scenario-5 client (client_secret_post, RS256)
    Given the user comes from the stub relying party with client name "scenario-5-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-6-acceptance-test: private_key_jwt, STATIC key, RS256
  Scenario: User can sign in with scenario-6 client (private_key_jwt, static key, RS256)
    Given the user comes from the stub relying party with client name "scenario-6-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-7-acceptance-test: private_key_jwt, JWKS key source, JarValidationRequired (signed authorise requests)
  Scenario: User can sign in with scenario-7 client (private_key_jwt, JWKS key source, JAR required)
    Given the user comes from the stub relying party with client name "scenario-7-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is returned to the service
    And the user logs out

  # scenario-8-acceptance-test: private_key_jwt, JWKS key source, no signed authorise requests (JarValidationRequired=false)
  # This is the regression scenario for the SnapStart JWKS cache refresh bug.
  # Affected RPs use private_key_jwt with a JWKS endpoint but do NOT use signed authorise requests,
  # meaning the token lambda must fetch the JWKS endpoint directly to validate the client assertion.
  Scenario: User can sign in with scenario-8 client (private_key_jwt, JWKS key source, no signed authorise requests)
    Given the user comes from the stub relying party with client name "scenario-8-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is taken to the "IPV Stub Form" page
    When the user clicks the continue button
    Then the user is returned to the service with extended timeout
    And the user logs out

  # scenario-9-acceptance-test: private_key_jwt, STATIC key, RS256, identity verification supported
  Scenario: User can sign in with scenario-9 client (private_key_jwt, static key, identity verification supported)
    Given the user comes from the stub relying party with client name "scenario-9-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is taken to the "IPV Stub Form" page
    When the user clicks the continue button
    Then the user is returned to the service with extended timeout
    And the user logs out

  # scenario-10-acceptance-test: private_key_jwt, STATIC key, RS256, identity verification supported, JarValidationRequired, MaxAgeEnabled
  Scenario: User can sign in with scenario-10 client (private_key_jwt, static key, identity verification supported, JAR required, max-age enabled)
    Given the user comes from the stub relying party with client name "scenario-10-acceptance-test"
    And the user comes from the stub relying party with options: "2fa-off,claims-core-identity,claims-passport,claims-address"
    Then the user is taken to the "Create your GOV.UK One Login or sign in" page
    When the user selects sign in
    Then the user is taken to the "Enter your email" page
    When user enters "TEST_USER_EMAIL" email address
    Then the user is taken to the "Enter your password" page
    When the user enters their password
    Then the user is taken to the "Check your phone" page
    When the user enters the six digit security code from their phone
    And the user skips passkey prompt if present
    Then the user is taken to the "IPV Stub Form" page
    When the user clicks the continue button
    Then the user is returned to the service with extended timeout
    And the user logs out
