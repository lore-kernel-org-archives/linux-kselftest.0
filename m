Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621599;
	b=Sgka1vp0ye/nNsRSH1EJCrVvxkx3TMdNGNVJ6zctO1kyQDGauMVhZW4SrKyLD+PM/NNb
	 aYknEV8sJa4PTe9ry+HJCAdevEjbjiZFnbmoviZ+AiCNA7yKW6sA01AKWbPUFu16QFRum
	 qZQ9g7uajwNsRe9s8h76w35Yd1OnaliTGenxEIFM/Cw4i0zWHqYeL2IrnXvYL7MYN74sc
	 u+CLjdg/b1apNwwwPiVjPhU74PUsoMZjcjcaz+72QuUHujZrrB0yYhTyFYptzyeHqDEFl
	 37bH23uKh14waF1jsBSOtZw2a6MpbjxZwCpXUA9pUnxLo9BcJVOkOqM/kgdgGST0HiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
	b=NmsjPnWvhnH+8uClM+trZ9Z7ZDvG/byXjI9wIQjlnpDZw6TefCTwV9+4hlF28oDHa3Qu
	 YyZ+GVCr9lXlgn+PjqQ0YTepPUYG0NuD3d2Yv8mGMh9mmszJMYBCfQfAMGcp+VBviOkxa
	 kHoRL3xk3oXGUZMeYRZQSfnzGswiQ4h2VJbDURzx+mt/PS+bTRFVUt+KmghOHq3R2wR64
	 jF9vGYR0aDeiGrmyBb6X8X+Syb6yR4q9y/EhB5pRfa7kGvRr2Qsd77TJAHiC639Y9zh7r
	 i5Pn/4GhVXGa3joQA2o3RiGhk4wvu5MvmrY9tt3pd7tYATTEw112rLVIJ1ZFD548rPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zg4k1G;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB08606A685
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB08606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zg4k1G
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so30526275e9.3
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621597; x=1797226397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
        b=Y6zg4k1GZtrjCMhefS3gmHKx26OYp09yuzT7yBZYC3oBqliv+wSHlcjMWZAZgPp0c9
         UcqEGuGHtKjsk/0lMwZKMwrmyYOuJNoMJARK4n9yvEBrvNW2iiUJL68BPVZuPMRoHJ7s
         zv6Ah3M8QuGlt7xOFlYvd7drttDDtT82bEFpEPBoTfJDQcnAImE6KMEM1IBW0MNaY2Qc
         hF38EVOm6jrlZCi5AMQ8ql+Cya/W04hQ1g+aixgWx+WitnJx5kjqybrJLTHZYdo6cDx3
         SbqP8O9LOgyfsolk0qrDrYmW4QI8+I3hQK8kM0chnOlvFn3xjn+NzSXP7eWKW8dXRaCe
         2IZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621597; x=1797226397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
        b=L3cS8ICypEAXgyfe+Uf7lVw3OevyRHSdkJKRkbAa6uwtb4kMPRuPNMHATrrpyZAalN
         Rx/6uIg8DO+Dn41PZ8HX7a1Van8BlWMn74UJx5PX+IXTAR7lvSA7n1TVj+wLfQ4kDo6+
         dyVTUshiHwZEAx+OZV4E89B4Leppq4nR1WrJDLWnPVimIo4F2tfQbx2gxbQY9T/zI0GO
         GiWG/f6zwx8Z8mPmBgxRtV4VSG0BlaTLAtHa6vhsDcl3WsthLW0nm5vnuU5hsb7nk7b3
         oSHq3fFfKgfeUGiXQlE9/Lk8s9kDwPqMntEIYW59Q9r0s+1lS6G5Gv+ciNoeCyqv9QaT
         n1dQ==
X-Forwarded-Encrypted: i=1; AL+hErHVJyWo9oSCDmPHqvrcYBrXrhtvEXMyL426uOsgdVbjowy7WFkLN+EXy7I1S/Lu4WlcP2pp+tAxgplI9RX8RRk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ul0RyVUFyQvsRVa4wy3BZ41yRwBtZKE8SVo4f35zypEmKyAqS
	1A7EgqCY+pyVO9KOzkI+O6R3zHH5w2Oq4V8NEep0vnTv46oeG/RsGvzF
X-Gm-Gg: AZFdTZdJRLsMq5oLqEZqGGxf/2ZmvFUoxC2CfcKHCHioGWwVAdISRCgVJ1JplOCZKxq
	CGpzGlYq0glPaC+BICD3LLzLCenLhKN0JmqOR0vuCrDu+XwS12nEc9Om/MALtnRCbsCudGz9Qps
	/YHQxU6nTy1fV9gmiNCxqLXRbUpE63h5WJMrctVBijG6kIYKaygPq6IFEUk5tU7+C+06piC/n0z
	g/2/urw4LtbW4MpIGitJSoamMgL4SugjBTtAb1kHLcc5AaWBkFeD68770FcbhRU3BxrIPV8bU8e
	cI75d4Ckam4S+wNci33+2QNLKN7/s7RFNqHLdq6cGRQ+XunO3/hLazi/IJsq8T45bBWwxmdxk7X
	+dNYtbVWpwYKv3VcZ6hZznRXo5JK4iF5zprhF/TAOc/pLMIjcT75/+Iil+vl2XVPn/MMeT7zBZS
	0inpw+rVlZ6zcRNLnEmLRYTdjzJlT0wh0ChFMXlGksyG51vDG9y85mbKfPQUV/bZp/fOksc63Nw
	eoKWVcVm0NWKifMc5DMGDhuf8PXmuH2O34nTTjkaak+4edagq5sHTWSLffLJSLTlh4Dj+v3EiRp
	MjG9fpYzGSDQOHokQw1dyQF0jR8=
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr120380425e9.29.1796621597246;
        Sun, 06 Dec 2026 21:33:17 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:13::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm356925075e9.10.2026.12.06.21.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:16 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Sun,  6 Dec 2026 21:33:02 -0800
Message-ID: <20261207053305.1619757-9-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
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
deleted.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index c48cb2b69574..ee58885579f6 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -83,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
     return res.ret == 0, res.stderr.strip()
 
 
-def _add_filter(cfg, rule, action, pref):
+def _add_filter(cfg, rule, action, pref, dst=None):
     added, err = _try_filter(cfg, rule, action, pref)
     if not added:
         raise KsftSkipEx(f"Rule not offloaded: {err}")
+    if dst is None:
+        return
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    if not _check_rate(got, RATE_MBIT, f"rule at pref {pref}"):
+        raise KsftFailEx(f"Police rule at pref {pref} not at the "
+                         "expected rate")
 
 
 def _filter_info(cfg, pref):
@@ -469,6 +475,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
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
@@ -482,7 +503,8 @@ def main() -> None:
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

