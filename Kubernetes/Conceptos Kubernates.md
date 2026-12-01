Kubernetes Control Plane Components


**kube-apiserver:** Serves the Kubernetes API. This allows users to interact with the cluster.

**etcd**: Kubernetes cluster datastore. 

**kube-scheduler**: Schedules pods on availables workers nodes.

**kube-controller-manager**: Runs and manage a series of controllers that provide a wide range of functionality. Some of this controllers are:

**Node Controller**: Monitors the health of worker nodes. Example: If a node stops responding for a set period (default ~5 minutes), the controller marks it as NotReady and starts rescheduling pods on other healthy nodes.

   **Replication Controller**: Ensures the correct number of pod replicas are running. Example: If a Deployment specifies 3 replicas but only 2 are running, the controller will create another pod to match the desired state.

   **Deployment Controller:** Manages updates and rollbacks for Deployments. Example: If a new image version is deployed, it ensures a smooth rollout, updating pods gradually and rolling back if failures occur.

   **StatefulSet Controller**: Manages stateful applications with stable identities and persistent storage. Example: Ensures database instances in a StatefulSet (e.g., PostgreSQL, Cassandra) start in order and maintain consistent network identities.

   **DaemonSet Controller**: Ensures a pod runs on all (or specific) nodes. Example: Runs system monitoring agents like Fluentd or Prometheus Node Exporter on every node.

   **Job Controller:** Runs and tracks completion of batch jobs. Example: Ensures a pod completes a task (e.g., data processing), then terminates it after completion.

   **CronJob Controller**: Manages periodic tasks based on a schedule (like a Linux cron job).

   **Service Account Token Controller**: Creates and manages service account tokens for API authentication. Example: Automatically generates a token for new service accounts so pods can authenticate to the Kubernetes API.

   **Endpoint Controller**: Manages the mapping of services to their associated pods. Example: When a new pod starts, it updates the corresponding Service to route traffic to the new pod.