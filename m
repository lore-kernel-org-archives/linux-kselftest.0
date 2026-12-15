Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378109;
	b=L6FWg0FbM3VEHgV0jwY4ZC2NTacGgBS+sj9eb5aT93Aodhf3Ofk+VA2hRG1HyPthbtmK
	 NEeQZTlyt4xvdEDJ+p6xCYFxlZRKxpx7315oI11AeJDbr+3w8jmDB/PZYrYuqBtMTRx1i
	 40bPZKvADfOoZ/nJDuRya/Fs4dQBYBcx/tryht/WowGN1SGln1tePMznc4+qv6E4ygld7
	 vt6EPLQZU5UPDrh1AVcvvWNHPYTcaNemvShnzUd9MZChOLWj5LpaWcYr0bd3dNqfKMPX1
	 d5f8Vh4Iw8r8ULf3+hOAuEEd5kaIsN1xCBgqKx/ISE52Jko3MxpVsy3iKocA+v27WNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zcK9LiDVn4j3uqyIyh+/vz1uEy+JNKR9lIHFTCfIB/g=;
	b=IpflQbXmsqlcfyaQckQ0KJ+napg7tJT6qcsKqycCu6ShevKvxgYzh+beKI+7XHX3nsAQ
	 rpq6SnRw5C1vsP0ey9gMqIoFvQp363uMa008q8Cu11lTfW++a5kT9aL7eJiN+BveX/iZ1
	 o8i9TtIOOiepPfIYJe6Zr0J1tP0VlofAbymPwW86dUWqY9lOXR5kFYDHAnLlc7esEsoH+
	 w6HJf/sGuRZS0iT03OTCSoa1FrCqIuTvwo0IDFTB8EIgAwiGN2J2epqba6NMbLrrTcQaT
	 wdWKIlbebRiGYMQbrmsjqdrv5+s6wnkU5h8cJk7qL4TVi8wZ/GUsnGqxk41ItxGqxkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTW09Qos;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DE3606A32C
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DE3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTW09Qos
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5604006459aso603611cf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378108; x=1797982908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcK9LiDVn4j3uqyIyh+/vz1uEy+JNKR9lIHFTCfIB/g=;
        b=NTW09QosNPdT0X6DC1FLl8/nIQrSd4OAy8f/mf+YHTjZl1rz2yhkz9RyGMIi1lLgZB
         LdrmnlT+eVe5X4WCwE6Xwa380/kWZhJCsVAcC2ypb+Z9G2eyQxzvYxVaI2JuR8BS78ph
         ob67/yXAzAeCSyKn4EpmDf+BuY1UpQGf26r/C5zEYB62f+zSuLqMbJIBtCUwaDZ7dI8D
         j62A8J3OI8q0NmF+tlz+JpcYOTBE5ljd0HpR8N9oEXRHYgU74cRkJ8KfMgqJ69glIkvv
         ZU/P5lRlnbYL1r2/h6ulQ0FQjj1lPowspnHcUsniltIddgcqIUeHeLarjFug4Q6TJJLz
         HE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378108; x=1797982908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcK9LiDVn4j3uqyIyh+/vz1uEy+JNKR9lIHFTCfIB/g=;
        b=X8iK6rwxuXRVYh8YIYqOpGHwngXAKjHXrhRTDVmAb78hJXkelYiLHINAHF6IFtCqsf
         LupPZI5hbyjonuaz3idzvbDVeohnzngRlDEqBOSJYDPCQbs2XhstRZTS3wcv5+IVEwjq
         17JrJ66bl+FtbC42b3MTVBvHM+I9IiNhkw3FHqvuKXxKAitM0IKHGdubfITImh8jISJR
         wzGczakbqbb2czO8bodXZyWOSfBVyhXrFp3qr7QVtMnb7C8ObADuQxkrCwSgT8Z6Z6V0
         VH4hBsFj8L+mUCYNkG5BiqJhMJ+8MialcL7ehrVzAX/klxuFgHJfs3mFeAUJRWSFILsm
         E0AQ==
X-Forwarded-Encrypted: i=1; AL+hErGTPdfmGG7KVmXX2IN4HF6uyVkOny+0NV3x7YA6XPhwJ+DlVYaMnb4AKHFNBoZoTi5Vh8/AEueufbwKNVGMqXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAeN6OeqAXjt4HSZZVlIUHHwVsI4W8gXI5KcdwjLBMhLmLmzIW
	jeW+g37JPF2oHbT44DoIWQgjShAEYbhiwJHd027YoIQyw9+YxKAoEYYK
X-Gm-Gg: AZFdTZf/Q5mgRo7wf7x3iwUNivbjO1lhSPgZ36k0XgpBVgz6/WR2y3b8AcFAEIbsjOc
	pSB3a6o79mcvkgvD6lzxgHXdIgU/oabAI/bJyOpIb+X/GVpP/jjRiGNXmUygAUF9WUM1rM6mKmW
	3cOOZskn8KUY5kDsqMnxJCtN8zy4yB2uufAosiR2bFiaF58ah4HmKsmEMRlkMwPklXKJzOIJbng
	2Ld4msIMbwb6kYbodYaDpa5qiNs310uVx/RxCpCBh/nV+TDb+Z4RwmyIHaEsXYLnzWr6Ptges2z
	MRmImnkUAEmls0BNarjJegkGESWbc2g89aNZK9Zj/sSk6zgfy0Uaoe7IjtqCme/GBWZLXGk+ZgH
	x5f+IEyZ1m1528D2tiHr8q7bwBDNnH5CrjKbktaf1NeWTfPviyoqE9lo78OFcKKp8RwMfPgooIV
	jUKkiU/yRePT9vPpNILdCiCUnu3yjD3Q7++XMs04HMmfJrE73yqPEssEoR2KKmN+Dc24hoMP0MD
	UC9T+6Z0dt8vjVuRc8I8THq69w5X8bGEgFInRj61Y72JKYkFyxWmgtFETI9MpqGg7HORCuMsExS
	yaBYdq1IhIFMvOp1zC8e9lY1btYD
X-Received: by 2002:a05:620a:4407:b0:94c:901c:85c3 with SMTP id af79cd13be357-94d8071727fmr45579785a.51.1797378108552;
        Tue, 15 Dec 2026 15:41:48 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:16::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm58974485a.8.2026.12.15.15.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:48 -0800 (PST)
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
Subject: [PATCH net-next v3 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Tue, 15 Dec 2026 15:41:30 -0800
Message-ID: <20261215234136.574254-6-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores the
mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone. If
LOCAL_PREFIX_V6 is shorter than /120, it also checks an address in the
neighbouring /120, which a device using a shorter mask would police.

The test skips if LOCAL_PREFIX_V6 is longer than /120, and reports XFAIL if
the device rejects the rule.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 37 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 47d56e498141..00175747c466 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -299,6 +299,40 @@ def police_isolation(cfg):
     _check_unpoliced(got, RATE_MBIT, "other address")
 
 
+def police_dst_prefix(cfg):
+    """
+    Check that a destination prefix rule polices traffic to an address in
+    the prefix and leaves traffic to an address outside it alone.
+    """
+    _setup_clsact(cfg)
+    if _local_prefix(cfg).prefixlen > 120:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 longer than /120")
+    # The device gets the rule with the host bits cleared. Setting 0x80, the
+    # top host bit of the /120, puts the address outside any longer mask.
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
@@ -307,7 +341,8 @@ def main() -> None:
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

