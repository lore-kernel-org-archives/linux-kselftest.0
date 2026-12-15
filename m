Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378112;
	b=uw05/PUGPwBaplJ7einlT4hiK4cTVtJBVHjrAFZVxZQQUXkBdMfsbGbS/ufosXpI0pmd
	 FAWLlOrUltQEWbcYF8vbLRc+Jhi3KhMpyPYc4SK3QSqTSmahxBjFu69jl8sKQLS25aJnP
	 H5jsZPzKH9JP/DQAA9D9O0Xd5TVa3H1fiZX6LyaBsG0SqsQsxKmMyTSPvrBUB/ffic+aD
	 1uGRQY7UyNU6Mc6Y8zqiXQ8LkfQZx2Bi0HNBK6VXF1F0Ab+rWNCDvaCLamSJ9VdwRu1u+
	 uKie87KCKMBRkdXbJir4eew1Kks45C25kwqsYT0crIUBZUpHtB/SAEvTlgqlELAovxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekpkxK5hpWCkhvyHieh69s0sR1a8/E8E+D7VHbeplZ0=;
	b=hMc6OwP2TenI77zLSXLT/2Q8g817C7meP3H15YeMcmHRTk76Iy6xrNsIKdgmtYSWM/Ak
	 uo9/HI5lgX3RSlBFUmEGPbo+QV1vQD8kgXl6RFLWrq/HpOSB2EsieZu7UoDf5ktYmYLtp
	 phNqXJVbDarvD2PwOUtQnfv8bwqTCGYcttnn0N9CHtO5Zx6naSUXTSrtg+ma95uT49Ppo
	 U7QsS1UA3OgPcp7z1dJXgY4PW6aZpJgF0+nBluQpAqb1obud1v6BEiu8fdIVF1HeMCHG1
	 uAu+44JCfoMhmCq8/7rua7C4JDoX4350LVRyUA4Ym3QRcsRyUWbeZuorJaLIfpgDShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjqdtbKB;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D7A606A68C
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D7A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjqdtbKB
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921e7e4b493so14313186d6.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378110; x=1797982910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekpkxK5hpWCkhvyHieh69s0sR1a8/E8E+D7VHbeplZ0=;
        b=JjqdtbKBoFzWqB4IWX9jqYvtpJrB74x78MFpKlnLjpSw0sSW5ptOIhKvUnb94Nc5CZ
         7Dl9NUDaKUXdqfRX98bijNK/zKxODOVFEzNm6fVjYX44k46317WJ1fGE4vDmr/4tPQZt
         XE3efZrUfJCUPWBxAmXjIsm1hGv69CX+t9Za6XkYG7d6NgxitIFlppGQhu+pLGwQYLsb
         I64zGa/XGvJzuavLmy4iX7dn/bqrAOUj8hf3WE9GrN8KDvBdOkOxCYdW3HVTM/X/Ghnm
         JW9Eg/r14U1jWQXyIMQr8kwZUN1sovlzQgvLLfDj7bJNN9Fq2+s/Z4aT0d35zGFPEw7n
         DbUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378110; x=1797982910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekpkxK5hpWCkhvyHieh69s0sR1a8/E8E+D7VHbeplZ0=;
        b=wRQyArUD5CSe+vli8LqhldKbzkMDIZPwOJjYdLg0okK7iYLnbwMzJsVp2Zrib+AFO2
         C9t7JePQ3DtsDc7xdoQkKSYbOnap0zJZVGjx5TD5eXttGwN8a2EbbWWpI6ndG4rbF3xR
         5Jw5I7MHw6Bc52JgfsUQ0pg8QFy9lXaq3tmFtPVgDcowssJ0aJpdzDzJtqly/YJ+eoy+
         rgf4Kt9fY6wDESvEi4p2R2tRRluvcCKxnc+XZLli1Ir9MvODfA9ut41VVZ+4U4eRveEn
         WrzZ6YJ2kJF7uiw8mxHiH+tjvpsSm8coKPxyXFIWSirctL9ziW/ldGkhDM9ITHqu3L7m
         yO0w==
X-Forwarded-Encrypted: i=1; AL+hErHp/8GSYYKKwr52obnyZYyUwYecCVkjokbVrJi7K5VngsP4h/TjKDuR8XWmyMrgl6t2eqg3wZdnbMyfG9RlY20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKxXekByA47i0ZGihLH9kBDLqCK5tVY7zHey7ZP7elmWnLS7p3
	aBjFaNYx9YyN+K/ExyGyAEl9jWXbEUOggQVFuaLlLXbMUfSZdbnZUEYr
X-Gm-Gg: AZFdTZfMEzK3y55DRLGQCdO8N4jeRdZK1fm8a43g1x7MGhNUM/AEx43mplxUFvBi1kQ
	ASW97VESxOpIoUk23rLX300q6KfkMaOykf6oh9JpFf8KPpHU/FzWWkTjiGdkXDX6EhKz+5z8Dlm
	2f8qr84KUmAsNn7mAA3Ne8xqj4hytbEXpWDrq8qtS954mXQCClWAQYHckIdxbDJuks3w618Q3eK
	l/ausHGcmqa4fjvdJOl/DscYiNN6ziRHRjik3lTsCJrt5+k81e6vVDaeWjbiidpJlgB0haIZxZO
	TLd7q6m9CPqqEDSsqfZUoYiX1IjyEu4CF0TjnaPtygwsFf4+MefjIqONia8z2WeoBq6nlD9eXjO
	0f2pbfJ05P6P9on+kJRG5X5a7zL3kS7DXy0kJt7yreh/ami/oGPSaHZPyEnhWx6JC3ePsmtUdHb
	vJcYkC8Kfm7STyWSlWmnP3nXpLPR1yQGyHkY1+vpGA9WdRFAhhXGwIXZfEs6ZMIzgG93YajG7a9
	dezw44xo0Q8STrMju4LwXU9yPFtZ/qy5OdFCWp/jKlIBJ3LOfR1YFO7WVebKdKbTtgCfs8bp3ao
	VmXfP6h2kiXE7EX92zPOtZ2b3TY=
X-Received: by 2002:a05:6214:4981:b0:922:4632:114f with SMTP id 6a1803df08f44-9243689fef1mr11727976d6.47.1797378110367;
        Tue, 15 Dec 2026 15:41:50 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:23::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9fcsm5861856d6.19.2026.12.15.15.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:50 -0800 (PST)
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
Subject: [PATCH net-next v3 06/11] selftests: drv-net: tc_flower_police: Test police parameters
Date: Tue, 15 Dec 2026 15:41:31 -0800
Message-ID: <20261215234136.574254-7-mohsin.bashr@gmail.com>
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

act_police supports more than a rate and a burst, and drivers usually
offload only a subset of it. Add police_params to cover the pipe exceed
action, peak rate, overhead and packet rate, and verify that traffic shows
the effect of each option the device accepts. If the device rejects an
option, the test checks that tc did not keep the rule and reports an
expected failure. The test skips if tc cannot add the action in software,
for example with an older iproute2.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 55 ++++++++++++++++++-
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 00175747c466..95f99bf0e199 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -9,6 +9,7 @@ import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
+from lib.py import ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
@@ -67,9 +68,9 @@ def _add_secondary_addr(cfg, want=None):
     return addr
 
 
-def _police(rate_mbit):
+def _police(rate_mbit, extra="", exceed="drop"):
     return (f"action police rate {rate_mbit}mbit burst 1m "
-            "conform-exceed drop/ok")
+            f"conform-exceed {exceed}/ok {extra}")
 
 
 def _try_filter(cfg, rule, action, pref):
@@ -333,6 +334,53 @@ def police_dst_prefix(cfg):
         ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
 
 
+def _xfail_rejected(cfg, err, pref, what):
+    reason = err.partition("\n")[0]
+    if _filter_info(cfg, pref) is not None:
+        raise KsftFailEx(f"Rejected {what} left behind: {reason}")
+    raise KsftXfailEx(f"{what} not offloaded: {reason}")
+
+
+@ksft_variants([
+    KsftNamedVariant("exceed_pipe",
+                     f"{_police(RATE_MBIT, exceed='pipe')} "
+                     f"{_police(RATE_MBIT // 2)}",
+                     RATE_MBIT + RATE_MBIT // 2),
+    KsftNamedVariant("peakrate",
+                     _police(OFFERED_MBIT * 2,
+                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
+                     RATE_MBIT),
+    KsftNamedVariant("overhead",
+                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
+                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
+    KsftNamedVariant("pkts_rate",
+                     "action police pkts_rate 1000 pkts_burst 100 "
+                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
+])
+def police_params(cfg, action, expect):
+    """
+    Check police parameters beyond the rate and burst. A device that
+    offloads the rule must limit the traffic as configured. A device may
+    reject it, which is an expected failure. The test skips if tc
+    cannot add the action in software.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref 9 {rule} skip_hw "
+              f"{action}", fail=False)
+    if res.ret:
+        raise KsftSkipEx(f"tc cannot add the action: {res.stderr.strip()}")
+    tc(f"filter del dev {cfg.ifname} ingress pref 9")
+
+    added, err = _try_filter(cfg, rule, action, pref=10)
+    if not added:
+        _xfail_rejected(cfg, err, 10, "Police parameter")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, expect, "policed flow")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -342,7 +390,8 @@ def main() -> None:
                   link_baseline,
                   police_rate,
                   police_isolation,
-                  police_dst_prefix],
+                  police_dst_prefix,
+                  police_params],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

