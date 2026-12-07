Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621598;
	b=IXGnebe97+ABdFz1W2BbM6U7hjyEUayHKhbYseA62XvxAy01ZHwqfh9trZCTq6PRfQpb
	 1awqH+6E60U6b2OLu7+Nc1Hx90XJC37/sGk27T0+A40E7cMdqzQIIGgoUrmHUvagn47jq
	 ymOSwm0/nR6PjswwxEZraNeRbbi8c2wkMybKb40ky7Dx6zdPfvEhHtNFIqVqpjaWYojf8
	 UPrTbDRjijrTky/Vanz9mqwfGuASbSaSGQozUkOswW5irBfuBFqzzujq6yUTnVynGLT8U
	 hDdJQCr0p6FzXADdcvsLlpImHmzpgouYos7LjhUD5nhzPBHhEt935IRqje8OX3P7N7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dcoHyMachGyeeG4S7E18bz+MAsTIRCmibC5KjYq+sNU=;
	b=ZPydOi0gRF8D8UVG3ks1LP6mDbLn0iMJjE4++yyDo4INVH4M/c3NWGfGyGk34s9F3t78
	 q3ytdMKtM8l/+bDOMKrUQuGvI4efI5LatlJ3X3aE5KuQ2Dtl3MRTrTR/qohEWKieA6PQE
	 jNVl0AnAXYSobIYSP2PRSWMZ6m6tHeqSMiszZGQc6h3dViEaFUBMfNiARPMsC1dNohpXW
	 yA+nZjSSFkg54Srw5DlNGXRJYYj5wQnJ0hyb3EcRsgIhO2GeyToipz4pc4fQFumlPoU+l
	 l49YZMVh4pxllBlnbQ1cLVX0TzZFkv6evOq3R/F7LSJCV3IoG/nC/5aJfcKx7Kn8icA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcd+FMFO;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADF660A2620
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADF660A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcd+FMFO
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1658110f8f.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621596; x=1797226396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcoHyMachGyeeG4S7E18bz+MAsTIRCmibC5KjYq+sNU=;
        b=rcd+FMFOIH5DkCltvy76+16cGz09XEDc8Me3KE6x5c+Ve+zIIAwRVn0Lh+N5ptvBsg
         hkuW04wsk7pwGkKxUonroEF1Va4z8w3xsH7IsstooiC36oxFUDdml2zs/yJbwWzGl/oE
         bnnDpwHQNGi0sf9mjZi5Fe4lNkwr8IdXa8Rqd5R5wL6V1unltTtPRViAe/nXSHZU5TIP
         TqxRoABA4PIPdXVrQkNGczLBCZKDCQMxu3ANLL+rQpqSqsGts9L8/uOCTdWrY5Kp7PGg
         LmdgEzYH95/orRDvuEZ1pO0wQTw/tLioqkJEIdrPnk5alg1Pe7hKfqE2uJjRRXRXEXQT
         gmCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621596; x=1797226396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcoHyMachGyeeG4S7E18bz+MAsTIRCmibC5KjYq+sNU=;
        b=kYZXI9ptvTASq4EKCGNhPQcK2WkfRvjhVPgiPjldRbDwMwZ4cGWGzPb41xUmZLn2Zz
         bMBrYj0fps9xIEYiB+E3GYP4hB5twk+6/k7/cWDsfre4WC5wIt+iUV/rHVH9XlkSY4Cw
         QOCY/0H8i5YltacklpwsVNraTXVKQuL3+IeLvFX6o9EKyc20Ju6DNEbytz4DGgGAtlBg
         VHRiG6ZwEjMt+jyIXW0oOHZwS+9FwF5BbziVUBJgMj5fFxyimEQTxW+DM/DXlsjQxkRQ
         1ZuakNXi8B6C1HNdPstlpHfIg1tfkmV0b1sDFf0xDFHZBq9A+sq9gAhqde9xlFTkVdg7
         6plQ==
X-Forwarded-Encrypted: i=1; AL+hErESgXgVOFec/PxQakbdcH/KH2IAzeq1qg8MPvzEpaBUIRlSMuWM1H2n+MIQx0USrHIp5sMmEmpJ+gxT7MtCW0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNTxIGEBysLbA24ssjaw7QiKUnvJRF/pXiJZr8eDriNqDMFAnU
	gSCbUlmW6QrRv3qLMsfwbNHh9iY397JJhCvhRyZP7Wr3HuaFTO17D//h
X-Gm-Gg: AZFdTZdiptA23N67oTyrEXgHOluBDrJGnGYJFVU/HOQqxl1R90MkoNVSdCybZYzILdL
	FfnJuCXtLlodf1To+RVyFtjkjM+35nKmMAP/tPnrSAUO3pVphiI2Ey69y7SvHuNteW4nxzMDo3U
	c1qkXYaGg0mGM7jcNSa9Bd68LOXZHq1VCzHjKT4fPKwYipscedf3iqxtcgq8WqtF6Hm/Nm+tzzy
	Iu1vrZrQNsBMdPHGoiVZwDJgwn8LKNIZepcy0RkiQDXFz/hZfWuYZb22C7dqsq+2esNMYVzmyQx
	W+GCkdsF6UepEQe4rOb2lhihKNmgyJoAI3dCRtynyJOtbbYsLcsfwZtDrwOmmSRXHkXRZxou8An
	iJDThQWBbnVWFyBPKZeVtKwprEu0Q2byxrDcOtDW8ypCRAWBSK6gdJ8qgzNYkAGMX51xAVlaFfm
	ObSFeIKGuai38chHk1W83w/P7TivTDHy+hI3+fSyjft3Izr5hLdUFERcTZF5RzjVnTVSg2uVUQ+
	ulWq9gZnXSMiqv7xaBqflScPV/6Zbbyyn4Hz3JR129j7CRmkJM2d+OOiTzJNZRaULwqFDEEmPzj
	Z4OvmSMIKmzxXdSkkkcWIO+ji1k=
X-Received: by 2002:a05:6000:3c5:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4d1e86121dfmr17648597f8f.11.1796621595979;
        Sun, 06 Dec 2026 21:33:15 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:35::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm22011205f8f.3.2026.12.06.21.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:15 -0800 (PST)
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
Subject: [PATCH net-next v2 07/11] selftests: drv-net: tc_flower_police: Test multiple policers
Date: Sun,  6 Dec 2026 21:33:01 -0800
Message-ID: <20261207053305.1619757-8-mohsin.bashr@gmail.com>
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

With more than one rule installed, the device has to keep the policers
apart, share them when asked to, and apply them in priority order. Add
police_independent, police_shared_action and police_priority to verify each
of these.

The two flows run at the same time, so that each policer is busy while the
other one is. The second flow starts slightly later, so with a shared
action the sum reads a few percent high, within the 10% tolerance. A shared
policer does not guarantee a fair share, so each flow offers 80% of the
police rate. One flow alone stays below the 10% tolerance, while the two
together still exceed the rate. A device that rejects shared or overlapping
rules is skipped.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 107 +++++++++++++++++-
 1 file changed, 105 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index c1ec94af638c..c48cb2b69574 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -14,7 +14,7 @@ from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
 from lib.py import cmd, defer, ethtool, ip, tc
-from lib.py import rand_port
+from lib.py import rand_port, rand_ports
 
 
 RATE_MBIT = 100
@@ -369,6 +369,106 @@ def police_params(cfg, action, expect):
     raise KsftSkipEx(f"Not offloaded: {reason}")
 
 
+def _iperf3_flows(cfg, dsts, bw_mbit):
+    runners = [Iperf3Runner(cfg, port=port, server_ip=dst)
+               for dst, port in zip(dsts, rand_ports(len(dsts)))]
+    servers, clients = [], []
+    try:
+        for runner in runners:
+            servers.append(runner.start_server(json=True))
+        for runner in runners:
+            clients.append(runner.start_client(background=True,
+                                               duration=MEASURE_SEC, omit=1,
+                                               udp_mbit=_payload_mbit(bw_mbit),
+                                               length=UDP_PAYLOAD))
+        for proc in clients:
+            proc.process(terminate=False, timeout=MEASURE_SEC + 15)
+        for proc in servers:
+            proc.process(terminate=False, fail=False, timeout=5)
+    except CmdExitFailure as ex:
+        out = f"{ex.cmd.stderr} {ex.cmd.stdout}"
+        raise KsftFailEx(f"iperf3 failed: {out}") from ex
+    finally:
+        for proc in clients + servers:
+            if proc.ret is None:
+                proc.process(terminate=True, fail=False, timeout=5)
+    return [_rx_mbit(server.stdout) for server in servers]
+
+
+def police_independent(cfg):
+    """
+    Check that two rules with their own police actions each enforce their
+    own rate.
+    """
+    _setup_clsact(cfg)
+    rule1, dst1 = _dst_ip_rule(cfg)
+    rule2, dst2 = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule1, _police(RATE_MBIT // 4), pref=10)
+    _add_filter(cfg, rule2, _police(RATE_MBIT // 2), pref=11)
+
+    got1, got2 = _iperf3_flows(cfg, [dst1, dst2], OFFERED_MBIT // 2)
+    _check_rate(got1, RATE_MBIT // 4, "first filter")
+    _check_rate(got2, RATE_MBIT // 2, "second filter")
+
+
+def _skip_rejected(cfg, err, pref, what):
+    if _filter_info(cfg, pref) is not None:
+        raise KsftFailEx(f"Rejected {what} left behind")
+    ksft_pr(err)
+    raise KsftSkipEx(f"{what} not offloaded")
+
+
+def police_shared_action(cfg):
+    """
+    Check that two rules sharing a police action index are limited together
+    to a single rate. The policer does not guarantee a fair share, so each
+    flow offers less than the rate, which is then only reached if both
+    rules use the policer.
+    """
+    _setup_clsact(cfg)
+    rule1, dst1 = _dst_ip_rule(cfg)
+    rule2, dst2 = _dst_ip_rule(cfg)
+    index = 1
+    while not cmd(f"tc actions get action police index {index}",
+                  fail=False).ret:
+        index += 1
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule1, _police(RATE_MBIT, extra=f"index {index}"),
+                pref=10)
+    added, err = _try_filter(cfg, rule2, f"action police index {index}",
+                             pref=11)
+    if not added:
+        _skip_rejected(cfg, err, 11, "Shared police action")
+
+    total = sum(_iperf3_flows(cfg, [dst1, dst2], RATE_MBIT * 4 // 5))
+    _check_rate(total, RATE_MBIT, "aggregate of shared action")
+
+
+@ksft_variants([
+    KsftNamedVariant("slow_first", 10, 20, RATE_MBIT // 2),
+    KsftNamedVariant("fast_first", 20, 10, RATE_MBIT),
+])
+def police_priority(cfg, slow_pref, fast_pref, expect):
+    """
+    Check that of two rules with the same match, the one with the lower
+    priority value decides, whichever of them is installed first.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+
+    _add_filter(cfg, rule, _police(RATE_MBIT // 2), pref=slow_pref)
+    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=fast_pref)
+    if not added:
+        _skip_rejected(cfg, err, fast_pref, "Second rule with the same match")
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, expect, "rule with the lower pref")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -379,7 +479,10 @@ def main() -> None:
                   police_rate,
                   police_isolation,
                   police_dst_prefix,
-                  police_params],
+                  police_params,
+                  police_independent,
+                  police_shared_action,
+                  police_priority],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

