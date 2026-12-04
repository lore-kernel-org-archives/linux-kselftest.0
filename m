Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342745;
	b=RMxOiWIW1qpmZg3LyeI0btUbj4BFAGOstF5MfT7mbVG2VTGFmtSUDLVdSUbhL9mMHWhc
	 bWB30fj3W3JdFhM/9ZmzdYUGHtYCYzLgIvA8EXH8rPevz86ywpVdNnwaouJPlxH2ewQBL
	 xS4+GN1uImg024mjzEOe/Q6n+srqGlkLNlr1j9fXSLKAcsv7bLH2QBSMYJ0aEh7XdxkbW
	 +i/Dgq66d1uQv6L7+2TqCoR3qfTla+nJ1pPsuNZ3y9kF8gsFaFOtYo05IETX7hTKy4ZSK
	 bM8kfb8rgcBGFbrPQuj6wQlmpxzYK4FypulHEHcNsF7lKb8mDZ18cDKZUpsy9dTjw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
	b=FXgKBK22tQpcwIwfs0J1v+5rN9cLamA5xAUmPXqAOLYUjwsZ+7VKuQR4PuKMXyfxntng
	 oYoK/8PxJZXb6KL5/3XXJPl6LhipcY2Rji5EJuNuvCCeA6aj0enJGm0kux9E2WcU3X8yY
	 LUoOZ5rkMimHykdniDWijZk/8B6ox/yGr/xuxvc3J6AlU4zSKMpID16nCWAK6HM0N3X6w
	 O3feMvafGgjWRSwFEBoChq8UeJWCxIinps/I7i0U+qiJ09n2Oye3X0ssK86wLVuCEeL/U
	 FwBJFaHD2+VNY+oo9/I+Cr1nzIZBBwr7uYD8LmsIq2giIv8hCh03a1IB5iqXZfV9k9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo2XdQUZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B7A606A33B
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 00:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B7A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo2XdQUZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso2086615e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 16:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342744; x=1796947544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
        b=qo2XdQUZwUc9+MqFKLHHA6eTnMTmvezOXW3KYPLupMuLTzdUVPW0vvw4HSUpyIsRGP
         A51y45Kc923dhd7a7b3/CSWDml5a1ZQy68RlaKpPUGPbbRIPJycCxsTauIRCPrFCn56Z
         AHO90W0/lRGifNDhG3jkAu0NK1IBQqGc8jxTcZQzD85UswxBTsrLzkuX3GHQRGXzzmvo
         DjnfM6cSUnsI7N9Uaer7O0KIPc72wG0vaYDV/zIPg4dCl6XOL/BC0VRtsq6LRzE8iGDZ
         XSadWwF18KwgQmEZFxCPVNbuKOjBeSPQlVto3EjfScbp5uqWo5R+91+i0RIwyZT9vP6x
         lzRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342744; x=1796947544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
        b=jCCyklUIs5R/vlvCB+1NbBWv4eJK4mLVxKc1UATZSDhyQuuYyYGNHO4VMcWeIkoRF8
         ONgzoiG3l77ZIbsTW83TZ7lYRDaoclLkgVTbQJ1cCwRUQ6xZkEL2EppZa7Z7Djwjg6Sg
         zdmKftW2BySaSPipJHTOInwVcUyKachQbbF9esAv5jYC6P0HxcHuCcDRP9Qd4zAwAzhx
         8HSGUy7DwM4x6nvt+SDzVaItYod2zVLNqCqQTiStq5p3fda8KvmzUEWwCBzB+GrfVszN
         HHOAEg4YBQYxTBLSXVgkBGp3tjYyUh8RB+RIfJ5V4Sz6YW2OPuVSKrqiiLrhS4oFCsHr
         QLiA==
X-Forwarded-Encrypted: i=1; AL+hErEckyUW0BhXQ3TpzOLufaH/IL173AXC9xYArOIzyimA8Asfjim7wJ2IWwShy9rVPcWorViJ0FJaNUV3q/zuBdE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q6xTWc/XvTk4jGIyrgeOOs8YDhXv+po8Y88B1BoTgb8FFUlT8
	F8P8BoY/fG2uEPwVu0U9Rj/F23aBf9GoDqP2D/74HtABfP6DEU5zy/2Y
X-Gm-Gg: AZFdTZdqAytcSEaMKiJcXplTTAphNOwIFoZuRnm7Ac9P5U5XByvfOJ4E8erUk9kFupn
	71QrZrd5Ik3SMVKiT6E8lnJHP8qeumFw4iAECTPFLTN+73i7hrdfJ1+fs+p1DUnn5va2XT09H7Q
	x8NJMTnDtiYA5M2N4sw0JN847sORfH+FufQXlXCjxYQ/Bs6z+08LHsXSImK9Y9dP3e5lXzZ+HNj
	qraAMt0Ru4Aazm2nWzRM55/7CL28HlqDY+y/cs5Fhlz8OVAtVO839USDbhHt7HX7n7C1ckAjuvl
	7dJO0q0a6tLtJkxN65x4XAX7KqkSlkz5wKLECg3ZeSaDHQWtPRfSZuf7NSUSGcHu8ZpY92xq2kx
	C56Oauq+g5ocswRh/sttiRuqEPZBIwixkxzuUJNfQttkkaKIQH5TTkGHA/uRcNBIdjluWF9mcfY
	aQVJGXQTL7eu7yRo5moovIgKeehkVhmgSrURS5S1HzEmr5K1qyDRJ4j8VkAMdecyFQrkpXWBsBA
	l4RzvFhaGKiLwh0vHvAq6fWc+7ODuHDY623pceLNmou2pQM7razg2H6SYOY+iQUBf6yOXKIh8V4
	JaaQXJJ4EoQkXCfqqvtwgJ+7wNXve6XkcRluKSzra3ioCO0M
X-Received: by 2002:a05:600c:1d05:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bbeb8d1ffbmr4029825e9.30.1796342743733;
        Thu, 03 Dec 2026 16:05:43 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:27::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm122761625e9.14.2026.12.03.16.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:43 -0800 (PST)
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
Subject: [PATCH net-next 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Thu,  3 Dec 2026 16:05:18 -0800
Message-ID: <20261204000521.3396802-9-mohsin.bashr@gmail.com>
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

Removing a policing rule must also remove the rate limit in hardware.
Add police_delete to verify that a flow is no longer limited once its
rule is deleted.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py         | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index bca1e324e69a..73162c31bd59 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -480,6 +480,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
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
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -493,7 +508,8 @@ def main() -> None:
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

