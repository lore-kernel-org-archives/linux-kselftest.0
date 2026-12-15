Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378124;
	b=rpiQbdu7BjiTv2w9t0RsEoEBSZ8Ax8D4NQZnZZr5urYjUO52PajY7Mq0nD49koYUIO2T
	 g1dOe1+MheEHFSF0D11mId2/NaXJTPkLw/2jRSSkxUBcfJskFC6JNMVCjLjutqTAG8V50
	 FY84onAhjgcsKMEmHbX+OKq7zDpau0MfZqNQtBESBVoOTESraFgsyrpaBoMAmiFxeACL7
	 WFtaHhPz/c0KrCUOiuCvs4s8ecaNsiABA8fWTwrkIP5vnJAcr6dtVX27aCjbk7dVF8MrC
	 4XHYST5pfxjZRUMlY/4EFqyDkPV9ldPjAeifB5NCY+d0dnj3acRXkH3FPRl/WGNSqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUU+qF4UsQtoGmN5Dx0UblkA6muYBYCumIOM+TEViNE=;
	b=XFdh0KAVrawDHRW6dFPDwx9vw+HPZRf/Ws+50PNYpfIchEY0/5Y91G7G9EBjgX8v0pzR
	 8PKPZshP6XYvf51RWqMx83//JS+ujf1sPT9gpWhJcYIPSuuT/1sa/qBDDFzp7axSQVA/A
	 f90GHQf5taVMI26bFQXXbfI/0+k/en03ecn3ELo6rivdjfjE7yzZl78mqmDRQqTPsBNcm
	 CQrXLRQxoDsUu6aobL7wufMkn/B+6tJ96AgYcP6DgPt/HtdwUwHgTrnJELgPWeUl2xdUr
	 jTolEKY/f8ct0FfkthY4wSM6s3CQ+uzqzQxW0iz6qrz7Noa9UWB1RR+F3R2iE8GaIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IF8UmMc7;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3041606A6A7
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3041606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IF8UmMc7
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9217fbf97fbso11781396d6.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378123; x=1797982923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUU+qF4UsQtoGmN5Dx0UblkA6muYBYCumIOM+TEViNE=;
        b=IF8UmMc7NEtPsNkkrDHNbQ3O77C9ADHMZdkGEozpW8+fSuGzGTZyoQI4xKqxprqoWy
         IBRH7kXBPvNb5b7ag9OXT6mxAFuJy3TrVvCSo3HmQUEKpdVPArC57id+Yo6YLDvBXDtg
         UB+119E0qPZMqCiCVtqQsdmrWD52aiiRdNVDTZZP8aIkyWBaaOSfZ7KamlRi2Us3XHJL
         K1HeKKYyWnw0HlrgsZwNr5J5x/upr/jMmPezTXwyXDpUSElLil3qnqSrr+rSVfi/Fxbl
         IRC6T5T7m2mBvbXX34+f1yl6JZV/aCwHrV9rT/yQ6X0VMTV4f6yNEv8kOeEfvk0NrbZb
         MRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378123; x=1797982923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUU+qF4UsQtoGmN5Dx0UblkA6muYBYCumIOM+TEViNE=;
        b=r+y2/GElvGf2K/SneGnWHGgXZ4/YZDUCpVQWPoDilclOPd8/RrqgE9KfltMBmZxyxK
         ckhItqWdWwmP1RXaC9DtJ/r7M16648RxwwkmhbE+GLZgbfrKcJjrYDOdjBWVxiKwZLr5
         ixdoGVHeHU+xZPo5eCeDIRVxk44haazXgW1vfhPUFw+m7aMLgqEhgkwHiUqdVOajNGGg
         HTUDAkNuVVWk12xud3GgKNc3NCaj7vqKhLljpW7cx2313ReXD11geGT6QbDDVy+IjzkP
         DOgzatrqiz5vYat5VSGMu4BVqkOInst3PeUW2hgInz1ZBq+7Dikh50cJxpg9UHcpkqSf
         SLWQ==
X-Forwarded-Encrypted: i=1; AL+hErFHQNxyCS4Yo31hI5m/DiYOCiedUHFoMFdv5YZe/x5Nth08nW/gmOd5YfY3saIUWfTzepLsPSjQ5dTEOOrVb1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrOg4viOKeq0SKWAMUI4XdTVVQPqX7bC0VacSVHIU63UHrfEwY
	OQM+ySF3KU0UFHoqQL8d4zO7q4yBlp6XH8BBo6MchRzL2RXXhjY5D07Z
X-Gm-Gg: AZFdTZfU7S+3jjJUsdVqjWu16VGnyMpUeF20hLLE2p2YLzdDlsac1Xcia9HH2N7ahkV
	jdq1Vsazs6wbfHvqcyXyf5+pxuYh2COxeSaYbtCbYPuQkPhvNsXNryCrAiyBNPlj+poobVfvsvN
	taTPEKsHsCjv9Rkd//RkcPvUOx/tt/DGQGhOv4kAxHxmZ0TO2v4es2xbUMLBH4dfZxWSjnhCnMy
	B6UjgcjMj0Wm8ShSw0uy29DLJWA3IUhfBJkAyrJRbBmQSHDavyIX7pSQPcdzvgvPP/My49l65Pg
	7jWts5Qrv26R9PrQiYYt2szyx+Koyll4OfwAdQzjkq97QGU5ISge8xMywySYuYo7vqbQ78+0ur8
	XQ/lokIFj2sBI3ZVbP62ZItMqIATETn9JhU3ySJLpa9BlYf8UykD0BEqmlcKlwQRg85/0Q9+VpT
	Ww0GYRK9s0d1xfutJ1V03SJ5uztMcfGZEEGszCkA0l8/AtzBA2MjI8iucLLxgEbVYgsi2PDdX4A
	/vR5FnUYeSE50KG2/1+uqkH7AVhT6zol6+GbGHTisaIdt2BF4L0KNTga7sUTjxASTznK3yfJ9rU
	/RUZQAbi5TysU9de7gqU6oNs9w==
X-Received: by 2002:a05:6214:570f:b0:914:4bd3:d984 with SMTP id 6a1803df08f44-924358e78f8mr14935876d6.34.1797378122697;
        Tue, 15 Dec 2026 15:42:02 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm5791666d6.42.2026.12.15.15.42.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:42:02 -0800 (PST)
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
Subject: [PATCH net-next v3 11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
Date: Tue, 15 Dec 2026 15:41:36 -0800
Message-ID: <20261215234136.574254-12-mohsin.bashr@gmail.com>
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

Containers often get their own RSS context, with an ntuple rule steering
the container address to its queues. Add police_rss_ctx to verify that the
policers of two such containers limit their own traffic at their own rate
once it is steered to their context. The test needs 6 combined channels,
ntuple filters and RSS contexts, and reports an expected failure
otherwise.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index d41b2f7e4a14..da3be64cd672 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -684,6 +684,54 @@ def police_with_ntuple(cfg, ntuple_first):
     ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
 
 
+def police_rss_ctx(cfg):
+    """
+    Check policing of flows steered to RSS contexts: each flow is limited
+    to its own rate and lands on the queues of its context.
+    """
+    _setup_clsact(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    _require_channels(cfg, ehdr, 6)
+
+    # Steer all other traffic to the default queues 0 and 1
+    _set_rss_indir(cfg, ehdr, [0, 1])
+    flows = []
+    for i in range(2):
+        queues = [2 + 2 * i, 3 + 2 * i]
+        try:
+            ctx = cfg.ethnl.rss_create_act(ehdr | {"indir": queues})["context"]
+        except NlError as ex:
+            raise KsftXfailEx("RSS context not created") from ex
+        defer(cfg.ethnl.rss_delete_act, ehdr | {"context": ctx})
+
+        dst = _add_secondary_addr(cfg)
+        _add_ntuple(cfg, f"flow-type udp6 dst-ip {dst} context {ctx}")
+
+        rule = f"protocol ipv6 flower dst_ip {dst}"
+        limit = RATE_MBIT // 2 * (i + 1)
+        flows.append((rule, dst, limit, queues))
+
+    _check_baseline_rate(cfg)
+    for i, (rule, _, limit, _) in enumerate(flows):
+        _add_filter(cfg, rule, _police(limit), pref=10 + i)
+
+    for i, (_, dst, limit, queues) in enumerate(flows):
+        other = flows[1 - i][3]
+        before = _rx_queue_pkts(cfg)
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        after = _rx_queue_pkts(cfg)
+        delta = {q: after[q] - before.get(q, 0) for q in after}
+        expected = _expected_pkts(got)
+        _check_rate(got, limit, f"context {i}")
+        ksft_ge(sum(delta.get(q, 0) for q in queues), expected * 0.9,
+                f"Context {i} traffic not on queues {queues}: {delta}")
+        ksft_eq(sum(delta.get(q, 0) for q in other), 0,
+                f"Context {i} traffic on the other context: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -764,6 +812,7 @@ def main() -> None:
                   police_channels,
                   police_ring_size,
                   police_with_ntuple,
+                  police_rss_ctx,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

