Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075528;
	b=bVY4i9j63KOmaVL182FaSwlE2Cepqdj+3re4PiSui4Mk00J36cbLxjeJtI1fwcoTR+KK
	 bOdD1bPbZVMBjkE9vu5BFsbvYeHpZ4RkLO7i5weAD8snUqRy9iqTe79aGRdQlC9vWjJVa
	 i+0SGBH/d8uT8lq3yJUEGdbiU5m1LzmPA+uWkJt1umGuSWjhavUOo+wXaMw3DdVZYz603
	 HxvmR66gaacq72RE3HP2PxZkW3dKG1Zh8XaOnIURJlhaYw9gFQGnFykoXmrhc8hCgQzx0
	 vpbPJGESB6DPi0WwrNqB4QnfDfw7KV2TboOm//LqcAgzASRJVORJ3TKW5dROf/JvxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vQNHv6JRYGDJ/4HJbrsni3ZDeVp8DY9FsaDpFRga8zg=;
	b=ThENHJCKlSQx1kPLvL0ZwfLynh7gUb9c2iZZupdtw6PCzMmKtXZEuD13G/NnonUsAZ1R
	 bFchRMTIu0IYUslv+RC1+LLwRefeBKigD2Bca9KlWeyrXh9zPsnWgXp/kO2JsohraPRTS
	 yLoA4UbPSBMwnpZut+odAMr/Qz7EFvNu3PzatOqcCZXqnnI1f200UOAEE66kCy1fvdJF8
	 7AnzB9JRlvkwp3iugQDNAGGBCmIApr/7OFFy9az5BAJcqz50btQ6VpwlmyxDIj7exXmxs
	 sYASIz9Vo8sxI58kfKg96UpN8M8HZ/uJBnQJC6Wat7nyE2BBnnV2MwgkgO4qp7hTNdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo5ggshH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9936B606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 21:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9936B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo5ggshH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38644aedba1so18585811eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 13:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075527; x=1796680327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vQNHv6JRYGDJ/4HJbrsni3ZDeVp8DY9FsaDpFRga8zg=;
        b=qo5ggshHnWFVrMeLEGGhAR3ypn53iGtOWDzsHbhgCDmZMNP/wUxbwMC1iuE+00Y4K6
         tRtFsVGbism50JPmVmvkOljsliS3Y6XKrAcMI6yyQz4lb5p5owM3eDxPVckWnCp0MI99
         qI7ttsPvKyMYLtd1FlZYWojtg+sEH6sJa1qYFoHvm3JQuJJuq7iinP9Xv1PipZdjcPng
         Y+cI3j4129mLPym0NVOhFcG8PuLiowZylOTFKtBN/DurzN7BN/zV4u/wV7zEObgr8wlv
         TOjhEP3XSLuy/vT7qvDYYcFDlk+Y1zdEaHHxMy26mNXs1E2S/X6LCxNvoXfuYn5LOw5g
         UEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075527; x=1796680327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vQNHv6JRYGDJ/4HJbrsni3ZDeVp8DY9FsaDpFRga8zg=;
        b=TvgqlMxOQfg092wuaXGRYVz6ZosciDqi53JCIiHkFdx9mCyswj/iY7V/BK0hMiVeIX
         domtdEcoE+KH0PdU9ngq7kPwPs1uoAxa1tW/flDXM8OkKny87u3bGWb30eCnc4gJI2+7
         FxOKDqBWkFdqe/LJnrSilryeFyybECgOfeEh5xzXGeXhkgc3ucJhGXrnQMbGiHnt6Ngl
         8RUZIDOBtx3UyQCc8HRaHwbCJbXDfYMJbyqzK5yaBFnuizvKyfF5z95CdfnT2tuQr4n+
         dFPIrIg7J+wih1BxaICEKxm02ejWuJWugjhoe5zB5qmeXapBpWTJBqxjl9VhuQnmalvO
         ux3w==
X-Gm-Message-State: APuU4Z8BUTlhYIH7il2YGf3xvyvJE634QOJnXSYSvJnd8b92h1M0ovT4
	SwxBnvP//9Nf67uguwiAItI0bVb3h2jC3DZXnz46IS5THyc2RR9IifdI46lCI0AB
X-Gm-Gg: AZFdTZcq2gmK1Lf/lEWdB+uCwXYwBQSml34fkSxfHeoXfZ2/JyKGJpKgcf/TUHH6gkV
	rdt7NZE43eUca54cIw8pFZ5hm/wZnFxrKjrgqLm36xVlcGuPE7Ksqdl78wFOhO2x2ygID2SKcND
	Ya5JYOGv4gX+dmnvupMcN0s1TAmdJvzb+UT/dQZ71XOPwbTxiKtDZj4sPw7lTyjEfhH3yrV3IGj
	Re2oclU+G/LtusV0nw2rUy8alTbcSGmmENaHu9/tuvV/iWaT7IN0hvB1Nu1fr0B9EikyswvrjFU
	EyPtml/pd5PhhgzOT61b7Hv5RcazezgxBu442GS8uQVRQovu/Ws+WUlcAkCPAV4B3VMMDjFBBbb
	ge/VawKvQnQl6OX9hoxDEQJ6S99On4nZ0l7UHLLsimS/Mp9MUYm7Umy9jwsc/kXylVrswwSWnFJ
	6bk2dBfoKw7DvdMqJs92N+l8ZC0HjKCIBtrz2JKf/6of0GhkCmxYvclomgwSvjGWSQW9s3cPZWd
	+vyWZTmxjaJVWRMCIhNDbaejPYmP43NLkSWXFZknm/griixCplQtb6p1KKh80XC8XtuybO1kHmh
	131fzR7WJZJghrss/lAlPs6KxgUwtO8o5Z3ZibNBbpBmRpvbX1x+mMKUNq7oVDCSsjVjhAnJ
X-Received: by 2002:a05:693c:414d:20b0:386:9f89:aa80 with SMTP id 5a478bee46e88-3869f89aee3mr29595858eec.0.1796075525531;
        Mon, 30 Nov 2026 13:52:05 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:ab9b:35a5:3f81:ab09:ef59:5e01])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm91024808eec.8.2026.11.30.13.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:52:05 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: shuah@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH] kselftest/devices/probe: Stop sysfs traversal at root
Date: Tue,  1 Dec 2026 03:21:53 +0530
Message-ID: <20261130215153.35072-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Terminate sysfs traversal when the root directory is reached
without finding the required Open Firmware metadata.

Handle unmatched regex results without dereferencing them.
Skip controllers lacking the metadata required for matching,
allowing discovery to continue with subsequent controllers.

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
 .../probe/test_discoverable_devices.py        | 37 +++++++++++++------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/devices/probe/test_discoverable_devices.py b/tools/testing/selftests/devices/probe/test_discoverable_devices.py
index d7a2bb91c807..d794f942fa23 100755
--- a/tools/testing/selftests/devices/probe/test_discoverable_devices.py
+++ b/tools/testing/selftests/devices/probe/test_discoverable_devices.py
@@ -55,33 +55,41 @@ def find_usb_controller_dirs():
 
 def get_dt_mmio(sysfs_dev_dir):
     re_dt_mmio = re.compile("OF_FULLNAME=.*@([0-9a-f]+)")
-    dt_mmio = None
 
     # PCI controllers' sysfs don't have an of_node, so have to read it from the
     # parent
-    while not dt_mmio:
+    while True:
         try:
             with open(os.path.join(sysfs_dev_dir, "uevent")) as f:
-                dt_mmio = re_dt_mmio.search(f.read()).group(1)
-                return dt_mmio
-        except:
+                match = re_dt_mmio.search(f.read())
+                if match:
+                    return match.group(1)
+        except OSError:
             pass
+
+        if sysfs_dev_dir == os.path.dirname(sysfs_dev_dir):
+            return None
+
         sysfs_dev_dir = os.path.dirname(sysfs_dev_dir)
 
 
 def get_of_fullname(sysfs_dev_dir):
     re_of_fullname = re.compile("OF_FULLNAME=(.*)")
-    of_full_name = None
 
     # PCI controllers' sysfs don't have an of_node, so have to read it from the
     # parent
-    while not of_full_name:
+    while True:
         try:
             with open(os.path.join(sysfs_dev_dir, "uevent")) as f:
-                of_fullname = re_of_fullname.search(f.read()).group(1)
-                return of_fullname
-        except:
+                match = re_of_fullname.search(f.read())
+                if match:
+                    return match.group(1)
+        except OSError:
             pass
+
+        if sysfs_dev_dir == os.path.dirname(sysfs_dev_dir):
+            return None
+
         sysfs_dev_dir = os.path.dirname(sysfs_dev_dir)
 
 
@@ -115,12 +123,17 @@ def find_controller_in_sysfs(controller, parent_sysfs=None):
             continue
 
         if controller.get("dt-mmio"):
-            if str(controller["dt-mmio"]) != get_dt_mmio(c):
+            dt_mmio = get_dt_mmio(c)
+            if dt_mmio is None or str(controller["dt-mmio"]) != dt_mmio:
                 continue
 
         if controller.get("of-fullname-regex"):
+            of_fullname = get_of_fullname(c)
+            if of_fullname is None:
+                continue
+
             re_of_fullname = re.compile(str(controller["of-fullname-regex"]))
-            if not re_of_fullname.match(get_of_fullname(c)):
+            if not re_of_fullname.match(of_fullname):
                 continue
 
         if controller.get("usb-version"):
-- 
2.53.0

