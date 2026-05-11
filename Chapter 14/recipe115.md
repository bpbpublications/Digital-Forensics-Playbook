# recipe115.md

## Get the list of all the disks attached to the VM
Update the below command with your VM Name and Resource Group before running it.

```
az vm show \
  --name wp-xxxxxx-website \
  --resource-group WP-xxxxxx-WEBSITE_GROUP \
  --query "storageProfile.{OSDisk:osDisk, DataDisks:dataDisks}" \
  --output json
```

## Create VM Snapshot
Update the below command with your Resource Group, Subscription ID, and Disk ID before running it.


```
az snapshot create \
  --resource-group WP-xxxxxx-WEBSITE_GROUP \
  --source /subscriptions/fa480b5c-xxxx-4467-xxxx-ca8f076c5a09/resourceGroups/wp-xxxxxx-website_group/providers/Microsoft.Compute/disks/wp-xxxxxx-website_OsDisk_1_fb67c3ccba6344xxxxxx435d2541789b \
  --name forensic-test-snap-20251026 \
  --tags Purpose=Forensics CreatedBy=DFIR \
  --output table
```

