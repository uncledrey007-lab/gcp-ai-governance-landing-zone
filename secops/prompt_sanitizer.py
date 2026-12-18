import os
from google.cloud import dlp_v2

def scrub_prompt(project_id: str, text: str, region: str = "europe-north1") -> str:
    client = dlp_v2.DlpServiceClient()
    parent = f"projects/{project_id}/locations/{region}"
    req = {"parent": parent, "item": {"value": text}, "deidentify_config": {"info_type_transformations": {"transformations": [{"primitive_transformation": {"replace_with_info_type_config": {}}}]}}}
    return client.deidentify_content(request=req).item.value
