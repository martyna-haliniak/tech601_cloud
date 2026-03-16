# Intro to Cloud

- [Intro to Cloud](#intro-to-cloud)
  - [What is cloud computing?](#what-is-cloud-computing)
  - [How do we know if something is in the cloud?](#how-do-we-know-if-something-is-in-the-cloud)
  - [Differences between on-prem and the cloud?](#differences-between-on-prem-and-the-cloud)
  - [4 deployment models of cloud: private vs public vs hybrid vs multi-cloud](#4-deployment-models-of-cloud-private-vs-public-vs-hybrid-vs-multi-cloud)
  - [Types of cloud services: IaaS, PaaS, SaaS](#types-of-cloud-services-iaas-paas-saas)
  - [Key Advantages of Cloud Computing](#key-advantages-of-cloud-computing)
  - [Key Disadvantages of Cloud Computing:](#key-disadvantages-of-cloud-computing)
    - [Difference between OpEx vs CapEx and how it relates the cloud](#difference-between-opex-vs-capex-and-how-it-relates-the-cloud)
    - [Is migrating to the cloud always cheaper?](#is-migrating-to-the-cloud-always-cheaper)
    - [Guaranteed levels of service](#guaranteed-levels-of-service)
  - [Marketshare - Who are the biggest cloud providers?](#marketshare---who-are-the-biggest-cloud-providers)
  - [Which cloud provider do you think might be the best?](#which-cloud-provider-do-you-think-might-be-the-best)
  - [What sorts of things do you usually need to pay for when using the cloud?](#what-sorts-of-things-do-you-usually-need-to-pay-for-when-using-the-cloud)
  - [Note about virtual networks on AWS/Azure](#note-about-virtual-networks-on-awsazure)



## What is cloud computing?

- on-demand deliver of computing power, database, storage, application services


## How do we know if something is in the cloud?
 
Service provider connects you to the internet

![](images/deciding_if_in_cloud.png)

## Differences between on-prem and the cloud?
 
**On-prem** means the company owns and runs the servers physically in their own building or data centre.

**Cloud computing** means the servers run in someone else's data centre and you access them over the internet.

##  4 deployment models of cloud: private vs public vs hybrid vs multi-cloud

* public
  * also called multi-tenant cloud
  * used by/shared with the public
  * use cloud service owned & operated by a 3rd party provider
  * delivered over the internet
* private
  * also called single-tenant cloud
  * only the owner of the cloud system gets to use it
  * cloud infrastructure dedicated to a private organisation 
    * the organisation could own it entirely 
    * could be hosted by a 3rd party company
  * could be used when there's no internet access
* hybrid
  * mix of cloud (moslty public) + on-prem 
  * e.g. government only cloud 
* multi-cloud
  * using multiple different cloud providers e.g Azure, AWS


 
## Types of cloud services: IaaS, PaaS, SaaS
 * **IaaS**: Infrastructure as a Service
   * You rent virtual infrastructure (servers, storage, networking) and manage the OS and software yourself.
 * **PaaS**: Platform as a Service
   * The provider manages the infrastructure and operating system, and you just deploy your application code.
 * **SaaS**: Sofrtware as a Service
   * You simply use the software through the internet, while the provider manages everything.
  
![](images/cloud_services.png)



## Key Advantages of Cloud Computing

* **Cost Efficiency**: Reduces capital expenditure on hardware, offering pay-as-you-go models.
* **Scalability & Flexibility**: Resources can be scaled up or down instantly based on demand.
* **Accessibility & Mobility**: Data is accessible from anywhere on any device with internet, enhancing remote work.
* **Backup & Disaster Recovery**: Built-in features ensure data safety and business continuity.
* **Speed & Innovation**: Rapid deployment of services and applications accelerates time-to-market. 


## Key Disadvantages of Cloud Computing:

* **Internet Dependency**: A stable, fast internet connection is required to access services.
* **Security & Privacy Risks**: Storing sensitive data on third-party servers creates risks of data breaches.
* **Limited Control & Customization**: Infrastructure is managed by providers, restricting user control.
* **Vendor Lock-in**: Difficulty in migrating, switching, or transferring data between providers.
* **Unpredictable Costs**: Long-term costs can become high as usage grows.
* **Downtime & Technical Issues**: Potential for service interruptions (outages)

---

 
### Difference between OpEx vs CapEx and how it relates the cloud

  *  **OpEx**: Operating Expenditure 
     *  On-going expenses
     *  Usually monthly bills when using cloud
  *  **CapEx**: Capital Expediture
     *  Upfront Costs
     *  On-prem usually involves more upfront costs
  
 
### Is migrating to the cloud always cheaper?
* 2 types of calculators to help:
  * Pricing clculators
  * Total cost of ownership (TCO) calculator 

     ![TCO example](images/tco.png)

* Depends on the organisation - deep analysis is usually required

### Guaranteed levels of service

* Service Level Agreements - typical for most cloud services - guarantees around the level of service 
* SLO often relate to how available the service is (uptime)



## Marketshare - Who are the biggest cloud providers?
![Cloud providers](images/cloud_providers.png)
 
## Which cloud provider do you think might be the best?
 * AWS, more migrating to Azure 

## What sorts of things do you usually need to pay for when using the cloud?

* VM running - amount of CPU, memory
* VM is stopped 
  * still going to pay for storage (disk)
* generally you will pay for:
  * CPU
  * memory (RAM?)
  * storage 
* network traffic - may need to pay for outgoing traffic (egress), especially when data needs to cross different networks in different geographical regions (not really incoming)
* anything in limited supply, e.g. public IP addresses

## Note about virtual networks on AWS/Azure

* AWS has a default VPC (Virtual Private Cloud, similar to Azure Virtual Networks) that's automatically been creatd for you in every region

* On Azure, there is NOT a default Virtual Network ready for you to use in every region - if you want a Virtual Network, you need to create it