Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621597;
	b=nn6bs7vzr+NUPcEM+FN2gENiIKRdyy5EvysiJAt5j28Aa7net29pj6vk94tG1WJGOuk6
	 wjw2lKHLiUzUQVS6vifsDKAHMqyhaClMKyjBFTFfffodM+ZvM/P89PV30GnRrQ00c/ge9
	 vgj4J55KFfdEjcAbiUtdjNYOa91QaXtxeZm+TmQSDB/qIvfRAri1rZ4IwD/hQ9WikvPTl
	 n5zs4PNd+9s0efaGUAo+XXCej7TvpH8U42yM3G+z6UG0IpsWF/gkooRDmoAG6Ax85Fizc
	 NxpEBGP7sFel4UZKzOB5dvAQz+PF47A2lsBbKPTzw3u14vOl28xBIqkfqGva7bKLoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
	b=wsWtW9xthxyIhDPLU9WCAbup2X/QuS+e+Kn5iTvESS0/DURjgZVA5TOuaFHCcS3IQmlQ
	 TxIYBfJlwc1OfALOQ+3UxYxrdvMLh1chiBQS4BD8SVGv2ggArg6067OYJtaez3N8C3tht
	 YAKKOOd5Qzoo+fdueOQhN9OCQ2Ier703i2Jr7GZP+tZEyHaMmvBeSAma8GM7JKbm7lhHz
	 eFNhEQHdNlYGJYAS34TIzK9gXgZFEoFug2GeGD9oxhF9JJl5J2Jt7cd0RFj8c1kNSHCFp
	 BcrsqJij7URrR2EPQVS3SdFQulra9KFI4r8pXq7PABMOy7kt1k+A4TVLHUOdZCXYnvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKm7eX7A;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D4C60A2609
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D4C60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKm7eX7A
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso2102748f8f.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621595; x=1797226395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
        b=fKm7eX7AHeaB55eYSnUPS+DBiStVWQWXLItx755VDcd4qxgATJtYD9dt8tHiTmuTBx
         HC8J7MZNGaWQoIwzlAmoE1CP2NuJgOwGneocBO81Q/ONAq1HlwMvL0wtYhsNVQxXA3ka
         Qo40Ti8V2Ky9VJOvGasx7JidBi7R27N9CP2Hl8AbEWlSmxaPjpaGXG8LMzE2ko4eYSTN
         Ek5Iinu6O4zyMBOh8rk8nFEsFPlfYnW8mDI36lg6izD4h8vslHJFPgPHNYFuIX3SF1AV
         BHIEBOsDk59lq14703gj4RFwLh/ISiz2UxRhQhf/3LWyrV6uJV9D5Sc3/QwAsYKccGrg
         HPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621595; x=1797226395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
        b=PZY20opoY6xNJbralGBf4UqPSyz9IHoaV5//Jx5RaAgfP8er/mhMWX73n/7CNnxYBp
         Z0LR20E5+tjmeC5sryxnvmchgD9NYXWtDEqTrGSyztbcDclw9ZznMWy+suaju8r4zHFM
         SSGdl2xUtZGIcOXxxKMQNmyLxXJA6w4jq7bSqkf3wDXDFUMXldG4t1c2BsrLdD01CMGV
         ilY6yc72MJ9eujzjqv+Lv9Zog8MqAxIX4yGo0K4gOZ7AUjEd4PxHrzLxc83UUOOq9JpF
         uBEWIzCkXezuKJ2qXkDnMxW47ppXRGZjJ7wfMUtsvexoa0DNoFH2/Vykci5JD4V5kl0M
         dN8w==
X-Forwarded-Encrypted: i=1; AL+hErHwhV2+hl11CNEb2ToneStoV/7D5YpGdTj16c5eaf1uGT+RBIOkRxcmd1FmnW8K0bOjb5GPV6TgXjr+N8sxu2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG1qav3oUL5X7ZGHcN+9lzUKcJ2hsoGw8uI22p7MDFh4LyRyLp
	1eCR7BHhwxP5gjCvOck3G8fYd5nuq1CBwwySBCzwHjozaWgu4ZK4QyfTiluIHW9u
X-Gm-Gg: AZFdTZcjMOD5kPLtnhFZ0PCWIM6hdf6wi+J9Gjvq603b3SkcodYr51+YrFOB1DmrARv
	2MC4yFIwOJq7k4ktWuuFg6kCWxdoGRYCaHaFjzKiiaN5xTVTWvIFcaOqxyKMj0zydqcfCGmIGzh
	8XYe/cUG1kmS1rvp6HsPfSmOJKeM1Iv/u9iTJeWjYP1JZLMKQiRYrEu1nJzTLUqHpzRd32b+L/b
	Ifu6MsYX2UJxUyPxVn3dlsAMcoYiAhL2xQY+EPrCerzWJsMsKgnGlTLlm0DAYvHxG4IAZMRv74g
	7chvVgN8SiDdwMI+uO4ifuqaCUpHj//quOxi6qMEnsVKfGBdw+WsjOEMvz04nPc/2mG4AgVIm3S
	iJ2oa1/LlRNbWMgzryFEDw2B+0BbV6LXk6ZY5a4nnOVwFsqGNcvl6AZIyhp5BBV0ME5ybS1d2lM
	7Xg8ZbJUCePGh8d3AuytsaZGrv/sJWbl26OSCauSQ52GUFtU1j8Jb8IY7U0ddlsXOTCJuycCD1h
	QlbHjIkosZ0fi0bpcDo6saPWg0gfqhTFifusfXOP683K02dQSPWjdNU4HNUhYUvb64Aao84FKcI
	lI3vvr+Ezw4eEr86yhUthKExvGn4W1aeGS35p3Kn2Waz6xgGIA==
X-Received: by 2002:a05:6000:4207:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4d1e291e169mr17979473f8f.1.1796621594670;
        Sun, 06 Dec 2026 21:33:14 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:13::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm22808797f8f.39.2026.12.06.21.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:14 -0800 (PST)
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
Subject: [PATCH net-next v2 06/11] selftests: drv-net: tc_flower_police: Test police parameters
Date: Sun,  6 Dec 2026 21:33:00 -0800
Message-ID: <20261207053305.1619757-7-mohsin.bashr@gmail.com>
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

act_police supports more than a rate and a burst, and drivers usually
offload only a subset of it. Add police_params to cover the pipe exceed
action, peak rate, overhead and packet rate, and verify that traffic shows
the effect of each option the device accepts. If the device rejects an
option, the test skips. A rejected rule must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 46 +++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 6d99fe036ae6..c1ec94af638c 100755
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
@@ -68,9 +69,9 @@ def _add_secondary_addr(cfg, want=None):
     return addr
 
 
-def _police(rate_mbit):
+def _police(rate_mbit, extra="", exceed="drop"):
     return (f"action police rate {rate_mbit}mbit burst 1m "
-            "conform-exceed drop/ok")
+            f"conform-exceed {exceed}/ok {extra}")
 
 
 def _try_filter(cfg, rule, action, pref):
@@ -330,6 +331,44 @@ def police_dst_prefix(cfg):
         ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
 
 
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
+    reject it, and the case is then skipped.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    added, err = _try_filter(cfg, rule, action, pref=10)
+    if added:
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        _check_rate(got, expect, "policed flow")
+        return
+
+    if _filter_info(cfg, 10) is not None:
+        raise KsftFailEx(f"Rejected filter left behind: {err}")
+    reason = err.partition("\n")[0]
+    raise KsftSkipEx(f"Not offloaded: {reason}")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -339,7 +378,8 @@ def main() -> None:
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

