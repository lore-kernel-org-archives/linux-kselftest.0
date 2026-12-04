Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342739;
	b=Nka38wEDZaeHYxIcKe2y7gnPN21wMgWXGkm8HJmIWL/1z9w6xDOnAjuiWT4SkZpG2hBt
	 fhxMImwsgXCyoGY33AC0QIxKBUYfye6WZpvRvaL27uYdvpCqfVuxYonb/xGjI2brKZ2z8
	 k4x14mD/pqY/ez5dgCOjBp/TsoLNoLp/9pP3nSzyw54bSmUrc7fX9OnASrpLrnSipFVaz
	 nyoQ1zqnQKbeBPx1/VgeQkSUvzjkMGufbk79FngZ3HCZxPNo8cgRvsXJ45vCVkxUrP5+O
	 J3qa55MRdeiGs5LyzKzp6kGoY2x1t7FSGVlaRAARuFn2diYxr706stCzxLMaEsVXHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NrOCHDMjgbB5KnHiB5/n9+Ppa8bXmsnp6nCqqq7aDXc=;
	b=NXWhjjTqeQ5mCc7+esNRj7/bEw0TTt5130WBYb0R1zXm51dB6/f1sHahm38pnkOao4hN
	 vFeut1zJ8PwFwfnWnPcHmoS8Eo+D0ma6grx0JMsVW/8AQh1q94DJcYLZ9wyyXD10UIdjx
	 pWRcgV12mFK7FjEeVO9GkZNA9lfzToiy0NogeHZjqbrDHi5ptr/i4AmDKuVfDbTBakUUd
	 BsZjgFyWPfpDQIjnBZEwLQL4WQkUdueNkWxcNozCK5EKkOUrUaxgN0CV2SjIb1wm7mQWC
	 FqtGAeDtbE1eCLPlwVK0r9dNw/Eetm1PGWBFoyRdn40iSZaK/3sU3Dd5+GGKkh4QeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xnGr/2VN";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A18606A332
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 00:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A18606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnGr/2VN
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3502345e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 16:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342738; x=1796947538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NrOCHDMjgbB5KnHiB5/n9+Ppa8bXmsnp6nCqqq7aDXc=;
        b=xnGr/2VNuMEFv37oGb54oDozaJp2U4HJe3FuBPcEeqcq75s98J4VHwZHur9kJnQsyN
         0ph/TGQLJHQaW0vnUQfR1w+rqTRsIS6OCtK6lME554jseDDG7SIvElV8DoeTAEz13Su/
         Mju17anfIYYQoVolZUeOHBe8SWQZrNzWrFgyuDybo5sJmCAKmw7RW53Fw8Td1+oq422x
         rJilD6B4LnYSxvJS1ZxjMIGSY+l6D2uRp97Py7kN/h8Na+Tnrm8kgOW4cKilDo5l7ntw
         QKk1PBBddYgYf6aen+eJ2DUc86j/9GMD+9nNpT8HsSEKggA9v6bS6CgvDG6iXEjtrrfH
         nzlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342738; x=1796947538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NrOCHDMjgbB5KnHiB5/n9+Ppa8bXmsnp6nCqqq7aDXc=;
        b=BcIlshZ32xKRVRNZGmutYvD9rNPFWaXTPbC05BMO5+5CeVwHhqqzk1vhL5IYXG2wKa
         15wLLiZgVOzZ8qMCmwSJdUaKBk/xPLBOx7qpf0BnKFyohtWuSZm2Od15KZR8Xoe3Bdfh
         FG2xl5y9+U/8rsWpP2GYs6v7wuGzHKrAkV6N7IrfvXbqDZrtJrIyQX0PfoS8UP0N87m9
         ZcKEedV/UrDJN+H0ZuIofkr8dlds15FdKqdF4AsR5dcL83cJTGRd82KxXMRfNoRncVED
         Fztn9vC9hVofEafu+o1LR0nnHkPbeMPwPGAuxb0GkDhGm812eomCnHzSiDq74XWP3zo6
         X7+g==
X-Forwarded-Encrypted: i=1; AL+hErHwF13Gowa6YAj7GPFhOOH2J6WP0TiUnR+7pTcJAMZkOc1d2qDuZXA42zEbJqfymQjj7lwxjX9UZ+CgktTsVuw=@vger.kernel.org
X-Gm-Message-State: APuU4Z988iiEXJxzj17oY84UbjQoV2jTRZuPPvwnHImj3jXl2XFqFsPw
	OLUb1XfLU5YxJc2hPWJQ6xepN4flh5c0Av2PC1ceU66zN7P1ML1sLT8Z
X-Gm-Gg: AZFdTZewarUE/mGUO6oFaOovMnwtxQZg07mUR89E/w7E2sqLTigTjQoRGLKLje5Ou5r
	Hr4GMhOQe62AMec2klB3dQ5K1+Y57pQILJpcgiQKKTJDc6pIgtn/Y33uQ4mxgyJ0KrjNiYuISga
	frytdD4imppaDxy6RUydIEpTFAB7krYoQoI/iNbcL6Ezezic457leoeOpBCzIOAVdszL4hayJN/
	1C9e6Q3pwK2DhgL1HdRFk1blTRQ5Wwv7JvvJwGMsOz/WonVQ+jr+ZGBO2xXb6snKt2VQTrHhk54
	mELCtImhQWTeq8yv156umi4pNSHLnXCrbNIKUKFEi/6PSITf+wRvVlDe8sK2TQYPXaso4Nbtk8u
	N5x9OPhyrNCHe289Vel4ZPiVqqScAMJf3gN+BG8pIJgQkfeR1+iaVKErEZ67idkDJ6sH1CMdINL
	tuxzvjt6J6Ryumd9fyCei6eGmJR2tSSi2nNvIfZiRFxRSEBN19aNUq5i/G9EJzLu3VfV/xsDSuJ
	ka+IIrL8nx1jW/0j+B1EqZl8/YWkM7lwb7kcWT/kUgOJxIzW80sOCD3LZzUbkBACd8Ou6mlf9Fs
	0GUiuC7PYw2UE2JrgQX59CVB/Pg=
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr6310155e9.2.1796342738101;
        Thu, 03 Dec 2026 16:05:38 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:4f::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm1872814f8f.48.2026.12.03.16.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:36 -0800 (PST)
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
Subject: [PATCH net-next 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Thu,  3 Dec 2026 16:05:15 -0800
Message-ID: <20261204000521.3396802-6-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores
the mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone.

The test skips if LOCAL_PREFIX_V6 is longer than /120 or the device
rejects the rule.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index b42ed22419ad..cdff5cb6b6a3 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -298,6 +298,38 @@ def police_isolation(cfg):
     _check_unpoliced(got, RATE_MBIT, "other address")
 
 
+def police_dst_prefix(cfg):
+    """
+    Check that a destination prefix rule polices traffic to an address in
+    the prefix and leaves traffic to an address outside it alone.
+    """
+    _setup_clsact(cfg)
+    if _local_prefix(cfg).prefixlen > 120:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 longer than /120")
+    dst = _add_secondary_addr(cfg,
+                              lambda a: int(ipaddress.IPv6Address(a)) & 0x80)
+    rule = f"protocol ipv6 flower dst_ip {dst}/120"
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _check_in_hw(cfg, 10)
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "matching flow")
+    got = _iperf3(cfg, cfg.addr_v["6"], OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "address outside the prefix")
+    if _local_prefix(cfg).prefixlen < 120:
+        # Just outside the /120, for a device that uses a shorter mask
+        near = ipaddress.IPv6Address(int(ipaddress.IPv6Address(dst)) ^ 0x100)
+        if str(near) not in _dev_addrs(cfg):
+            ip(f"-6 addr add {near}/128 dev {cfg.ifname} nodad")
+            defer(ip, f"-6 addr del {near}/128 dev {cfg.ifname}")
+        got = _iperf3(cfg, near, OFFERED_MBIT)
+        _check_unpoliced(got, RATE_MBIT, "address next to the prefix")
+    else:
+        ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -306,7 +338,8 @@ def main() -> None:
                   police_no_leak,
                   link_baseline,
                   police_rate,
-                  police_isolation],
+                  police_isolation,
+                  police_dst_prefix],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

