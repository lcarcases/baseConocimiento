
**Control Plane:**

The **Control Plane** in Kubernetes is the component responsible for managing and orchestrating the cluster. It makes global decisions about the cluster (like scheduling) and detects/responds to cluster events (like restarting a failed pod).

Essentially, the control plane ensures the desired state of the cluster matches the actual state by coordinating the activities of worker nodes and managing workloads.

Key Components of the Control Plane:

1. **API Server (`kube-apiserver`)**
    
    - The **front-end** of the Kubernetes control plane.
    - Exposes the Kubernetes API, handling requests (e.g., from `kubectl` or other components).
    - All communication between cluster components passes through the API server.
2. **Scheduler (`kube-scheduler`)**
    
    - Assigns pods to worker nodes based on factors like resource availability, node affinity, and constraints.
    - Ensures efficient resource usage and workload distribution.
3. **Controller Manager (`kube-controller-manager`)**
    
    - Runs various controllers that monitor the state of the cluster and adjust to maintain the desired state.
    - Examples of controllers:
        - **Node Controller** – Handles node failures.
        - **Replication Controller** – Ensures the correct number of pod replicas are running.
        - **Endpoint Controller** – Manages service endpoints.
4. **etcd**
    
    - A distributed **key-value store** that serves as Kubernetes’ backing store for all cluster data (e.g., pod states, configs, secrets).
    - Highly available and consistent, ensuring the cluster’s configuration and state are preserved even after restarts.
5. **Cloud Controller Manager** (Optional)
    
    - Integrates Kubernetes with cloud provider APIs (e.g., AWS, GCP, Azure).
    - Manages services like load balancers, node provisioning, and storage integration.

---

How It Works:

- The control plane maintains the **desired state** by reconciling cluster events against user-defined configurations (manifests).
- If a pod crashes, the control plane detects it and reschedules a new pod to restore the desired state.
- All decisions (scheduling, scaling, health checks) are handled by the control plane.

---

Control Plane vs. Worker Nodes:

|**Aspect**|**Control Plane**|**Worker Nodes**|
|---|---|---|
|**Role**|Manages cluster state and orchestration|Runs applications and workloads|
|**Components**|API Server, Scheduler, Controllers, etcd|Kubelet, Kube Proxy, Container Runtime|
|**Focus**|Cluster-wide decisions|Pod execution and node-level operations|

---

High Availability:

  In production, the control plane is often **replicated across multiple nodes** to ensure high availability and resilience.

**Nodes:**

**Node Group**

**Services:**

**Deployments:**

**Ingress:**

**Load Balancer:**

**ConfigMap:**

**DaemonSet:** 

**Service Account:** 

Is an **identity** used by pods to interact with the Kubernetes API. It allows the pod to perform actions within the cluster, such as reading secrets, listing pods, or modifying resources.

Whenever you access your Kubernetes cluster with kubectl, you are authenticated by Kubernetes with your user account. User accounts are meant to be used by humans. But when a pod running in the cluster wants to access the Kubernetes API server, it needs to use a service account instead. Service accounts are just like user accounts but for non-humans.

```
apiVersion: v1
kind: ServiceAccount
metadata:
  name: app-service-account
  namespace: my-namespace

```

This is how is referenced inside a Pod:

```
apiVersion: v1
kind: Pod
metadata:
  name: app-pod
spec:
  serviceAccountName: app-service-account
  containers:
  - name: app
    image: my-app-image

```



Why Use Service Accounts?

- **Security:** Allows fine-grained access control to cluster resources.
- **Isolation:** Different pods can have different permissions.
- **Automation:** Enables pods to interact with the API server programmatically.

**Role:**

A **Role** defines a set of permissions (rules) that allow or deny access to certain Kubernetes resources within a namespace.

- A **Role** is namespace-specific.
- A **ClusterRole** provides cluster-wide permissions.

```
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: my-namespace
  name: pod-reader
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get", "list", "watch"]

```

In the code Role above we are authorizing access to get, list and watch pods

**Cluster Role**

A **ClusterRole** in Kubernetes is a cluster-wide authorization object that defines a set of permissions to access resources across the entire cluster or within specific namespaces.

Unlike a **Role**, which is limited to a single namespace, a **ClusterRole** applies to **all namespaces** by default. It can also manage non-namespaced resources like nodes, persistent volumes, or cluster-level configurations (e.g., CustomResourceDefinitions).

```
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: node-reader
rules:
- apiGroups: [""]
  resources: ["nodes"]
  verbs: ["get", "list", "watch"]

```


**RoleBinding (and ClusterRoleBinding):**

Definition:
   RoleBinding links a **Role** to a **ServiceAccount**, allowing the service account to assume the permissions specified in the role.

   RoleBinding applies within a specific namespace.
   
   ClusterRoleBinding can bind a **ClusterRole** to a **ServiceAccount** across the entire cluster.
   
   Example:

```
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: read-pods-binding
  namespace: my-namespace
subjects:
- kind: ServiceAccount
  name: app-service-account
  namespace: my-namespace
roleRef:
  kind: Role
  name: node-reader
  apiGroup: rbac.authorization.k8s.io
 
```


Key Differences:

|**Aspect**|**Role**|**Service Account**|
|---|---|---|
|**Purpose**|Defines permissions for resources|Acts as an identity for pods|
|**Scope**|Namespace (Role) or Cluster-wide (ClusterRole)|Namespace or cluster-wide (rarely)|
|**Type of Object**|Authorization (what can be done)|Authentication (who is making the call)|
|**Usage**|Restricts API actions (get, list, etc.)|Identifies pod interactions|

How They Work Together:

1. A **ServiceAccount** is created (or the default one is used).
2. A **Role** or **ClusterRole** is created to define access rules.
3. A **RoleBinding** or **ClusterRoleBinding** links the **ServiceAccount** to the **Role** or **ClusterRole**.
4. Pods using the **ServiceAccount** will have the permissions specified by the **Role** through the binding.

Example Workflow:

1. Create a `ServiceAccount` for an application.
2. Define a `Role` allowing access to secrets in a namespace.
3. Bind the `Role` to the `ServiceAccount` using `RoleBinding`.
4. Deploy a pod that uses the `ServiceAccount`. Now the pod can read secrets but not modify other resources.

This setup enhances security by following the **principle of least privilege**, ensuring pods only have the permissions they require.

**DaemonSet:**

