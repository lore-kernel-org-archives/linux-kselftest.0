Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621595;
	b=TZ3GZ3v+0X3UubyTXq78h648mVH56X62zEuwxCDYDs/85Vp3m22PLNzcORVseoBC87nQ
	 6hyzZBy35ua2IZTkBzoag5vJlyXh93kit4JM46RMKtc+64xfiJ6BjrlMXamriMEsRP10n
	 G9A/vK5fdkCW/j3rptrJGdHG9gHlxK7n6pOReqRFZwA3nsg21wlnGQ0HdjuOpDdZn8wtt
	 ttxA66Ctn7+iWsVaw3QMiyss0wIS8IuuZsPfJoNUcVnnUx50Jmww6cLsu8F+LrYVKzM3Y
	 2+azFZTP/Uj7vwlNnxCpQcxpyIjwQ2WsMsFn6mkx37XTm1xdrUKl+4peLL/d47yelcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
	b=WDSZK7uAzcX40rafre18+ZlA44Tw3vl7RdEqP4DC6RGMEtRwdWjY4J/vbt1zH1ijDgie
	 2qJWhVSCsw9PNe6ehT6R19djWNPABa/hpD3QiVEn1I1VRkCZA9JL83MQ+0pXeORuesf9r
	 b2ZTdfepYgqUSCLKmTNsWldPrWoissBPJLVKOJbyQagDpCyiJuKhn6CH3eA4fghaBGwRv
	 hFjhD059EUUC/q8HPEnzji1vMziWM2mqIIdbC08g4AYWD/fZiJMEP9/LhE+AgWsjqYhJF
	 Q45HNTc/+kDx19rzfDNPUh5jRYfLbvVCBZDSuOFJfxA6W4QOfy8xJiSOCfABSP7MMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6DRyct0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3240606A69B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3240606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6DRyct0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso16520045e9.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621593; x=1797226393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
        b=J6DRyct0Yl9KHvsx1aW1KNOrqnmosgnk3i6DTKP/Ehwixs+jwAWX0q7BE5USBsJ8Pm
         xv2lXu81pdPCQuCI1EIkzE5UV7jBbyfrFcgkWI93cbkbkcVDGOikTDv9g1rHx4aCb7gH
         ltmJ/5COsuh5k+fl+01MBGqAZ21m5DSoizMWPD0iaj9LLNJHI6FetNhxzstUk0u+BiZo
         4PSJ8H3/GDB4G8MhHP/Xm16NxEWevVud+OrN6dqKKYYJeUDnAWv1hAQmGnrrIjRK73DO
         /jWPzQH97v49HPvvI9FgOzv0VrsjMM3HfKrrBjI1Y4kXPUakrpo+I+inZK3TR9iKYLdK
         YIDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621593; x=1797226393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
        b=Z6bGT5I4qYEs98MAHCrt6Svpc1aPOEwajWFU0sUzf0Mpl9agJzwPKAMukfDZLDA/Rk
         323oPofjnyqnN7sqXh/v/DBFPZqamQWws/GRGAayAF64tAyYRe3RP0UasJ6ExnX/eLRf
         MVAALwGZsenX5h3fxdLYjvN3cb7hYBrkj9j8/JvipQaXNKiejXDNFNq91BSFPIjyNIZO
         2JVZx4In4ea5bS15pZlP4tAVh5Yykt+2vGq6rLOZXT8fMPISUV/covFvNWg6NSv7P4yM
         +ounBQDVolVGJaobinm7X6nm50J5wRAncARhWC5iWCyWve/B2wbpH755Jfa0qaNrqs6R
         v/tA==
X-Forwarded-Encrypted: i=1; AL+hErH+TiHiLcIoJlKLBH4y/9Ox7apQ3QbfLbAex8mnq4+mtODjboy30ugm7BgmlJUP+oc3z6lAxBXhaSEnJeYWIWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xje3tBkzhnDEvuqxo2lIP1DZSvW5OAY1AZMzxI859Y6t60flm
	OjIgZuBmRXAlW78Q0fKvbVVDk1/aILRxMuqgE46Nf6IfaWPVepwX9M/V
X-Gm-Gg: AZFdTZfb8E5DXaTdrf8pxsDCqiXNdM2RD3ogrWGcAQUzEte8Fdi3xZwCmnVdZOdLUid
	HoOwHo06t7ackJbKvxZ1UgsvTx88nOanVVXX3pbhW4PIM0UDC5RNl3tuO65NmX02K8DBrUY/XVp
	NBSipbgfTFCi46WCuBr0BPWo/HO/jOXcnAbCix32ie8dZTZ96zPp1WoG7fajbMgx9RKjZZhabJ7
	Re7PbpqIH7PS5oC+NBGf6BhfrnRIWMZ3VVjFH6NGg4wm0NeqzzunluwMQCGCwstgvDjFa7kdBEd
	OSm95PlmDX6MZWpgPUj2YuyRiRHs2bIEG4EkMXikaa/AcmwEP2GmmIoHVIoLTPBZksVyXr2EenB
	0AQaCDfAz9IcEmic8PjAFvQn1XluPM6dbx2jYL2OaSBQflYlZQjtAI6HACwOWkDSxPYEQi72060
	5ZPIKWBc2UWl4RRDzdHlAIarf1yQD08HEQuHz9cJl7NfAczzBMMY0xjjaP2fhCF+w5ljJVLWlPU
	wofWGYQZj94IFVKYUKQD/qYxQO6ZU54+nQyTOSaIXvoNXjdTMnVm0Ugx83/1lRDSd7RyyD8b1OO
	1PslnnD7djgl9EKpZdv7C3ykpyA=
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr120379065e9.29.1796621593280;
        Sun, 06 Dec 2026 21:33:13 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:19::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm21281529f8f.34.2026.12.06.21.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:12 -0800 (PST)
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
Subject: [PATCH net-next v2 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Sun,  6 Dec 2026 21:32:59 -0800
Message-ID: <20261207053305.1619757-6-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores the
mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone.

The test skips if LOCAL_PREFIX_V6 is longer than /120 or the device rejects
the rule.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index fa88014399dd..6d99fe036ae6 100755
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
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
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

