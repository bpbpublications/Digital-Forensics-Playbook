# recipe112.md

## Querying the instance ID and details about the volume
Update the instance ID below with your instance ID before running this commmand.

```
aws ec2 create-snapshots \
  --instance-specification InstanceId=i-05f6aa8xxxxxx2b30,ExcludeBootVolume=false \
  --description "Forensics snapshot of i-05f6aa8xxxxxx2b30 on $(date -u +%F)Z" \
  --copy-tags-from-source volume \
  --tag-specifications "ResourceType=snapshot,Tags=[{Key=Case,Value=DFIR},{Key=SourceInstance,Value=i-05f6aa8xxxxxx2b30}]"
```