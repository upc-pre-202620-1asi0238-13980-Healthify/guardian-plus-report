workspace "Guardian+" "C4 model of the Guardian+ platform." {

    model {
        familyMember = person "Family Member" "A family member of an elderly, disabled, or dependent person who supervises their wellbeing without being permanently present."
        personUnderCare = person "Person Under Care" "Elderly person, person with disability, or person in a dependency situation who wears the Guardian+ wristband."
        caregiver = person "Caregiver" "A person in charge of the frequent or permanent care of an elderly, disabled, or dependent person, either privately or as part of a specialized institution."

        stripe = softwareSystem "Stripe" "External payment gateway. Planned: in Sprint 2 payments are simulated inside Subscriptions." "External,Planned"
        notificationService = softwareSystem "Push/SMS Notification Service" "External service that dispatches push notifications and SMS messages for alerts and reminders." "External"
        videoCallService = softwareSystem "Video Call Service" "External real-time communication service used for video calls between the family/caregiver and the person under care." "External"
        googleMaps = softwareSystem "Google Maps" "External mapping and geolocation service used for maps, geocoding, and geofence calculations." "External"

        guardianPlus = softwareSystem "Guardian+" "Platform that connects elderly, disabled, or dependent people with their family members and caregivers through an IoT wristband and a mobile application." {
            landingPage = container "Guardian+ Landing Page" "Public page where visitors read about the value proposition and subscription plans." "React, HTML, CSS, JavaScript" "Web"
            kotlinApp = container "Guardian+ Mobile App (Kotlin)" "Main mobile client: monitoring, routines, alerts, location, and subscription." "Native Android, Kotlin" "Mobile"
            flutterApp = container "Guardian+ Mobile App (Flutter)" "Second mobile client that consumes the same API. Does not cover the full Kotlin scope yet." "Flutter, Dart" "Mobile"
            wearableFirmware = container "Guardian+ Wearable Firmware" "Firmware of the wristband that captures vital signs, detects falls, reads GPS, and handles the SOS button." "C/C++ on ESP32-S3" "Embedded,Planned"
            iotSimulator = container "Guardian+ IoT Simulator" "Replaces the wristband in Sprint 2. Generates vital signs, location, activity, sleep, fall, and SOS events." "Python, Google Compute Engine" "Simulator"
            mqttBroker = container "MQTT Broker" "Receives the telemetry published by the device and delivers it to the backend." "Eclipse Mosquitto" "Broker"
            restApi = container "Guardian+ REST API" "Backend with the business logic of the seven bounded contexts." "Java, Spring Boot" "API"
            database = container "Guardian+ Database" "Stores the data of all bounded contexts." "PostgreSQL" "Database"
        }

        familyMember -> landingPage "Visits" "HTTPS"
        familyMember -> kotlinApp "Uses" "HTTPS"
        familyMember -> flutterApp "Uses" "HTTPS"
        caregiver -> landingPage "Visits" "HTTPS"
        caregiver -> kotlinApp "Uses" "HTTPS"
        caregiver -> flutterApp "Uses" "HTTPS"
        personUnderCare -> wearableFirmware "Wears the wristband" "" "Planned"

        kotlinApp -> restApi "Consumes the REST API" "JSON/HTTPS"
        flutterApp -> restApi "Consumes the REST API" "JSON/HTTPS"
        iotSimulator -> restApi "Registers simulated devices" "JSON/HTTPS"
        iotSimulator -> mqttBroker "Publishes vitals, location, activity, sleep, fall, and SOS" "MQTT over TCP, port 1883"
        wearableFirmware -> mqttBroker "Publishes telemetry and events" "MQTT" "Planned"
        restApi -> mqttBroker "Subscribes to vitals, location, activity, and sleep" "MQTT over WebSocket, port 9001"
        restApi -> database "Reads and writes" "JDBC"
        restApi -> stripe "Processes payments" "HTTPS" "Planned"
        restApi -> notificationService "Sends push notifications and SMS" "HTTPS"
        restApi -> videoCallService "Starts video call sessions" "HTTPS"
        restApi -> googleMaps "Geocoding and geofence calculations" "HTTPS"
        kotlinApp -> videoCallService "Joins the video call" "HTTPS/WebRTC"
        kotlinApp -> googleMaps "Renders maps" "HTTPS"

        production = deploymentEnvironment "Production" {
            deploymentNode "Cloudflare Pages" "Hosting platform for static and frontend web applications." "Cloudflare Pages" {
                deploymentNode "Edge Network" "" "Global CDN" {
                    landingPageInstance = containerInstance landingPage
                }
            }

            deploymentNode "User Smartphone" "Smartphone of the family member or caregiver." "Android 7.0+ (API 24+)" {
                kotlinAppInstance = containerInstance kotlinApp
                flutterAppInstance = containerInstance flutterApp
            }

            deploymentNode "Guardian+ Wristband" "Planned IoT wristband worn by the person under care. Replaced by the IoT Simulator in the current version." "ESP32-S3" "Planned" {
                wearableFirmwareInstance = containerInstance wearableFirmware
            }

            deploymentNode "Google Compute Engine VM" "Virtual machine provisioned with Terraform that runs the IoT Simulator and the MQTT broker as systemd services." "Debian 12, e2-small (us-central1-a)" {
                deploymentNode "Simulator Service" "" "Python 3, systemd" {
                    iotSimulatorInstance = containerInstance iotSimulator
                }
                deploymentNode "Broker Service" "" "Eclipse Mosquitto, systemd" {
                    mqttBrokerInstance = containerInstance mqttBroker
                }
            }

            deploymentNode "Azure Virtual Machine" "Virtual machine that runs the REST API behind the Caddy reverse proxy, which serves it over HTTPS." "Ubuntu 24.04 (Azure, Chile Central)" {
                deploymentNode "Docker Container" "" "Docker Compose" {
                    deploymentNode "Java Runtime" "" "JRE 26" {
                        restApiInstance = containerInstance restApi
                    }
                }
            }

            deploymentNode "Azure Database for PostgreSQL" "Managed PostgreSQL flexible server." "Azure (Chile Central)" {
                deploymentNode "guardian_plus database" "" "PostgreSQL 17" {
                    databaseInstance = containerInstance database
                }
            }

            deploymentNode "Google Firebase" "" "Firebase" {
                appDistribution = infrastructureNode "Firebase App Distribution" "Distributes release builds of the mobile application to testers." "Firebase"
                softwareSystemInstance notificationService
            }

            deploymentNode "Stripe Cloud" "" "Stripe (test mode)" "Planned" {
                softwareSystemInstance stripe
            }

            deploymentNode "Google Cloud" "" "Google Maps Platform" {
                softwareSystemInstance googleMaps
            }

            deploymentNode "Video Call Provider" "" "SaaS" {
                softwareSystemInstance videoCallService
            }

            appDistribution -> kotlinAppInstance "Delivers release builds to" "HTTPS"
        }
    }

    views {
        systemContext guardianPlus "SystemContext" "General context view with actors and external systems." {
            include *
            autoLayout lr 300 150
        }

        container guardianPlus "Containers" "Containers of Guardian+ at the end of Sprint 2." {
            include *
            autoLayout lr 300 150
        }

        deployment guardianPlus production "Deployment" "Deployment view of the Guardian+ platform in the production environment." {
            include *
            autoLayout lr 300 150
        }

        styles {
            element "Element" {
                background #ffffff
                color #1168bd
                stroke #d9d9d9
            }
            element "Person" {
                shape Person
            }
            element "Database" {
                shape Cylinder
            }
            element "Broker" {
                shape Pipe
                background #d4a017
                color #000000
            }
            element "Simulator" {
                background #2e7d32
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Planned" {
                background #ffffff
                color #555555
                border dashed
                opacity 70
            }
            relationship "Planned" {
                style dashed
                color #888888
            }
        }
    }
}
