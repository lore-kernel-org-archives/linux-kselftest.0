Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621603;
	b=H5lonNA/FZaWQLRCdd2Z/xUnpAc6V9mRc0mRgQ3SAwSRqfoVxA4LS6eVY68G0wLCxj1m
	 vwbUNXz/DBI1dlrDbEgM7+PhQdzzr6U4u5SJQUYZSykPODm0aeFzAoPGJrVcK8NW2NzNX
	 22r5rDEhamBVFpDrWI+1ghEFMl16xMyZR2dRJTyb/qNVoJXl11jyrli9Llfjh2+yZMwyb
	 kE2pIFMShfxCl2vvNjcUlUT8Y1VaC+4BhaZkCUnxGSItDukmEcDNOdt80eOheCRsga/Wc
	 ECpPX1Ypo1U4Dhqmf6jDRp8kRMz5IrGToJ7nBzn5S+0l3UCMV75Y73/qJ7JlS7Kh8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KE0RxWJun3Qhbm+27MRjhsUPAdVJKA1B2eX0gsOfWTE=;
	b=5jr39PUXwtnC+LiamcSiAGbKyEGWp8q8FSKYEzKfyapuzREYoRxCNSBoyNknmVackj0U
	 nnYaPT5QfYu/JqwPDboyRZrCATGRwzMt1s6VfnV2+VX6MfqpYJefs9m+ipRxI2lUgO75M
	 eTY4Ac23msJMXDkt9HrshEVyHaycc9DtGDjoHW51k9f5XA+iFW15F0ECYGCx4Qu2xnbZW
	 pQpn8ZcQjJyG1oMf7ezEZlPosAhRDEhaBrXOIgSsSX3hFILT0tRAR0mvIXNAjzkvHHCdy
	 4aUawHXDV8XyxUwlTbVxO1DIai2bXE3MTHI9nTlrG08YKIMPdUW181ekm+esW2jGTJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFfk69Ue;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC0460A381B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC0460A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFfk69Ue
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1569902f8f.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621601; x=1797226401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KE0RxWJun3Qhbm+27MRjhsUPAdVJKA1B2eX0gsOfWTE=;
        b=NFfk69UeioBmqfOBNQA5kd0yy+wKO8xFGw67M0lsQ/SfSoroiz8HluW1OQBjbEHu14
         LxSCt+Wh06YBzKBPBv5pZhWV4qsQCSlDL95Y8d4JFbHFB3mp6t4PW3U7aQQFEa2rtrgi
         4TOKIKdimVGNHdJxNDJQriUc9PNZICiCQe5tcSs/sYDGSoveUi53TBuGt06NRAAeP3Gs
         azL7vpCehRZbTyMlsedn4BP4f3q3LbCUlSbQvJaPIRDq8tmbdXnZDDGuWhhRe74pF6pp
         /Ih6Q8QBbvIYX3Ku9HS0Yk7d5YDavILYIR0XN9xhKi7JkWANtKbj9zzPqw9k7SktjK8G
         lc2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621601; x=1797226401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KE0RxWJun3Qhbm+27MRjhsUPAdVJKA1B2eX0gsOfWTE=;
        b=z35J4E1lPAKDI9EBT6nWOBZVthtnVZ2gnCPFMg087D9diKoFw3Kebjqw0bnOZ7Ezi9
         o6GEFCngqLlkAeFI//8u+/bvPhtoS7cQA2cHDlHU6Qj/uMgGlt8/q0+3FWDVsgjQw5mM
         Hg9ug7c6ADN7UvbcIIUxf5g4AQrUUdKmFsbz003qLRpw0DRtell0rdN6GAXOKGa+lxld
         vvVl4MyI6/ONU3iB387gYelTXjbBb+0mP//JZGmI9e6RRlVbPnrRynBjb5feD8IUOk/Z
         ZaV/jNc5manEnafsiIG4G1zoDcaJz53tkdbiO1vOugIHkHQVITkbDYgcAP/uZxsOHc0q
         nUZg==
X-Forwarded-Encrypted: i=1; AL+hErGBLxQkQEC0fWgn/Y2Vxw5AalY1K4j7tRnwXJbm8xde4CSFjrP1mKoD/j9TvEeDU16VkV7oPJs2IVM0pnzDGEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhbNrZFEDaBGKh0i95zEa5Til6CVhbJBIEfx5zdhChn6BGD+B8
	e1JXEikp61UUIwidLSOXQVNEIfAqqrJcmhI+PGoCp4K+rN6tnJ/cGa0R
X-Gm-Gg: AZFdTZcSYMDSwKNe/ULrK6MGi2fh/tT4ETxhsMuT3Yrjawkw+vGdfFklNHRaU2Pm+40
	6fgfTbDtEyu+cMFtzoK+KU3y0T8PtoyXAiZysnEyhxqOj7Pg5IrzU39h9aM/LpCiD5/i8Ny1slu
	0epviUoFBejU7ElQIdYUyO7hrvfjefHh4QYTkOwKOCLfzGSmqqcADRkf4hSXUFDuYSdDckNku80
	RtAfryugcROZVRivvTU34X30LNKrqyJtmNbyzJtPKCLKMSH3KHoxRR+RMVrB9uN1YMT3lE7YQOW
	8TjuQP6OTJZkRXNF2i5aJUYd+HF5kL/vfJ5MNjkOarbsRvr1ONltaeBbpJx7yl1FteneaGoHTrF
	KZSxZJ7W9ca972zq9OIt1zkHOdUhnDzkQ7t+V89eRAwRqopvnfEmnZvwl5wPyMp6KE1q1BIzvmy
	74QaEzn4IqpXeeS8BsFwL7E0kHZ5+AgCi5QnJ8x+F8rvOriuSON5x98Ob1geKUtjCxQAJ06EjqX
	JR/TOfhi6r8+Ln0Ga82/0PR2ie11GEX/mwGcWctQQ0r2lnpMhyv82MlYn/ANVEiV30ixCSDMNBg
	0GmotgGl+mlKZD3LHEz7DLPzYYQPvbXlkXW7akuz43nIRdA=
X-Received: by 2002:a05:6000:178a:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4d1eb125e56mr20802248f8f.36.1796621601243;
        Sun, 06 Dec 2026 21:33:21 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:f::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm18016691f8f.31.2026.12.06.21.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:20 -0800 (PST)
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
Subject: [PATCH net-next v2 11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
Date: Sun,  6 Dec 2026 21:33:05 -0800
Message-ID: <20261207053305.1619757-12-mohsin.bashr@gmail.com>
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

Containers often get their own RSS context, with an ntuple rule steering
the container address to its queues. Add police_rss_ctx to verify that the
policers of two such containers limit their own traffic at their own rate
once it is steered to their context. The test needs 6 combined channels,
ntuple filters and RSS contexts, and skips otherwise.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 77da58d6989c..d58e194ac0e8 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -678,6 +678,70 @@ def police_with_ntuple(cfg, ntuple_first):
     ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
 
 
+def police_rss_ctx(cfg):
+    """
+    Check policing of flows steered to RSS contexts: each flow is limited
+    to its own rate and stays on the queues of its context.
+    """
+    _setup_clsact(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt < 6:
+        if channels.get("combined-max", 0) < 6:
+            raise KsftSkipEx("Need 6 combined channels")
+        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+        try:
+            cfg.ethnl.channels_set(ehdr | {"combined-count": 6})
+        except NlError as ex:
+            raise KsftSkipEx("Cannot set 6 combined channels") from ex
+        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+                  lambda x: x.strip() == "1", deadline=30)
+
+    # Steer all other traffic to the default queues 0 and 1
+    _set_rss_indir(cfg, ehdr, [0, 1])
+    flows = []
+    for i in range(2):
+        queues = [2 + 2 * i, 3 + 2 * i]
+        try:
+            ctx = cfg.ethnl.rss_create_act(ehdr | {"indir": queues})["context"]
+        except NlError as ex:
+            raise KsftSkipEx("RSS context not created") from ex
+        defer(cfg.ethnl.rss_delete_act, ehdr | {"context": ctx})
+
+        dst = _add_secondary_addr(cfg)
+        _add_ntuple(cfg, f"flow-type ip6 dst-ip {dst} context {ctx}")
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
@@ -753,6 +817,7 @@ def main() -> None:
                   police_channels,
                   police_ring_size,
                   police_with_ntuple,
+                  police_rss_ctx,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

