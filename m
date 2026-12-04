Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342753;
	b=X/4tL2c5Ur9xMBXTBr+0TS/mRCiU519tJatjVRY8JAANdExAKgSTncv4ENICIFBH0g3a
	 wgSEravk17FI+q9ufBYrRrNhbtAl4dbvJxYfapuWXl+ZVAbdaDZ/rrHhyYTtWIU4g7iHc
	 V/APg7HvB2Ck9xtG3BJREyB6oyFwtSCuNzbYXmQrnxoHwcNF9WlY1nK/+IshTXD146OiP
	 yBaqXlsKCRsZXS+kpbbKGNdQ5mKH/wgqKhpG4vWYtm1jFoQwqI+7I/HHrViwF8U3+kWtT
	 lNZYwv/0DS3o62kuDL7t133+inGkzteh9fBtboHeCMaqbhFgHG4r95mSHcN/61SHYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GPHRmwoxsUixX/T6lLS1lzwDLuBkjzOBvGHbbj2ub3s=;
	b=pAOWE7qbPEmehe2HcF/e5kdbDYwOshvwMHOtxHhVu9InSDGQAY7AuBHyzdRdF6Zh+SP6
	 WVrDxp8KsMMt+rs9x3YkWN1YLXuYj3La+jX9A0LqD86Pwew08rKZbrYKiCGOPXlIVVFqR
	 yxF0NHJqtrtVBm4ZU3MRYbowD6csGQ0wZ/YVk71WLtjk3G6SQpvcbqtpsfOLVDOmVXS9b
	 uMsBZ4J2/evfldz05NpNvCpxBHWlbEDlo4iRW58MpJZFdSCT/lX8o7Q6XL+UOTGXOKkDt
	 tY6db0G5berRvqEcHPTXuCRDXPg7cip2il4i7wfo/ZT8arWfCOvPhUAx5nCHdUys//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQtBxad0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D530A606A690
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 00:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D530A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQtBxad0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso2238985e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 16:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342751; x=1796947551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPHRmwoxsUixX/T6lLS1lzwDLuBkjzOBvGHbbj2ub3s=;
        b=XQtBxad0eM4NcI9JYsVbXHnBwSgdxMEKooDXDcfev9xR8m1s6b7J8BFrnY+DGoocMd
         2DygAhL7/ff7oUdatU00V7e/zJ+42HuAdP6C0qivaHhoyr7mvWE4N+awNfqqBzShNbni
         DunPG1l+PencU9lWCyTwIrthoi3QRaV82e0mu5UT+lot2fOPrWyibGMSR+vLyXYF1xcM
         B3CP09SmbaLTJzQXKGTrmzhE9hRcK7d5ujix0sil+C0kM6sMq4sEcdEWMb8FUsZA86bt
         MODD0ZJmL3pAptPd01M//OGweih1kWZNtEpxQalYorImOtfz3zsUMqxpxrBmzdyUhWDF
         hMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342751; x=1796947551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GPHRmwoxsUixX/T6lLS1lzwDLuBkjzOBvGHbbj2ub3s=;
        b=sywmgTGf+zv+vv9VeG16bP4GtyuIzSk3koy3jSHNwptj/PisZVBzN0IdobmoUudTqZ
         pxB2Y0SGbIC+gaiXJlar83WX1xOgCQUjpnmXnZ/yP7WP6Bq1IMHK/GYymvTdFzRUYiqF
         CvpZHOgARYH+2X5x31yCN86wPHDPTKmJxr4EZQO8EIn5HaadU3b7Ovy7u1HTzHug55nI
         vUmpLy8eKA21QYQJQujGzi/eujfbd7F9OHwHdQLWAfqFztz/IXudIl/MtLsx5Gv9DbhC
         qR3zukHuXTFHoHJO1jzfOoS7fVGR7Ew6eKLYHIFcoJ7nkcw2VczyWuEyi/dcWKqUIpql
         FdPw==
X-Forwarded-Encrypted: i=1; AL+hErHgwLgTUsR+h+NR8hB+O4m6Wdk20DGVKiVE6vTf7JDNtvAWYzvTGzPlTUE5yt7tOH7OcVqxgOqGGj4WUCxw074=@vger.kernel.org
X-Gm-Message-State: APuU4Z8257K7nUrBMAwpVECsPjB8ao9b3Y1iSjo/Yna3Rxp0jkeUY7oT
	YgW9TvXCSOmX8F6D1LmOaziKNVQ+gkFy1Jg/TzAfo8N/sCMTpqWju2jBAfwxnoEy
X-Gm-Gg: AZFdTZcqge+iz9H0CZRFLu2d2qE1TAttktyp5LrvRYKCjreC8288y6AoT4iu7M3+jJs
	Jo53OrdKlrbT9Q/++xxBz/tYL7BCgbZPFAmJwhKBb8IeSDGFAVa8shijUAfAfzifTnM0APY1bX9
	V3Dj+R8NXYWxBohnSaPWrvt3I+gDwmr39onBBhCfXQwXVgfBlotnw0/Jd7F9uL2Q3tyXgX9nfRi
	qXkY4Fyohu7EfzfAFCDGfEj+IYJUL43uv8R9YJ/k51yvV5L2cUIyobNJns1rG1HmN6j+uu+FrWP
	Nhju2gpSTE8pkFkZFy6aU3rea1pK1VBKC/6/7hxyaGxNte4vO/3Lb5VtyTD3YM1NgjP3FtbiK4w
	Z0UGpqm4Hdg07MEWI6p9JHaYBlfzhyu+zBbjDt8Y0OYA/0zYFEwD8cNSGzg4zUSOXjRBgrOJGNT
	8RvAbpHqoykK8mUjYrBYVm9q65+E9b1wHoXtBGhdePthVo/Q3ZmHfdE+XPZbFJuR2DlnD2TkKyY
	a2McmEk7VcbzEnvmlUsuKvh652Mk4yactVvHhyAGojXNUtp6o/gptUKLe6DEuO7VV3wLidoAWWX
	Nl3IJ0s2bOuoS6JLtpPEelbBQ4dq2yBfNnci0dvC8QmVRZ+i
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr4219095e9.20.1796342751284;
        Thu, 03 Dec 2026 16:05:51 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1a::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm14208235e9.14.2026.12.03.16.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:50 -0800 (PST)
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
Subject: [PATCH net-next 11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
Date: Thu,  3 Dec 2026 16:05:21 -0800
Message-ID: <20261204000521.3396802-12-mohsin.bashr@gmail.com>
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

Containers often get their own RSS context, with an ntuple rule steering
the container address to its queues. Add police_rss_ctx to verify that
the policers of two such containers limit their own traffic at their own
rate once it is steered to their context. The test needs 6 combined
channels, ntuple filters and RSS contexts, and skips otherwise.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index d0315e8bf2b2..d3051dda49ed 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -683,6 +683,70 @@ def police_with_ntuple(cfg, ntuple_first):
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
@@ -758,6 +822,7 @@ def main() -> None:
                   police_channels,
                   police_ring_size,
                   police_with_ntuple,
+                  police_rss_ctx,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

