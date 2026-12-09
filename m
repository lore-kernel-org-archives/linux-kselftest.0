Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856115;
	b=K8mvUVmNt/XBsb9d+bwFISanA4Ag2jDdD06nDKTOJnPz+4AtengdFObnOy1573UTBRda
	 ff7j+0G7fTkftibcVWT6I6VJ4Nk8/z/TbucJfRAGACN9UogueqlJMxU2G+1UqQww8R+Sj
	 IYfPzx/GrXqE9rcREpeBv3bs8ftma6SCcn9Th/qsn6+ekZe4icC10hZ5m3RjNoY37kfKA
	 hIY7kexAM/R6Kj4CRcqcqmy9j/X2iHrEJRbHZfWQKGQ8NLMQJ+yMYTsuJcpGVXvEf4Zmk
	 jjETzFSJemAfLyNwnkYfYZ2l1D9syFYkv3MA2C4y8nunXPosJUxf+pxQJbhsoaD4YFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/fsWBObHNFEiTMHa9fDxLk6xNPwbBmaHvSxxiWhaGUk=;
	b=jqFmJ3aD/tVSY8NB7MrRwSurPsKS8xXnROjYd6EGJ3xhIoADLjy8TAg65AzQK77m3ZcJ
	 7GasvxSBWZDWAMP6kI9EloQKyCEBSVDVBrMRN9EQ+uMmFzDi5dcZfivlmSOyIdzgFy1z6
	 JpK7JZUDWLleWkmcFgnpCQoOtsQ7JjhvlUwGYj53jemJG3a0T8uFP1mjhSchfd3Xr1yEk
	 0wFf9owhXLON7NIXtpxMcZ2Ik4BOhacXBVtyCjl3o2CrMRQIfcclE4hXylBVp9/7eHdmH
	 qYXJYEVA91MnV207Ty0kA6ZrvqRc5m+tn3VlXsJNomqPMabg99fslZDGfqvw10e53jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UInISA+u;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AB8606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 22:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UInISA+u
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b595601695so13424697b3.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 14:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856114; x=1797460914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fsWBObHNFEiTMHa9fDxLk6xNPwbBmaHvSxxiWhaGUk=;
        b=UInISA+ugzfocI6H9zdC2H0rz/S2/InUzqMJGQtxkAmp/IymDuMedPmPB7Cgps6gOk
         mqXdqrx5jowfgTYue/9prwi+LPoiBhytlZTSGaNPSmShBLgqiprrrKgA304BgAJviCw8
         8BgHT/OO+LEY5UCfuG98JOEvPtC1c5e1mgQON0fvY3dHtc9Nqt6LyuJojEm/phsQ6D5s
         vcCYk++4dw9QhIX5XtcQKtRjNvJH/YD0cKXwlxx34YaIU7iQhg9sxNaaehHbETkFAuvp
         9+nWr9Wk5pAqckMT5+BVqc0hJz7PcygNnOpkP0YEgMsqcfRBCc06Gv7OjAoId1rHyATH
         Y0FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856114; x=1797460914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fsWBObHNFEiTMHa9fDxLk6xNPwbBmaHvSxxiWhaGUk=;
        b=xESD1ho+inHdT7x/t5/5gBbo8ChNbh+A1YC+hEPbt+uXfGNldt/GDeDUI4SI4RX06/
         WLfPdowDMnbg5VxslmKz0RQkHNleMpJYHt8UJ9D64/671/xtcamVKywJHCi1VgFsGaHF
         hxhCYlKaNkzne0VyiEIXRB4SP0CqTO3o8WsY/ERLzzcroC7BwLqGn71uvZdPeHAio35q
         +hQSCP+B1pgxkmmTMs5fYLlrY6tfuq0VEthIA8sQM7p1cPccZ8URGeSpjgsPDJIcBIdj
         8MxFn0XMJEtmtnNp9GUmq9Xcc4lstRrw2MyEXX23NQlelyIYNbuLX34GQfcW8QWWjJUm
         cU3Q==
X-Gm-Message-State: APuU4Z8g4FmQ0djDYYLTwfuS1FLEBzqkjnHPbIigAGV6Nd8H5qEXijeW
	+3U9dg3gW46hfQz7IWE3We/7+J1l3HEVCheZ/n+CK1WCINejle9YomZd
X-Gm-Gg: AZFdTZf4x8a27gI8z2CN5l78D4M6kzFPX/6c3mAAKee0Dzo5P6PdBrh49/uQipokr5A
	As3tJUrxMLlBR0P5+Fn7Gtb2udUVeunisRgjrRRNY6+/dmrHQ9bsWcbbrvxF5TJOXGpdIZ9gCCz
	RiVlNB9qNEsx1ESCQNg+PODLhscMGqDow/zdF0bKXu63NwKYhOe1d7jy3pVRQQdZcsnqvMr4sTI
	2jcdr3heEVp/IH0SFmIafDnGTx3jmLTjkwuMGPN7xWNlLzGWuzjcvMFjZizw1tGXuBR5TuHuKJ+
	TVlBMiGI13BcLz/jNaBGzBWjqXz3a8nAs9mQk5z6H+3RXxpYhtrigKIEX+wW8ivxe/8D7oV7eKs
	oZtJtuZDg6WKvWb+YsfwIuC2jzAIB9FNgsf+NZzTjrdukDN8ZbvTEAnfswKjwRs819SaZ/LNCaa
	dThgaI3cVtc1gwOJ+tuEn0F+u2cchHKpKI7tCskStNLLGaszqcYeozbcFrnyaQDZhpPXayfWBr7
	mMZQ8QO3rYPoWpDH3p7PfSbiL41sz6WIYcdkaYEEqaN5TNA6QlPN9gqpfpVLn8HLaROmm6Uom1W
	ytz2DvuLlhkO+8YweK5HtFMGTeoRuzJdPA==
X-Received: by 2002:a05:690c:b8b:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b735a997d8mr17400117b3.37.1796856113608;
        Wed, 09 Dec 2026 14:41:53 -0800 (PST)
Received: from localhost ([2600:1700:9630:9b0::47])
        by smtp.gmail.com with UTF8SMTPSA id 00721157ae682-8b7366c0bf8sm16397657b3.28.2026.12.09.14.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:41:53 -0800 (PST)
From: Amy Yau <ilovecashyau@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: devices: probe: Add PCIe link and reset stress checks
Date: Wed,  9 Dec 2026 17:41:49 -0500
Message-ID: <20261209224149.1745-1-ilovecashyau@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add an optional --stress-pci flag to test_discoverable_devices.py to
verify PCIe link speed/width retention and config space IDs, and check
device recovery and AER error counters after triggering a sysfs reset.

Signed-off-by: Amy Yau <ilovecashyau@gmail.com>
---
 .../probe/test_discoverable_devices.py        | 141 ++++++++++++++++--
 1 file changed, 126 insertions(+), 15 deletions(-)
 mode change 100755 => 100644 tools/testing/selftests/devices/probe/test_discoverable_devices.py

diff --git a/tools/testing/selftests/devices/probe/test_discoverable_devices.py b/tools/testing/selftests/devices/probe/test_discoverable_devices.py
old mode 100755
new mode 100644
index d7a2bb91c807..7025703994e4
--- a/tools/testing/selftests/devices/probe/test_discoverable_devices.py
+++ b/tools/testing/selftests/devices/probe/test_discoverable_devices.py
@@ -18,7 +18,9 @@ import argparse
 import glob
 import os
 import re
+import struct
 import sys
+import time
 import yaml
 
 # Allow ksft module to be imported from different directory
@@ -242,7 +244,7 @@ def fill_meta_keys(child, parent=None):
     child["meta"]["pathname"] = pathname
 
 
-def parse_device_tree_node(current_node, parent_sysfs=None):
+def parse_device_tree_node(current_node, parent_sysfs=None, stress_pci=False):
     if not parent_sysfs:
         fill_meta_keys(current_node)
 
@@ -264,26 +266,30 @@ def parse_device_tree_node(current_node, parent_sysfs=None):
             os.path.exists(sysfs_dir), current_node["meta"]["pathname"] + ".device"
         )
         check_driver_presence(sysfs_dir, current_node)
+        if stress_pci and current_node["meta"].get("type") == "pci-device":
+            stress_pci_device(sysfs_dir, current_node)
     else:
         for child_device in current_node["devices"]:
             fill_meta_keys(child_device, current_node)
-            parse_device_tree_node(child_device, sysfs_dir)
+            parse_device_tree_node(child_device, sysfs_dir, stress_pci=stress_pci)
 
 
-def count_tests(device_trees):
+def count_tests(device_trees, stress_pci=False):
     test_count = 0
 
-    def parse_node(device):
+    def parse_node(device, parent=None):
         nonlocal test_count
+        if parent:
+            dev_type = parent["type"].replace("controller", "device")
+            if dev_type == "usb-device":
+                test_count += len(device.get("interfaces", [])) * 2
+            else:
+                test_count += 2
+                if stress_pci and dev_type == "pci-device":
+                    test_count += 2
         if device.get("devices"):
             for child in device["devices"]:
-                parse_node(child)
-        else:
-            if device.get("interfaces"):
-                test_count += len(device["interfaces"])
-            else:
-                test_count += 1
-            test_count += 1
+                parse_node(child, device)
 
     for device_tree in device_trees:
         parse_node(device_tree)
@@ -314,22 +320,127 @@ def get_board_filenames():
     return filenames
 
 
-def run_test(yaml_file):
+def read_sysfs_strip(path):
+    try:
+        with open(path) as f:
+            return f.read().strip()
+    except OSError:
+        return None
+
+
+def read_pci_config_ids(sysfs_dir):
+    config_path = os.path.join(sysfs_dir, "config")
+    try:
+        with open(config_path, "rb") as f:
+            data = f.read(4)
+        if len(data) < 4:
+            return None, None
+        vendor_id, device_id = struct.unpack("<HH", data)
+        return vendor_id, device_id
+    except OSError:
+        return None, None
+
+
+def read_aer_totals(sysfs_dir):
+    totals = {}
+    for attr in ("aer_dev_correctable", "aer_dev_nonfatal", "aer_dev_fatal"):
+        path = os.path.join(sysfs_dir, attr)
+        if not os.path.exists(path):
+            continue
+        content = read_sysfs_strip(path)
+        if not content:
+            continue
+        for line in content.splitlines():
+            parts = line.split()
+            if len(parts) >= 2 and parts[0].startswith("TOTAL_ERR_"):
+                try:
+                    totals[parts[0]] = int(parts[-1])
+                except ValueError:
+                    pass
+    return totals
+
+
+def stress_pci_device(sysfs_dir, current_node):
+    base_name = current_node["meta"]["pathname"]
+    speed_path = os.path.join(sysfs_dir, "current_link_speed")
+    width_path = os.path.join(sysfs_dir, "current_link_width")
+    reset_path = os.path.join(sysfs_dir, "reset")
+
+    if not (os.path.exists(speed_path) and os.path.exists(width_path)):
+        ksft.test_result_skip(f"{base_name}.pci_link_retention")
+        ksft.test_result_skip(f"{base_name}.pci_reset_recovery")
+        return
+
+    pre_speed = read_sysfs_strip(speed_path)
+    pre_width = read_sysfs_strip(width_path)
+    pre_vid, pre_did = read_pci_config_ids(sysfs_dir)
+    pre_aer = read_aer_totals(sysfs_dir)
+
+    link_ok = bool(
+        pre_speed
+        and pre_width
+        and pre_vid not in (None, 0xFFFF)
+        and pre_did not in (None, 0xFFFF)
+    )
+    ksft.test_result(link_ok, f"{base_name}.pci_link_retention")
+
+    if not os.path.exists(reset_path):
+        ksft.test_result_skip(f"{base_name}.pci_reset_recovery")
+        return
+
+    try:
+        with open(reset_path, "w") as f:
+            f.write("1")
+    except OSError as err:
+        ksft.print_msg(f"{base_name}: reset write failed: {err}")
+        ksft.test_result_fail(f"{base_name}.pci_reset_recovery")
+        return
+
+    time.sleep(0.5)
+
+    post_speed = read_sysfs_strip(speed_path)
+    post_width = read_sysfs_strip(width_path)
+    post_vid, post_did = read_pci_config_ids(sysfs_dir)
+    post_aer = read_aer_totals(sysfs_dir)
+    driver_ok = os.path.isdir(os.path.join(sysfs_dir, "driver"))
+
+    aer_ok = all(
+        post_aer.get(k, 0) <= pre_aer.get(k, 0)
+        for k in set(pre_aer) | set(post_aer)
+    )
+
+    reset_ok = (
+        driver_ok
+        and post_speed == pre_speed
+        and post_width == pre_width
+        and post_vid not in (None, 0xFFFF)
+        and post_did not in (None, 0xFFFF)
+        and aer_ok
+    )
+    ksft.test_result(reset_ok, f"{base_name}.pci_reset_recovery")
+
+
+def run_test(yaml_file, stress_pci=False):
     ksft.print_msg(f"Using board file: {yaml_file}")
 
     with open(yaml_file) as f:
         device_trees = yaml.safe_load(f)
 
-    ksft.set_plan(count_tests(device_trees))
+    ksft.set_plan(count_tests(device_trees, stress_pci=stress_pci))
 
     for device_tree in device_trees:
-        parse_device_tree_node(device_tree)
+        parse_device_tree_node(device_tree, stress_pci=stress_pci)
 
 
 parser = argparse.ArgumentParser()
 parser.add_argument(
     "--boards-dir", default="boards", help="Directory containing the board YAML files"
 )
+parser.add_argument(
+    "--stress-pci",
+    action="store_true",
+    help="Run PCIe link speed/width retention and reset recovery checks",
+)
 args = parser.parse_args()
 
 find_pci_controller_dirs()
@@ -353,6 +464,6 @@ if not board_file:
     ksft.print_msg("No matching board file found")
     ksft.exit_fail()
 
-run_test(board_file)
+run_test(board_file, stress_pci=args.stress_pci)
 
 ksft.finished()
-- 
2.47.3

