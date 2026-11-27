# Twitter Social Media Analytics

An end-to-end data analytics and machine learning project that explores Twitter data through data preprocessing, supervised topic classification, association rule mining, unsupervised clustering, Snowflake data warehousing, and Power BI reporting.

## Table of Contents

1. Project Overview
2. Objectives
3. Dataset Description
4. Project Workflow
5. Data Collection and Preprocessing
6. Supervised Learning: Topic Classification
7. Pattern Mining: Association Rule Analysis
8. Unsupervised Learning: Clustering
9. Snowflake Data Warehouse and ETL
10. Power BI Dashboard
11. Technologies Used
12. Repository Structure
13. Installation and Execution
14. Key Results
15. Limitations and Future Improvements
16. Author

---

## 1. Project Overview

Twitter Social Media Analytics is a data analytics project focused on extracting useful information and patterns from social media data. The project takes a dataset of tweets and applies data mining, machine learning, data warehousing, and visualization techniques.

The project is divided into three main analytical areas:

- Supervised learning: predicts the topic of a tweet using labelled examples.
- Pattern mining: discovers frequently occurring words and association rules in tweet text.
- Unsupervised learning: groups tweets according to numerical engagement and account-related characteristics without using topic labels.

The analytical outputs are complemented by a Snowflake data warehouse, where the source data is staged, validated, transformed into dimension and fact tables, and queried using SQL. A Power BI report presents the results.

## 2. Project Objectives

- Explore and understand the structure and quality of the Twitter dataset.
- Clean tweet text and prepare data for analysis.
- Build and compare machine learning models for tweet topic classification.
- Evaluate classification performance using multiple metrics.
- Discover frequent word combinations and association rules using Apriori and FP-Growth.
- Apply and compare four clustering algorithms.
- Experiment with different cluster counts and DBSCAN parameters.
- Design a star-schema data warehouse in Snowflake.
- Perform ETL operations using SQL.
- Present the analysis through a Power BI dashboard.

## 3. Dataset Description

The original dataset contains 351 tweet records and 8 attributes, distributed across five topics.

### 1. Topic Distribution

| Sr. No.   | Topic          | Number of Tweets |
| --------- | -------------- | ---------------- |
| 1         | Sports         | 109              |
| 2         | Health         | 102              |
| 3         | Flood          | 63               |
| 4         | Terrorism      | 46               |
| 5         | Politics       | 31               |
| Total.    | All Topics     | 351              |

### 2. Dataset Attributes

| Sr. No. | Attribute Name   | Description                                         |
| ------- | ---------------- | --------------------------------------------------- |
| 1       | `userId`         | Unique identifier of the user who posted the tweet. |
| 2       | `followersCount` | Number of followers of the user.                    |
| 3       | `friendsCount`   | Number of accounts followed by the user.            |
| 4       | `twitt`          | Original text or content of the tweet.              |
| 5       | `topic`          | Topic or category assigned to the tweet.            |
| 6       | `id`             | Unique identifier of the tweet.                     |
| 7       | `retwit`         | Indicates whether the tweet is a retweet or not.    |
| 8       | `retwitCount`    | Number of times the tweet has been retweeted.       |

### 3. Dataset Source and Collection Method

| Parameter         | Description                                                         |
| ----------------- | ------------------------------------------------------------------- |
| Dataset Source    | Supplied Twitter dataset (CSV file).                                |
| Collection Method | Not documented in the repository.                                   |
| Dataset Usage     | The supplied dataset is treated as the original input for analysis. |
| Total Records     | 351 tweets                                                          |
| Total Attributes  | 8 columns                                                           |

## 4. Project Workflow

The project follows this workflow:

1. Load and profile the original Twitter dataset.
2. Preprocess the data and prepare the text and numerical features.
3. Perform supervised topic classification and evaluate the models.
4. Apply Apriori and FP-Growth to discover frequent word patterns and association rules.
5. Prepare numerical engagement features for clustering.
6. Apply K-Means, K-Medoids, Hierarchical Clustering, and DBSCAN.
7. Compare clustering configurations and interpret the resulting groups.
8. Load the source data into Snowflake staging and perform data validation.
9. Create and populate dimension and fact tables through SQL ETL scripts.
10. Run analytical SQL queries and present the project findings in Power BI.

## 5. Data Collection and Preprocessing

### 5.1 Data Collection and Profiling

The original CSV is loaded into Python using Pandas. Initial profiling is performed to understand:

- Number of records and columns.
- Data types of the attributes.
- Missing values.
- Duplicate tweet text.
- Topic/category distribution.
- Numerical ranges and distributions.
- Retweet and account-related information.

The collection notebook profiles the provided dataset; it does not collect tweets directly through the Twitter/X API.

### 5.2 Data Cleaning

The supervised preprocessing workflow performs the following operations:

1. Load the original CSV file.
2. Remove the record with a missing `userId`.
3. Remove duplicate tweet texts, keeping the first occurrence.
4. Reset the DataFrame index.
5. Calculate `tweet_length` from the original tweet text.
6. Create a cleaned text column named `clean_tweet`.
7. Save the preprocessed dataset as a CSV file.

Text cleaning includes lowercasing, removing URLs and user mentions, removing the retweet marker, removing the `#` symbol while retaining the hashtag word, removing non-letter characters, and normalizing whitespace.

### 5.3 Dataset After Preprocessing

### Data Cleaning Summary

| Sr. No. | Description                      | Value                         |
| ------- | -------------------------------- | ----------------------------- |
| 1       | Original Records                 | 351                           |
| 2       | Missing `userId` Records Removed | 1                             |
| 3       | Duplicate Tweet Texts Removed    | 50                            |
| 4       | Records After Cleaning           | **300**                       |
| 5       | New Columns Added                | `tweet_length`, `clean_tweet` |

The supervised learning notebook also performs its own text-cleaning steps on the original CSV. The unsupervised learning workflow uses all 351 original records and prepares its own numerical feature dataset.

## 6. Supervised Learning: Topic Classification

### 6.1 Objective

Supervised learning uses labelled training data to learn the relationship between tweet text and its topic. The model is trained using tweets with known categories and then predicts the topic of previously unseen tweets.

The target variable is `topic`, with five classes:

- Sports
- Health
- Flood
- Terrorism
- Politics

### 6.2 Training and Testing Split

After cleaning, 300 records are used for the supervised classification experiments. The dataset is divided into training and testing subsets using an 80:20 stratified split.

### Train-Test Split Summary

| Sr. No.   | Dataset              | Number of Records | Percentage |
| --------- | -------------------- | ----------------- | ---------- |
| 1         | Training Dataset     | 240               | 80%        |
| 2         | Testing Dataset      | 60                | 20%        |
| Total     | Complete Dataset     | 300               | 100%       |

Stratification maintains the class distribution across the training and testing sets.

### 6.3 Text Feature Extraction Using TF-IDF

Machine learning algorithms require numerical input. TF-IDF (Term Frequency–Inverse Document Frequency) converts the cleaned tweet text into numerical feature vectors. It gives higher importance to terms that are useful for distinguishing documents and lower importance to terms that occur frequently across many documents.

The experiments include these feature representations:

### TF-IDF Feature Representation Summary

| Sr. No. | Feature Representation  | Description                                                            | Training Matrix |
| ------- | ----------------------- | ---------------------------------------------------------------------- | --------------- |
| 1       | Word Unigrams           | Represents individual words from tweets.                               | 240 × 1,657     |
| 2       | Word Unigrams + Bigrams | Represents individual words and combinations of two consecutive words. | 240 × 3,884     |
| 3       | Character N-grams       | Uses character sequences of lengths 3–5 to capture word patterns.      | 240 × 6,549     |
| 4       | Hybrid Word + Character | Combines word-level and character-level TF-IDF features.               | 240 × 10,433    |

The hybrid representation combines word-level information with character-level patterns. Character features can help capture variations in spelling and word forms.

### 6.4 Classification Algorithms

Four main supervised learning approaches are compared.

1. Multinomial Naive Bayes

- A probabilistic classification algorithm based on Bayes' theorem.
- Estimates the probability that a tweet belongs to each topic.
- Provides a fast baseline for text classification.

2. Logistic Regression

- A linear classification algorithm.
- Learns relationships between TF-IDF features and topic labels.
- Estimates class probabilities and predicts the most likely category.

3. Linear Support Vector Machine (SVM)

- Finds decision boundaries that separate the topic classes.
- Attempts to maximize the margin between classes.
- Works well with sparse, high-dimensional TF-IDF text features.

4. Hybrid Word + Character TF-IDF with Linear SVM

- Combines word-level and character-level TF-IDF representations.
- Captures both meaningful words and smaller character patterns.
- Uses Linear SVM to classify the combined feature representation.

Additional experiments include word unigrams and bigrams, numeric Twitter features, and class-weighted Linear SVM.

### 6.5 Evaluation Metrics

The models are evaluated using multiple metrics so that performance is not judged by accuracy alone.

### Model Evaluation Metrics

| Sr. No. | Metric                | Description                                                                              |
| ------- | --------------------- | ---------------------------------------------------------------------------------------- |
| 1       | Accuracy              | Measures the proportion of total predictions that are correct.                           |
| 2       | Precision             | Measures how many records predicted as a particular class actually belong to that class. |
| 3       | Recall                | Measures how many actual records of a class are correctly identified by the model.       |
| 4       | F1-score              | Represents the harmonic mean of Precision and Recall.                                    |
| 5       | Confusion Matrix      | Compares actual labels with predicted labels for each class.                             |
| 6       | Classification Report | Displays Precision, Recall, F1-score, and Support for each class.                        |

The reported precision, recall, and F1-score in the model comparison are weighted averages across the five classes.

Metric formulas:

- Precision = TP / (TP + FP)
- Recall = TP / (TP + FN)
- F1-score = 2 × (Precision × Recall) / (Precision + Recall)
- Accuracy = (Number of correct predictions) / (Total predictions)

Here, TP means true positives, FP means false positives, and FN means false negatives. In a multi-class problem, these values are calculated for each class and then combined according to the selected averaging method.

### 6.6 Model Comparison – Test Results

The following results are from the held-out test set of 60 tweets.

### **Performance Comparison of Supervised Learning Models**

| Sr. No. | Model                                  | Accuracy   | Weighted Precision | Weighted Recall | Weighted F1-score |
| ------- | -------------------------------------- | ---------- | ------------------ | --------------- | ----------------- |
| 1       | Multinomial Naive Bayes                | 68.33%     | 69.41%             | 68.33%          | 60.92%            |
| 2       | Logistic Regression                    | 80.00%     | 74.95%             | 80.00%          | 75.34%            |
| 3       | Linear SVM – Word Unigrams             | 85.00%     | 85.69%             | 85.00%          | 84.67%            |
| 4       | Linear SVM – Word Unigrams + Bigrams   | 85.00%     | 85.69%             | 85.00%          | 84.67%            |
| 5       | Linear SVM + Numeric Features          | 85.00%     | 85.30%             | 85.00%          | 84.40%            |
| 6       | Class-Weighted Linear SVM              | 85.00%     | 85.69%             | 85.00%          | 84.67%            |
| 7       | Hybrid Word + Character TF-IDF SVM     | 86.67%     | 87.27%             | 86.67%          | 86.06%            |


Best Performing Model

Hybrid Word + Character TF-IDF SVM

- Accuracy: 86.67%
- Weighted Precision: 87.27%
- Weighted Recall: 86.67%
- Weighted F1-score: 86.06%

This model achieved the highest performance among the tested models.

### 6.7 Confusion Matrix and Class-Wise Analysis

The confusion matrix shows how many tweets from each actual topic were correctly or incorrectly predicted. Correct predictions appear along the main diagonal, while off-diagonal values indicate misclassifications.

The best model's class-wise results are:

### **Class-wise Performance Evaluation of Hybrid Word + Character TF-IDF SVM**

| Sr. No.   | Topic          | Precision | Recall | F1-score | Test Records |
| --------- | -------------- | --------- | ------ | -------- | ------------ |
| 1         | Flood          | 0.90      | 0.90   | 0.90     | 10           |
| 2         | Health         | 0.81      | 1.00   | 0.89     | 17           |
| 3         | Politics       | 0.60      | 0.50   | 0.55     | 6            |
| 4         | Sports         | 0.95      | 0.95   | 0.95     | 19           |
| 5         | Terrorism      | 1.00      | 0.62   | 0.77     | 8            |

The model performs strongly for sports, health, and flood. Politics has the lowest F1-score among the five classes, showing that this class is comparatively difficult to identify.

### 6.8 Cross-Validation

Repeated stratified cross-validation is used as an additional robustness check. The experiment uses 5 folds repeated 5 times, producing 25 train-validation evaluations.

### Repeated Cross-Validation Performance Comparison

| Sr. No. | Model                                  | Repeated Cross-Validation Accuracy |
| ------- | -------------------------------------- | ---------------------------------- |
| 1       | Linear SVM                             | 81.33% ± 3.40                      |
| 2       | Hybrid Word + Character TF-IDF SVM.    | 84.13% ± 3.30                      |

Best Performing Model: Hybrid Word + Character TF-IDF SVM, with an average cross-validation accuracy of 84.13% ± 3.30.

Cross-validation accuracy is different from the single held-out test accuracy. The two results should not be treated as the same evaluation.

### 6.9 Best Model Selection

The Hybrid Word + Character TF-IDF with Linear SVM achieved the highest test accuracy (86.67%) and weighted F1-score (86.06%) among the compared models. It also achieved higher repeated cross-validation accuracy than the plain Linear SVM.

Therefore, the hybrid model is the best-performing approach in these experiments. The test set contains only 60 tweets, so small differences between models should be interpreted carefully.

## 7. Pattern Mining: Association Rule Analysis

### 7.1 Objective

Pattern mining is used to discover words that frequently appear together in tweets. It helps identify relationships and co-occurrence patterns in the text without training a topic prediction model.

In this project, **Apriori** and **FP-Growth** algorithms are used to find frequent itemsets and generate association rules from cleaned tweet text.

### 7.2 Transaction Preparation

For association rule mining, each tweet is treated as one transaction containing the unique words found in that tweet.

The preparation process includes:

1. Use the cleaned tweet text from the supervised learning workflow.
2. Convert the text into lowercase words.
3. Remove English stop words and unwanted tokens.
4. Keep words with at least three characters.
5. Remove repeated occurrences of the same word within an individual tweet.
6. Retain transactions containing at least two words.
7. Convert the transactions into a Boolean transaction matrix using `TransactionEncoder` from `mlxtend`.

The resulting transaction dataset contains **298 transactions** and **1,984 distinct words**.

### 7.3 Frequent Itemsets

A frequent itemset is a word or group of words that appears together in a sufficient proportion of transactions.

For example, if the words `mental` and `health` occur together in multiple tweets, they may form a frequent itemset depending on the minimum support threshold.

The project tests two minimum support thresholds:

### Frequent Itemset Mining and Association Rule Results

| Sr. No. | Minimum Support | Frequent Itemsets Found by Each Algorithm | Association Rules (Confidence ≥ 50%) |
| ------- | --------------- | ----------------------------------------- | ------------------------------------ |
| 1       | 5%              | 8                                         | No rules found                       |
| 2       | 3%              | 21                                        | 2 rules found                        |

A lower minimum support allows less frequent combinations to be considered. This can reveal additional patterns, but it can also produce more weak or less common combinations.

### 7.4 Apriori Algorithm

Apriori discovers frequent itemsets by building larger combinations from smaller frequent combinations.

How it works:

1. Count the occurrence of individual words.
2. Keep words that satisfy the minimum support threshold.
3. Generate candidate combinations of frequent words.
4. Count the support of each candidate combination.
5. Remove combinations that do not satisfy minimum support.
6. Repeat the process to discover larger frequent itemsets.
7. Generate association rules from the frequent itemsets using a confidence threshold.

Apriori uses the principle that if an itemset is frequent, all of its non-empty subsets must also be frequent. This helps prune combinations that cannot satisfy the minimum support requirement.

### 7.5 FP-Growth Algorithm

FP-Growth (Frequent Pattern Growth) discovers frequent itemsets using a compact structure called an FP-Tree.

How it works:

1. Scan the transactions and calculate word frequencies.
2. Remove words that do not satisfy minimum support.
3. Sort frequent words according to their frequency.
4. Build an FP-Tree that stores the transactions in a compact form.
5. Create conditional pattern bases and conditional FP-Trees.
6. Extract frequent itemsets without generating the same large candidate sets as Apriori.
7. Generate association rules from the resulting frequent itemsets.

FP-Growth can be more efficient than Apriori on larger transaction datasets because it avoids repeated candidate generation. Both algorithms are implemented in this project so their discovered patterns can be compared.

### 7.6 Association Rule Metrics

An association rule has the form:

`A → B`

It means that when item A appears in a transaction, item B may also appear. It describes co-occurrence, not a cause-and-effect relationship.

Three important metrics are used:

**Support**

Support measures how frequently A and B occur together in all transactions.

`Support(A → B) = Count(A and B) / Total Transactions`

**Confidence**

Confidence measures how often B appears in transactions that contain A.

`Confidence(A → B) = Support(A and B) / Support(A)`

**Lift**

Lift compares the observed co-occurrence of A and B with the co-occurrence expected if they were independent.

`Lift(A → B) = Confidence(A → B) / Support(B)`

A lift greater than 1 indicates a positive association in the transaction data. It does not prove that one word causes the other to appear.

### 7.7 Discovered Association Rules

At a minimum support of 3% and a minimum confidence threshold of 50%, the two algorithms identify the following rules:

### Association Rules Generated from Frequent Itemset Mining

| Sr. No. | Association Rule  | Support | Confidence | Lift |
| ------- | ----------------- | ------- | ---------- | ---- |
| 1       | `mental → health` | 3.36%   | 90.91%     | 4.67 |
| 2       | `care → health`   | 4.03%   | 80.00%     | 4.11 |

Interpretation:

- `mental → health`: Among transactions containing the word `mental`, approximately 90.91% also contain `health`. The lift of 4.67 indicates that the two words co-occur more frequently than would be expected if they were independent.
- `care → health`: Among transactions containing `care`, approximately 80% also contain `health`. The lift of 4.11 also indicates a positive association.

These rules describe word co-occurrence in this dataset. They should not be interpreted as medical findings or causal relationships.

### 7.8 Apriori vs FP-Growth Comparison

Both algorithms produce the same frequent itemsets and association rules at the selected thresholds in this experiment.

### Comparison Between Apriori and FP-Growth Algorithms

Apriori

1. Uses candidate generation and pruning.
2. Generates frequent itemset candidates.
3. Uses repeated database scans to find frequent itemsets.
4. Generates 21 frequent itemsets and 2 association rules at 3% minimum support.

FP-Growth

1. Uses FP-Tree and pattern growth.
2. Stores data in a compact FP-Tree structure.
3. Avoids repeated candidate generation.
4. Generates 21 frequent itemsets and 2 association rules at 3% minimum support.

The project also compares execution time in the notebook. The selected support threshold affects how many itemsets and rules are discovered.

## 8. Unsupervised Learning: Clustering

### 8.1 Objective

Unsupervised learning identifies hidden structures in data without using predefined target labels. In this project, clustering is used to group tweets with similar account and engagement characteristics.

The clustering algorithms do not use the `topic` column as an input feature. Topic labels are retained only for interpreting the clusters after they have been created.

### 8.2 Dataset and Features

The unsupervised workflow uses all **351 records** from the original dataset and prepares five numerical features.

### Features Selected for Clustering

| Sr. No. | Feature          | Description                                     |
| ------- | ---------------- | ----------------------------------------------- |
| 1       | `followersCount` | Number of followers of the account.             |
| 2       | `friendsCount`   | Number of accounts followed by the user.        |
| 3       | `retwit`         | Retweet indicator represented numerically.      |
| 4       | `retwitCount`    | Total number of retweets received by the tweet. |
| 5       | `tweet_length`   | Number of characters in the original tweet.     |

The fields `userId`, `id`, and raw tweet text are not used as clustering features. The `topic` label is kept separately for post-clustering interpretation.

### 8.3 Feature Engineering and Scaling

The count features have highly skewed distributions, with some very large values. The workflow applies:

- **Log transformation (`log1p`):** reduces the effect of large count values.
- **RobustScaler:** scales features using the median and interquartile range, making the transformation less sensitive to outliers.
- **PCA:** reduces the feature space to two principal components for visualizing clusters. The first two components explain approximately 91.86% of the variance in the prepared feature data.

### 8.4 Clustering Algorithms

Four clustering algorithms are implemented.

1. K-Means

- Divides records into a specified number of clusters, K.
- Assigns each record to its nearest centroid.
- Recalculates centroids using the mean of assigned records.
- Repeats assignment and centroid updates until the solution stabilizes.
- Uses inertia/WCSS and silhouette score to help evaluate different K values.

2. K-Medoids

- Divides records into K clusters using actual observations as cluster representatives.
- The representative observations are called medoids.
- Uses the PAM method with K-Medoids++ initialization in the implementation.
- Medoids can be inspected as representative records because they are actual data points.

3. Hierarchical Clustering

- Builds a hierarchy of groups by repeatedly merging similar clusters.
- Uses agglomerative clustering, which starts with individual records and merges them.
- Uses Ward linkage to minimize the increase in within-cluster variance.
- The number of clusters is specified when cutting the hierarchy into groups.

4. DBSCAN

- Groups records based on the density of nearby observations.
- Uses `eps` to define the neighbourhood radius and `min_samples` to define the minimum number of nearby points required to form a dense region.
- Does not require K to be specified in advance.
- Marks observations that do not belong to dense regions as noise, represented by label `-1`.

### 8.5 K-Means: Selecting the Number of Clusters

K-Means is tested for different cluster counts. The notebook evaluates K values from 2 through 10; the following table highlights K = 2 through K = 6.
### K-Means Clustering Results for Different Values of K

| Sr. No. | Number of Clusters (K) | Silhouette Score | Inertia / WCSS | Cluster Sizes                 |
| ------- | ---------------------- | ---------------- | -------------- | ----------------------------- |
| 1       | 2                      | 0.6523           | 1,524.74       | 52 / 299                      |
| 2       | 3                      | 0.5257           | 878.09         | 50 / 70 / 231                 |
| 3       | 4                      | 0.3487           | 724.53         | 50 / 105 / 130 / 66           |
| 4       | 5                      | 0.3157           | 648.34         | 105 / 37 / 66 / 128 / 15      |
| 5       | 6                      | 0.2985           | 573.88         | 42 / 37 / 31 / 102 / 124 / 15 |


Interpretation of K values:

- ### Cluster Interpretation for Different Values of K

| Number of Clusters | Cluster Interpretation                                                                                                  |
| ------------------ | ----------------------------------------------------------------------------------------------------------------------- |
| K = 2              | Separates a small group of long original tweets from a much larger, more retweet-driven group.                          |
| K = 3              | Provides three descriptive groups: long original tweets, shorter lower-engagement tweets, and highly retweeted content. |
| K = 4              | Further divides the retweeted group, including differences in account size.                                             |
| K = 5              | Creates additional subgroups, including smaller groups of long original tweets.                                         |
| K = 6              | Divides existing groups further based on account size and tweet characteristics.                                        |

The silhouette score decreases as K increases across these tested values. Inertia also decreases as more centroids are introduced; this is expected, so inertia should be considered together with the elbow curve and other clustering metrics.

### 8.6 Additional K-Means Evaluation Metrics

### **Additional Clustering Evaluation Metrics**

| Sr. No. | Number of Clusters (K) | Davies–Bouldin Index (Lower is Better) | Calinski–Harabasz Index (Higher is Better) |
| ------- | ---------------------- | -------------------------------------- | ------------------------------------------ |
| 1       | 2                      | 0.4975                                 | 519.55                                     |
| 2       | 3                      | 0.7177                                 | 577.90                                     |
| 3       | 4                      | 0.9223                                 | 490.10                                     |
| 4       | 5                      | 1.0083                                 | 419.80                                     |
| 5       | 6                      | 1.1847                                 | 387.20                                     |

Best Results:

- K = 2: Lowest Davies–Bouldin Index (0.4975), indicating better cluster separation.
- K = 3:Highest Calinski–Harabasz Index (577.90), indicating strong cluster structure.

K = 2 has the strongest silhouette and Davies–Bouldin results. K = 3 has the highest Calinski–Harabasz score and is a useful alternative when a more detailed segmentation is desired.

### 8.7 Comparing Cluster Counts Across Algorithms

The extended clustering experiment evaluates K-Means, K-Medoids, and Hierarchical Clustering at **K = 2, 3, 4, and 5**. It records cluster assignments, cluster distributions, and cluster profiles for each configuration.

For these three algorithms, the notebook also calculates cluster profiles using the original feature values:

- Number of records in each cluster.
- Average followers.
- Average friends.
- Retweet percentage.
- Average retweet count.
- Average tweet length.

This makes it possible to compare not only the evaluation scores but also what each cluster represents.

The K-Means experiment separately tests K = 2 through K = 10. The detailed K = 6 result in this README is from that K-Means sweep. The extended all-algorithm profile loop in the notebook uses K = 2 through K = 5.

### 8.8 DBSCAN Parameter Experiments

DBSCAN does not use K as its main cluster-count parameter. Instead, the notebook tests different `eps` values while keeping `min_samples = 5`.

### DBSCAN Hyperparameter Tuning

| Sr. No. | Parameter     | Values Tested                     |
| ------- | ------------- | --------------------------------- |
| 1       | `eps`         | 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.5 |
| 2       | `min_samples` | 5                                 |

For each configuration, the experiment records the number of clusters, number of noise points, and silhouette score calculated on non-noise records.

### 8.9 Comparison of the Four Clustering Algorithms

The notebook's selected four-algorithm comparison uses K = 2 for K-Means, K-Medoids, and Hierarchical Clustering, and `eps = 1.1`, `min_samples = 5` for DBSCAN.

### **Comparative Performance of Clustering Algorithms**

| Sr. No. | Algorithm           | Clusters | Cluster Sizes | Silhouette Score | Davies–Bouldin Index | Calinski–Harabasz Index | Noise Points |
| ------- | ------------------- | -------- | ------------- | ---------------- | -------------------- | ----------------------- | ------------ |
| 1       | K-Means             | 2        | 52 / 299      | 0.6523           | 0.4975               | 519.55                  | 0            |
| 2       | K-Medoids           | 2        | 301 / 50      | 0.654            | 0.4757               | 516.13                  | 0            |
| 3       | Hierarchical (Ward) | 2        | 303 / 48      | 0.6535           | **0.4640**           | 499.66                  | 0            |
| 4       | DBSCAN              | 3        | 262 / 42 / 7  | 0.5574\*         | 0.4306\*             | 343.68\*                | 40           |

*Note: DBSCAN metrics marked with an asterisk are calculated excluding noise points.

Key Observations:

1. K-Medoids achieved the highest Silhouette Score (0.6548).
2. Hierarchical Clustering achieved the lowest Davies–Bouldin Index (0.4640).
3. K-Means achieved the highest Calinski–Harabasz Index (519.55).
4. DBSCAN identified 40 noise points and formed 3 clusters.

Overall: K-Medoids performed best according to the Silhouette Score, while different evaluation metrics favored different algorithms.

DBSCAN's evaluation metrics exclude its 40 noise points (11.4% of the dataset), so these values are not directly comparable with the other algorithms' metrics.

### 8.10 Cluster Interpretation

The cluster profiles show that the algorithms mainly separate tweets according to engagement and account characteristics.

For the K-Means K = 2 result:

- One smaller cluster contains long original tweets, with an average tweet length of approximately 249.7 characters and no retweets in the cluster profile.
- The larger cluster contains more retweet-driven content, with approximately 73.6% retweets, an average retweet count of approximately 1,212, and a shorter average tweet length.

For K-Means K = 3, the groups can be interpreted as:

1. Long original tweets.
2. Shorter, mostly original tweets with relatively low engagement.
3. Highly retweeted content.

The topic labels are distributed across clusters rather than forming separate topic-specific groups. This is expected because topic was not included as a clustering feature.

### 8.11 Clustering Evaluation and Selection

- K-Means K = 2 has a silhouette score of 0.6523.
- K-Medoids K = 2 has the highest silhouette score among the four-algorithm comparison, at 0.6548.
- Hierarchical Clustering has the lowest Davies–Bouldin Index in that comparison, at 0.4640.
- DBSCAN identifies three dense clusters and 40 noise records at the selected parameters.

The three partitioning/hierarchical approaches have close silhouette scores. Each performs best on a different evaluation measure, so the scores should be considered together with the cluster profiles and the purpose of the analysis. The notebook's K-Means K-selection step chooses the K value with the highest silhouette score.

## 9. Snowflake Data Warehouse and ETL

### 9.1 Overview

Snowflake is used as the cloud data warehouse for storing and querying the Twitter dataset in a structured format. SQL scripts are organized into an ETL workflow that moves data from a source table into a staging table, validates the records, creates dimension and fact tables, and loads the analytical warehouse.

**Database:** `TWITTER_DWW`  
**Warehouse referenced by the scripts:** `HOTEL_WH`

The warehouse and database are prerequisites referenced by the SQL scripts. The scripts create the `STAGING` and `ANALYTICS` schemas, but do not create the warehouse or database themselves.

### 9.2 Data Warehouse Schema

The implemented design is a **Star Schema** with one central fact table and two dimension tables.

| Table | Type | Purpose |
|---|---|---|
| `FACT_TWEET` | Fact | Stores tweet-level records and measurable engagement attributes |
| `DIM_USER` | Dimension | Stores user identifiers and user labels |
| `DIM_TOPIC` | Dimension | Stores the topic/category names |

**Fact table grain:** one row per source tweet record.

### 9.3 Fact Table and Dimension Attributes
### 1. DIM_USER (User Dimension Table)

| Sr. No. | Attribute    | Description                                                   |
| ------- | ------------ | ------------------------------------------------------------- |
| 1       | `USER_KEY`   | Auto-increment surrogate primary key.                         |
| 2       | `USER_ID`    | Original user identifier (natural key).                       |
| 3       | `USER_LABEL` | User description, including `Twitter User` or `Unknown User`. |

### 2. DIM_TOPIC (Topic Dimension Table)

| Sr. No. | Attribute    | Description                           |
| ------- | ------------ | ------------------------------------- |
| 1       | `TOPIC_KEY`  | Auto-increment surrogate primary key. |
| 2       | `TOPIC_NAME` | Topic or category name.               |

### 3. FACT_TWEET (Fact Table)

| Sr. No. | Attribute         | Description                                        |
| ------- | ----------------- | -------------------------------------------------- |
| 1       | `FACT_TWEET_KEY`  | Auto-increment surrogate primary key.              |
| 2       | `TWEET_ID`        | Original tweet identifier from the source dataset. |
| 3       | `USER_KEY`        | Foreign key referencing `DIM_USER`.                |
| 4       | `TOPIC_KEY`       | Foreign key referencing `DIM_TOPIC`.               |
| 5       | `TWEET_TEXT`      | Original tweet text.                               |
| 6       | `RETWIT`          | Indicates whether the tweet is a retweet.          |
| 7       | `RETWIT_COUNT`    | Number of retweets received.                       |
| 8       | `FOLLOWERS_COUNT` | Number of followers of the user.                   |
| 9       | `FRIENDS_COUNT`   | Number of accounts followed by the user.           |
Surrogate keys are used to connect fact records with their dimensions. The original user ID, topic name, and tweet ID remain the natural/source identifiers.

### 9.4 ETL Process

The SQL scripts are organized in numerical execution order.

Step 1 – Create Schemas (`00_create_schema.sql`)

- Select the existing Snowflake warehouse and database.
- Create the `STAGING` schema if it does not already exist.
- Create the `ANALYTICS` schema if it does not already exist.
- Display the schemas to verify their availability.

Step 2 – Create and Load Staging (`01_create_staging.sql`)

- Copy the eight source columns from `PUBLIC.TWITTER_DW`.
- Create or replace `STAGING.TWITTER_RAW`.
- Inspect the staging table structure.
- Count the staging records and preview sample rows.
- Compare source and staging row counts.

The original source table is not modified by this staging step.

Step 3 – Validate Staging (`02_validate_staging.sql`)

Data quality checks include:

- Total record count.
- Missing values in each source column.
- Distinct user count.
- Tweet count by topic.
- Duplicate tweet ID checks.
- Original tweet versus retweet counts.
- Minimum, maximum, and average values for numerical attributes.

Step 4 – Create Dimension Tables (`03_create_dimensions.sql`)

- Create `DIM_USER` with an auto-increment `USER_KEY`.
- Create `DIM_TOPIC` with an auto-increment `TOPIC_KEY`.
- Define primary key metadata.
- Inspect the created table structures.

Step 5 – Create Fact Table (`04_create_fact_table.sql`)

- Create `FACT_TWEET`.
- Generate `FACT_TWEET_KEY` as an auto-increment surrogate key.
- Store tweet ID, user key, topic key, tweet text, retweet flag, and engagement attributes.
- Define primary key and foreign key metadata.

Step 6 – Load Dimensions (`05_load_dimensions.sql`)

- Insert an `Unknown User` dimension record to handle source rows with missing user IDs.
- Insert distinct non-null user IDs from staging.
- Insert distinct topic names from staging.
- Use `NOT EXISTS` checks to avoid inserting records that are already present.
- Verify dimension row counts and inspect the loaded records.

Step 7 – Load Fact Table (`06_load_fact.sql`)

- Read source records from `STAGING.TWITTER_RAW`.
- Join the staging records to `DIM_USER` and `DIM_TOPIC`.
- Resolve the user and topic surrogate keys.
- Map missing user IDs to the `Unknown User` dimension record.
- Insert tweet-level records into `FACT_TWEET`.
- Use a `NOT EXISTS` check on tweet ID to avoid loading an already-present tweet ID.
- Compare staging and fact record counts.

Step 8 – Analytical SQL Queries (`07_basic_queries.sql`)

The query script includes:

1. Display all records from the fact table.
2. Display the first ten tweet records.
3. Count total tweets.
4. Display topic dimension records.
5. Display the first ten user dimension records.
6. Retrieve tweets marked as retweets.
7. Retrieve tweets with zero retweet count.
8. Retrieve tweets from accounts with more than 1,000 followers.
9. Count tweets topic-wise by joining the fact and topic dimension tables.
10. Display the top ten tweets by retweet count.

### 9.5 ETL Workflow Summary

`Source CSV / Source Table` → `STAGING.TWITTER_RAW` → `Data Validation` → `DIM_USER + DIM_TOPIC` → `FACT_TWEET` → `Analytical SQL Queries`

The source CSV is loaded into `TWITTER_DWW.PUBLIC.TWITTER_DW` as a separate source-loading step. The provided ETL scripts then create the staging copy and load the analytical tables.

### 9.6 Data Warehouse Design Notes

- The design is a star schema because the fact table connects directly to the two dimension tables.
- The fact table grain is one row per source tweet record.
- There is no date dimension because the supplied dataset does not contain a timestamp attribute.
- The SQL scripts define primary key and foreign key constraints as metadata. Standard Snowflake tables do not enforce these constraints in the same way as many traditional relational databases.
- The ETL scripts use `CREATE OR REPLACE` for the staging table and `NOT EXISTS` checks for dimension/fact loading. Review the scripts before rerunning them in an environment containing important data.

## 10. Power BI Dashboard

Power BI is used to present the classification, pattern mining, and clustering results in an eight-page report.
### 10. Power BI Report Structure

| Page No. | Report Section                           | Main Contents                                                                              |
| -------- | ---------------------------------------- | ------------------------------------------------------------------------------------------ |
| 1        | Overview                                 | Dataset summary, topic distribution, cleaning summary, and classification accuracy.        |
| 2        | Supervised – Algorithms                  | Comparison of classification algorithms and cross-validation results.                      |
| 3        | Supervised – Performance                 | Model evaluation metrics, confusion matrix, and class-wise performance.                    |
| 4        | Pattern Mining                           | Frequent itemsets, association rules, support, confidence, lift, and algorithm comparison. |
| 5        | Unsupervised Dataset                     | Clustering feature information, retweet distribution, and data preparation.                |
| 6        | Clustering Parameters and Best Algorithm | K selection, silhouette score, clustering parameters, and DBSCAN analysis.                 |
| 7        | Clustering Comparison                    | PCA cluster visualizations and comparison of clustering metrics.                           |
| 8        | K-Medoids Implementation                 | Cluster profiles, topic distribution, representative medoids, and tweet-level analysis.    |

**Note:** The repository contains the PDF export of the Power BI report. However, the editable Power BI `.pbix` file is not included. Therefore, its internal data model and refresh configuration cannot be verified using the PDF alone.

### 11. Technologies Used**

| Sr. No. | Category                 | Tools / Technologies                                |
| ------- | ------------------------ | --------------------------------------------------- |
| 1       | Programming Language     | Python                                              |
| 2       | Development Environment  | Jupyter Notebook                                    |
| 3       | Data Processing          | Pandas, NumPy                                       |
| 4       | Machine Learning         | Scikit-learn                                        |
| 5       | Text Feature Extraction  | TF-IDF                                              |
| 6       | Classification           | Naive Bayes, Logistic Regression, Linear SVM        |
| 7       | Pattern Mining           | Apriori, FP-Growth, mlxtend                         |
| 8       | Clustering               | K-Means, K-Medoids, Hierarchical Clustering, DBSCAN |
| 9       | Dimensionality Reduction | PCA                                                 |
| 10      | Data Visualization       | Matplotlib, Seaborn                                 |
| 11      | Data Warehousing         | Snowflake                                           |
| 12      | Query Language           | SQL                                                 |
| 13      | Business Intelligence    | Microsoft Power BI                                  |
| 14      | Version Control          | Git and GitHub                                      |
## 12. Repository Structure

```text
twitter-social-media-analytics/
│
├── data/
│   ├── original/
│   │   └── twitter_dataset.csv
│   └── preprocessed/
│       └── preprocessed_twitter_data.csv
│
├── notebooks/
│   ├── 01_data_collection.ipynb
│   ├── 02_data_preprocessing.ipynb
│   ├── 03_supervised_learning.ipynb
│   ├── 04_unsupervised_ learning.ipynb
│   └── unsupervised_twitter_data.csv
│
├── snowflake/
│   └── etl/
│       ├── 00_create_schema.sql
│       ├── 01_create_staging.sql
│       ├── 02_validate_staging.sql
│       ├── 03_create_dimensions.sql
│       ├── 04_create_fact_table.sql
│       ├── 05_load_dimensions.sql
│       ├── 06_load_fact.sql
│       └── 07_basic_queries.sql
│
├── powerbi/
│   └── TWITTER DASHBOARD .pdf
│
├── requirements.txt
├── .gitignore
└── README.md
```

## 13. Installation and Execution

### 13.1 Prerequisites

- Python 3.11 recommended for the notebook environment.
- Git.
- Jupyter Notebook or JupyterLab.
- Snowflake account for the data warehouse section.
- Microsoft Power BI Desktop to open/edit a PBIX report; the included PDF can be viewed with a PDF reader.

### 13.2 Clone the Repository

```bash
git clone https://github.com/Vaibhav34-2006/-twitter-social-media-analytics-.git
cd -twitter-social-media-analytics-
```

### 13.3 Create a Virtual Environment

```bash
python3 -m venv .venv
```

Activate it on macOS/Linux:

```bash
source .venv/bin/activate
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### 13.4 Install Dependencies

```bash
pip install --upgrade pip
pip install -r requirements.txt
pip install mlxtend scikit-learn-extra
```

### 13.5 Launch Jupyter

```bash
jupyter notebook
```

Open the `notebooks/` directory and execute the notebooks in order:

1. `01_data_collection.ipynb`
2. `02_data_preprocessing.ipynb`
3. `03_supervised_learning.ipynb`
4. `04_unsupervised_ learning.ipynb`

Check notebook-relative file paths before running cells. The unsupervised notebook was also run in Google Colab and contains Colab-specific download/import cells that may need to be skipped or adjusted when running locally.

### 13.6 Snowflake Execution

The SQL scripts are located in `snowflake/etl/` and should be reviewed and executed in numerical order.

Before running the scripts:

1. Ensure the `HOTEL_WH` warehouse exists or update the scripts to use your warehouse name.
2. Ensure the `TWITTER_DWW` database exists or create it.
3. Load the original CSV into `TWITTER_DWW.PUBLIC.TWITTER_DW` using the expected source column names.
4. Execute scripts `00` through `07` in order.
5. Verify the staging, dimension, and fact table contents using the included validation queries.

Do not store Snowflake passwords, tokens, or other credentials in the repository.

### 13.7 Power BI

Open `powerbi/TWITTER DASHBOARD .pdf` to review the eight-page dashboard export.

## 14. Key Results

### **12. Overall Project Results and Summary**

| Sr. No. | Area                                       | Result                                                                        |
| ------- | ------------------------------------------ | ----------------------------------------------------------------------------- |
| 1       | Original Dataset                           | 351 tweets across 5 topics.                                                   |
| 2       | Supervised Dataset                         | 300 tweets after data cleaning.                                               |
| 3       | Best Classification Model                  | Hybrid Word + Character TF-IDF with Linear SVM.                               |
| 4       | Best Test Accuracy                         | 86.67%                                                                        | 
| 5       | Best Weighted F1-score                     | 86.06%                                                                        |
| 6       | Hybrid Model Cross-Validation Accuracy     | 84.13%                                                                        |
| 7       | Pattern Mining                             | 21 frequent itemsets and 2 association rules at 3% minimum support.           |
| 8       | Highest K-Means Silhouette Score (K = 2–6) | 0.6523 at K = 2.                                                              |
| 9       | Clustering Methods                         | K-Means, K-Medoids, Hierarchical Clustering, and DBSCAN.                      |
| 10      | Data Warehouse                             | Snowflake Star Schema with 1 Fact Table and 2 Dimension Tables.               |
| 11      | ETL Process                                | Staging, validation, dimension loading, fact loading, and analytical queries. |
| 12      | Dashboard                                  | 8-page Microsoft Power BI Report.                                             |

## 15. Limitations and Future Improvements

### Current Limitations

- The original dataset contains 351 records, which is small for broad social-media conclusions.
- The original dataset source and labelling process are not documented.
- The source contains duplicate tweet texts and user identifiers represented with limited precision.
- The supervised test set contains 60 tweets, so one prediction changes test accuracy by approximately 1.67 percentage points.
- The clustering workflow uses numerical engagement and account features rather than tweet text.
- The topic labels are not used to create clusters; therefore, clusters should not be interpreted as topic categories.
- The Snowflake source CSV upload is a separate manual step before the SQL ETL scripts run.
- The Power BI report is included as a PDF export; the editable PBIX file is not included.

### Future Improvements

- Use a larger dataset with documented provenance and collection dates.
- Preserve user identifiers accurately and include timestamps where available.
- Improve text preprocessing with language detection, hashtag segmentation, and emoji handling.
- Explore transformer-based NLP models for topic classification.
- Tune model hyperparameters using a larger validation strategy.
- Explore text embeddings and text-aware clustering.
- Automate data ingestion and Snowflake ETL scheduling.
- Build a direct Snowflake-to-Power BI connection with refresh configuration.
- Deploy the trained classification model as an API.

## 16. Author

**Vaibhav Mali**

- GitHub: [Vaibhav34-2006](https://github.com/Vaibhav34-2006)
- LinkedIn: [Vaibhav Mali](https://linkedin.com/in/vaibhav-mali-1b4071331)

---

*Twitter Social Media Analytics — combining data mining, machine learning, data warehousing, and business intelligence to explore social media data.*
