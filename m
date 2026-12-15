Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378116;
	b=tKws0TH+CmOn01yxQk863TZBAYZ2cLNG7ZQwZy4FX8MScCPm9zFw9ctOuMWWmS1EJNpI
	 NagQSD1kf5SuyZ6uVToEY3R0qrXnidbLZABfidTL5BkLaOzT4Gh6Gfpk9i1KcY4Mi+tye
	 h0p2QMXn1LalHG9gHCyXPwYTqZk+tvysEbB06vriFn0Vx0ye9s95z7pKd/DPU0m5VyLOT
	 kqgzcv7ufwKy/nj5hfOYZcjf8a+C3leHq9Kcv1bo3cuCVLgy6wROK0OoUgxQiyp6gKdjy
	 kwdlsAZ67A+eqqYLE7rWj+sORGcPxe6PDpmzTfEPf/Bzd6NOvDp5hZk8DdlTh+XKVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
	b=u/+b2SQbPd+j0tZPRxFQNUULRlAcSbEJWBD+SVUbGcC3PU6T7aeOx9BkBU/atUxyqxvK
	 t05QDGv0ssr4f/YbtRnt2pgb2EKf3PFOqvKLG3AsxkDsRP2YWzbWS94nRFQkdpt2Xb+Iq
	 uVqbSQCzWazdP8QQZlh8uqgvhPB4pJ9KadFHjq0J6ioV35LlQ3gt4tmEUFZeBH/Vasx6c
	 gHLBpIDPmIntYnIbpTi3WGFwA2H20DZG5gd1EuwJcKKh2O8OGb83ZnaDrYWnaO7rrxJEp
	 gwZIqdinIQ+Dz6q6mFjBXX1QwEbBfgKyHhAYt2xKytoZdEhcpPcM+RK5uK/AEWsBCCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4afqZ5g;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAC0606A337
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAC0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4afqZ5g
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5430f70c827so11919621cf.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378115; x=1797982915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
        b=D4afqZ5gOgA9jgbhGkahyES9vB9+qWsgOA2Uyks7CQefzejWNSno/SVKvRUeP3BJ2A
         UESMv7GI3RTFq60CoeJu6Ra5E4iK3KFrQ+6IE1QSaV5ugHvDSPW4tf1X8Ao9XRqnDGb7
         48KzON8X35aU8062XaFH3WJsVhnpWCrryUQQ0KlXyaahv4BNARy/p07azOfkLOAYxQ15
         imnE7pBp0Bzu6JtanIDuiCKpjmp+PemeWUgI7ReiPCGgpwQUbsnECqOtORc4WpDZ44GT
         ZM/hbxQSKl7tF4ZwnBW0ZqLybC491h0TW8Hl9iULjGIADID/rw9GUuYhpkxTIsf1zN3C
         sx1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378115; x=1797982915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
        b=NYi/Aqu429hIr/iJd9GrNz/fmPpxiaPEENP+IoUjSK1LpYnPt2FgGuMuaKE9MML40L
         Ofbm8ffj38cORQeJ/CasFN4oMH6wwlSmiH3rrynND+EsSq42+KlTVjaCtWW5AueNvDV0
         kzhy59xF0KyktiAJ+/tUIEzUpYdy0IEkriAfpIfN7BE80XDpKz2lFsJrrUWLffJ/nU3b
         ypVJ8mBSbatXwFDCnsGEIcrILMOTdliad72fZq7CnK/EyYdawvM3MqLjj8VdZ3qrc9VF
         Ih124Cj4qvWuvoK7d/7RjXDGMBCPtstQreT0ByAxjb/XS6e5bjqHvg9/WsQAJU6Xh8pY
         HrSQ==
X-Forwarded-Encrypted: i=1; AL+hErGMyhoSaLHZSi6xLWKkKsm3Re6A9Usip194R0ivwNPBnmZiDOB2hkUu8Ng9GV0MzmP8vYgJFZ3juUI2dDMg920=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT4VX8vjL9fviQQCnvzmJNV5blCY2d+Sr1SJyeTmmB5IhrRFyj
	EUXHpOUrDzjuZzOBj8VPjC+KYc/2G+GThTKwGwnSCaYaP0PtVpyFGVag
X-Gm-Gg: AZFdTZcDOlA83CHWv4oFPJ/NhjNJZcUixpoogecFfuJPq/cjUs0JEejbpDaQqgTkzYl
	chHG5FOSFoUDLrt0Sbp0CZXYXG9ScD1iRuOsiTbKnLmBAE7lzo6b7BiLgZBOy4pY5HD84m3q2CN
	SdQ7lHZhUtV54oVrB7vxta/liYcrUQGKOrho8EhQ5RW+AFkKgYWdCt+XfBF1XYvOSx5xHUMyPpD
	9mEqDCkQAWIqmWBMMqWh2f39ZydVGdawvAd233PvoeuKaYEuA9vOR+5uty/5dSseWE38j9vxgXa
	Uc0r9kIucsbMMqk92EfZ3qpQBs1FDdIR/Pvcp6f+R7NagMds/jlhustZvEuDYGQLEMwkqHOhJ6r
	iTGf6qgNJVxl49B/7W37nMl+wPND20dgeQtZKn5yCMUXnKOCjo0yAqAkdagz+cLaIjIanc5pGgo
	Gf0RC7suhVKstEZvKzRw+5fd9l1XX3f1rBp5b/ZpM275Wl1HaELbbEn+/D/3Elqy9wT3slLi8bL
	M9UwSx/7dBApxc0rg3qkXvxzbXf2iL9P7OyfgzvUQ713c85Hg6r7ALQfE4ygAqyLjcLctkyDbSi
	npvOOpWFAZmJBrPKT5E7qm8aHw==
X-Received: by 2002:ac8:5d48:0:b0:533:31b5:bec5 with SMTP id d75a77b69052e-5603fe3a196mr4509451cf.17.1797378115106;
        Tue, 15 Dec 2026 15:41:55 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0647sm6032721cf.25.2026.12.15.15.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:54 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Tue, 15 Dec 2026 15:41:33 -0800
Message-ID: <20261215234136.574254-9-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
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

From: Mohsin Bashir <hmohsin@meta.com>

Removing a policing rule must also remove the rate limit in hardware. Add
police_delete to verify that a flow is no longer limited once its rule is
deleted. _add_filter() takes an optional destination, and then also checks
that the new rule holds traffic to it at the police rate.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 0940a25c29f3..2dbe10eb9535 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -83,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
     return res.ret == 0, res.stderr.strip()
 
 
-def _add_filter(cfg, rule, action, pref):
+def _add_filter(cfg, rule, action, pref, dst=None):
     added, err = _try_filter(cfg, rule, action, pref)
     if not added:
         raise KsftXfailEx(f"Rule not offloaded: {err}")
+    if dst is None:
+        return
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    if not _check_rate(got, RATE_MBIT, f"rule at pref {pref}"):
+        raise KsftFailEx(f"Police rule at pref {pref} not at the "
+                         "expected rate")
 
 
 def _filter_info(cfg, pref):
@@ -475,6 +481,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
     _check_rate(got, expect, "rule with the lower pref")
 
 
+def police_delete(cfg):
+    """
+    Check that deleting a rule removes the limit in hardware.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "after delete")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -488,7 +509,8 @@ def main() -> None:
                   police_params,
                   police_independent,
                   police_shared_action,
-                  police_priority],
+                  police_priority,
+                  police_delete],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

