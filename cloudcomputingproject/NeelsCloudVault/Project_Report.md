# Project Report: KnockVault – Cloud-Based File Storage Website

## 1. Abstract
The purpose of this mini-project is to demonstrate the capabilities of cloud computing by designing and hosting a static file storage access website, "KnockVault," using Amazon Web Services (AWS) S3. The project showcases how user interface components can interact with cloud storage seamlessly without traditional server-side rendering. By utilizing AWS S3 for both static website hosting and file storage, the project highlights a cost-effective, scalable, and highly available architecture for distributing documents, images, and other digital assets.

## 2. Introduction to Cloud Computing
Cloud computing is the on-demand delivery of IT resources over the internet with pay-as-you-go pricing. Instead of buying, owning, and maintaining physical data centers and servers, organizations can access technology services, such as computing power, storage, and databases, on an as-needed basis from a cloud provider.

## 3. Concept of Cloud Storage
Cloud storage is a cloud computing model that stores data on the internet through a cloud computing provider who manages and operates data storage as a service. It is delivered on demand with just-in-time capacity and costs, and eliminates buying and managing your own data storage infrastructure.

## 4. Overview of Amazon Web Services (AWS)
AWS is the world’s most comprehensive and broadly adopted cloud platform, offering over 200 fully featured services from data centers globally. It provides infrastructure services like compute options, database facilities, and storage networking, which can be utilized to scale and grow applications.

## 5. Explanation of Amazon S3 as a Storage Service
Amazon Simple Storage Service (Amazon S3) is an object storage service that offers industry-leading scalability, data availability, security, and performance. S3 allows users to store and retrieve any amount of data at any time, from anywhere. It stores data as objects within resources called "buckets" and has features to configure these buckets to host static websites.

## 6. Problem Statement
Traditional web hosting requires setting up and maintaining physical servers or virtual machines, which can be costly and overhead-intensive for simple file distribution. There is a need for a serverless, highly scalable, and cost-efficient system to host static web content and deliver files like PDFs, DOCX, and images to users without provisioning backend infrastructure.

## 7. Objectives
* To design a responsive, modern static website acting as a file exploration frontend.
* To store various categorized files (PDFs, Images, Documents) securely in the cloud.
* To configure an S3 bucket for static website hosting.
* To provide immediate viewing and downloading capabilities corresponding to the uploaded cloud assets.
* To demonstrate the separation of frontend hosting and object storage strictly using AWS.

## 8. System Architecture
The architecture follows a serverless static hosting model:
1. **Frontend**: HTML, CSS, and structural assets are hosted on an S3 bucket configured for static website hosting.
2. **Backend Storage**: The files (PDF, DOCX, Images) are stored within the same or a distinct S3 bucket as objects. 
3. **Delivery**: The user accesses the S3 static website endpoint. The frontend fetches the static files, formatting them in a readable UI. Download or view actions directly resolve to the S3 object URLs, fulfilling the request asynchronously.

## 9. Methodology
1. **UI/UX Design**: Created the HTML5 and CSS3 templates tailored to categorized file retrieval.
2. **AWS Setup**: Created an Amazon S3 bucket, adjusted public access block settings, and applied a read-only bucket policy.
3. **Static Hosting Configuration**: Enabled static website hosting on the bucket and specified `index.html` as the entry document.
4. **Data Upload**: Uploaded the website's source code along with the target user downloadable payload documents (PDFs, Images, DOCX) to the S3 bucket.
5. **Integration**: Linked the S3 object URLs specifically into the `href` tags of the static frontend anchor tags.

## 10. Advantages and Limitations
**Advantages:**
* **Cost-Efficient:** Pay only for the storage utilized and data transfer, avoiding fixed server costs.
* **Highly Available & Scalable:** S3 is designed for 99.999999999% (11 9s) of durability, ensuring files are always accessible.
* **Low Maintenance:** Zero server management, patching, or OS deployment tracking.

**Limitations:**
* Cannot execute server-side scripts (PHP, Node.js, Python).
* Purely static architecture means dynamically updating directory listings natively without manual HTML updates or a lambda function is difficult.

## 11. Applications
* Corporate documentation portals.
* Digital portfolios and asset distribution platforms.
* Academic resource sharing repositories.
* Software download hosting.

## 12. Conclusion
The "KnockVault" project successfully demonstrates the ease and efficiency of utilizing AWS S3 as both a storage mechanism and a web hosting platform. By shifting away from traditional computational web servers to object storage-based architectures, developers can deploy fast, globally accessible content delivery systems for unstructured data efficiently.

---

## 13. AWS Implementation Steps
1. **Creating the S3 Bucket:**
   * Login to the AWS Management Console and navigate to **S3**.
   * Click **Create bucket**, provide a globally unique name (e.g., `knockvault-host`), and choose a region.
   * Uncheck "Block all public access" to ensure the website can be accessed on the internet.
   * Click **Create bucket**.

2. **Uploading Files:**
   * Open the newly created bucket.
   * Click **Upload** and select the HTML and CSS files, alongside any sample PDFs, images, and DOCX files.
   * Confirm the upload.

3. **Enabling Static Website Hosting:**
   * Navigate to the **Properties** tab of the bucket.
   * Scroll down to **Static website hosting** and click **Edit**.
   * Select **Enable** and specify `index.html` as the Index document.
   * Save changes and note the generated **Bucket website endpoint**.

4. **Applying Bucket Policy (Permissions):**
   * Go to the **Permissions** tab.
   * Edit the **Bucket policy** to allow public `getObject` permissions:
     ```json
     {
         "Version": "2012-10-17",
         "Statement": [
             {
                 "Sid": "PublicReadGetObject",
                 "Effect": "Allow",
                 "Principal": "*",
                 "Action": "s3:GetObject",
                 "Resource": "arn:aws:s3:::knockvault-host/*"
             }
         ]
     }
     ```

5. **Generating URLs and Linking:**
   * Each file uploaded to S3 gets an Object URL.
   * Copy the Object URLs for your PDF, Image, and DOCX files and paste them into the `href` attributes inside the `index.html` file.
   * Re-upload the modified `index.html` to S3.

---

## 14. Viva Questions
1. **What is cloud storage?**
   * Cloud storage is a model of computer data storage in which digital data is stored in logical pools across multiple servers and locations, managed by a hosting company (like AWS).
2. **Why is S3 used in this project?**
   * S3 is used because it provides secure, scalable, and highly durable object storage. It also conveniently offers a built-in feature to host static websites, avoiding the need for a dedicated web server like EC2.
3. **What is the difference between storage and hosting?**
   * Storage is simply the act of housing data (files, databases). Hosting is the service of specifically serving that stored data to users over the internet, typically rendering it into a web page format. S3 handles both simultaneously for static assets.
4. **What are the limitations of a static website?**
   * Static websites cannot process server-side logic dynamically, meaning they cannot independently handle database submissions, user authentications, or dynamic content rendering without external API integrations.

---

## 15. Note on Project Limitations
> **IMPORTANT NOTE:** This project relies on a purely static architecture through AWS S3. Therefore, **user file uploads are strictly unsupported** interactively from the browser. To implement an interactive file upload mechanism, the architecture would need to be enhanced with serverless compute features—such as using API Gateway and AWS Lambda to generate presigned S3 URLs, or utilizing Amazon Cognito for authenticated user uploads. This acts as a primary vector for future enhancements.

