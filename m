Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342744;
	b=VX+htbqHTWYktk25u9LPGKoxETeDMBshtY0Opl44vGFyCvkKQ6Bsxa/xGhTde/n5DZgK
	 754tu+V63hiLNjULz2Eok3cBN+vd+FxN3ANXVypzUFdJdI31oMHgaf5NMwbdqF6r6vuHM
	 lXfUHjDcAUrFLVQcTNmRBkhYLinJGXt2NGlho+/USAz9o8CSn2qCIGEOzHSTuIGqmlsRf
	 7E9mN82Jz2LiRhcrOhagXEQj6GIF7fphtnQsqofcUGUpC0knJWa7VTEzCouSknCVVlxAF
	 eMiQ3eqp+RavfImgDK8NDCktLIN3rmahgI52pZdNUds4RX7J+HwJqxY6EB8imBt1/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPPXLFO+yqw0jILTlXZDRtxUahG5zq0+Dg+2/1ZfRfs=;
	b=D7CilEL3XcVoTugWGO0fvrtfWiIOLgNQgvh53Y1yoa8/tFIW0jLXQ+Y2kdXI2PH1JUyB
	 8CO8sqZ3LeUiF105EHXZC4qLQFT8Y+fOoq1yF2lVJJMFXi9aQ5Qow+YI17g/f8DKQ8Nov
	 VmYCauJQqWIGDrSo2JP9I+L4KTTE0TaKtCoIUus2HuRYPvYpqpXIFB21MeBLnPf69trnA
	 VPblquiL45y5QHc12IthByWz25A6hx1LKAoPO/vmEHKNRqqHpifBJGz1FC4OlMEjPk1GE
	 1xld2quSQW2w3sye42PIeu2S3CEojwyfq7MmA4a+avrmRMLOvQt3HElgO6fFL7RcveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QO85cieT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4321E606A33A
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 00:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4321E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QO85cieT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so2156405e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 16:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342742; x=1796947542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPPXLFO+yqw0jILTlXZDRtxUahG5zq0+Dg+2/1ZfRfs=;
        b=QO85cieTfv3tv7xwrev/2sNtgC2sCuhIE/Slqzqfw5Ba1nHjwYhWWVEyUbfaQZKCxt
         1F7Mz7xpT9lIX8MvpQ3h/M9PMwvXCLMTZmDpWqr/eKeUctPEonpLn6EIOuaxFKiObuXo
         vVNNT/Nmxa5kXe5xaXzotb01Sg0P7+EzKElE+GE99J4vbYChNVpam8d+58RKLNJRY4Ig
         d9gT9X+eF+3DRDhAijXAiT9603LOaUIEVk4AV5iLO0NTrzc+egX6w1Ez2n3YuzmrdvAo
         nFezCv72AquoJgBQ3PfPeJ6681t2hrsu5FsMXFZ0swAcO1O0sTNN40i74ekk43LWx/Vw
         ioEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342742; x=1796947542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPPXLFO+yqw0jILTlXZDRtxUahG5zq0+Dg+2/1ZfRfs=;
        b=edud9skR19xLhwBITest60ANPf0EhocAZahxXCwc4rquChPysqkdh2CCCoKGKdBkfD
         OFAA3bPC581/eGNIHhJb1TGIzGwFdJOmXltI7fbCgCD9vIfglcfXXa3c3Z8WrhDziqJ4
         SlcwVtb05cavCtjdHdRHgKQOmhhsm+vDwgVLyBhZ4R4/APDOU/TqJwqmLN/HKqJiyUFW
         Fx9hHXxYRPbH6WJLMGiUab+6dPqCoIqa//SQlYictRcoxy7aKrEc6D6Y1F2Yp+sEyQo7
         q3GsSFOGqKpLKBSJ4sD19yFeRQ5np2r90dKxDQ+gu7dMUbRsMCVgs704fUe6kNczu6dy
         GIvQ==
X-Forwarded-Encrypted: i=1; AL+hErHAV2C1Unz82eR1DLbtHt7YIbQ34eDuT2LvLZt2BWrQ2p70KYjLPQYaMxImWjsp5IvtUB23JNZJU5bJG+WyBA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EmoteZMNRKPWXBODa/5XLcLe3zqit4pZTB4jQ2eHRL4mlTfpS
	9B9hOyDJw2osiSpb7JNLtp/F/Jwxn1ibcwWsuIyGiq8HYUf1wA7TNtn/1I/nnUKV
X-Gm-Gg: AZFdTZerIrlqWolZqEuwbkD46dutZl/+cpCM56x5S68uybXRtkCDAwXSnzqIC7/vwPZ
	Voxb3XBwLWZ4x/zKdCaFXV/K+vpjSXe3gyYaMxMS6kNe9fJHDohGiG0V05NVG460Z22Ui2x1x57
	tHmGXGoCsnNN46EA72oBNNG9MFa5txMMNBmYeW3m6TWntvbTgQCyV/PtaKoHHMyenU3M4wn+9TH
	AnY/zo5WDbNp9aps3EXgZrWD/a8l2dKmpDyTJS5PSmVAy7f8t3AHt/qo800xE/KtLV7tDQS7ueA
	I0s/qshwXv9pYBoS3uuaqnsTfiTYaYtXN6VXmodIBeTnrJTlJQ07fN/p5YCPabWGc/WfqlgM0PW
	WAPdnSZ7wnrRUboxMYPsbgJ81vFZ2f5xEH+eq+QL2vwZIGPAhLu1i66mb9XTC9dchCiWjxaYhCO
	b/SmWPMhr2E6+cnm9cXJJFDTRoMG5gsF5qwW8lAlslNJgH+5QUnQz/4R0w8cez36rTRZHkbe7VI
	ZLdOH9E/OEqC6WFg+VLLqGMzMBsTfty1gVk7Zs4uA3liYcITAxkD7PSVPzEBB4aARpoOM8ask5y
	Firo5EYCukTBktqwt4mkAb7TrcwhtU5KhtsZwMGgaKzfFg8VGw==
X-Received: by 2002:a05:600c:c4a8:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbeb897287mr4950365e9.10.1796342742241;
        Thu, 03 Dec 2026 16:05:42 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:44::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm1872911f8f.54.2026.12.03.16.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:40 -0800 (PST)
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
Subject: [PATCH net-next 07/11] selftests: drv-net: tc_flower_police: Test multiple policers
Date: Thu,  3 Dec 2026 16:05:17 -0800
Message-ID: <20261204000521.3396802-8-mohsin.bashr@gmail.com>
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

With more than one rule installed, the device has to keep the policers
apart, share them when asked to, and apply them in priority order. Add
police_independent, police_shared_action and police_priority to verify
each of these.

The two flows run at the same time, so that each policer is busy while
the other one is. The second flow starts slightly later, so with a
shared action the sum reads a few percent high, within the 10%
tolerance. A device that rejects shared or overlapping rules is skipped.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 110 +++++++++++++++++-
 1 file changed, 108 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 66d32f6e13f7..bca1e324e69a 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -5,6 +5,7 @@
 import ipaddress
 import json
 import random
+import subprocess
 import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
@@ -14,7 +15,7 @@ from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
 from lib.py import cmd, defer, ethtool, ip, tc
-from lib.py import rand_port
+from lib.py import rand_port, rand_ports
 
 
 RATE_MBIT = 100
@@ -377,6 +378,108 @@ def police_params(cfg, action, expect):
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
+                try:
+                    proc.process(terminate=True, fail=False, timeout=5)
+                except subprocess.TimeoutExpired:
+                    proc.proc.kill()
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
+    to a single rate.
+    """
+    _setup_clsact(cfg)
+    rule1, dst1 = _dst_ip_rule(cfg)
+    rule2, dst2 = _dst_ip_rule(cfg)
+    while True:
+        index = random.randint(1000, 60000)
+        if cmd(f"tc actions get action police index {index}",
+               fail=False).ret:
+            break
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule1, _police(RATE_MBIT, extra=f"index {index}"),
+                pref=10)
+    added, err = _try_filter(cfg, rule2, f"action police index {index}",
+                             pref=11)
+    if not added:
+        _skip_rejected(cfg, err, 11, "Shared police action")
+
+    total = sum(_iperf3_flows(cfg, [dst1, dst2], OFFERED_MBIT // 2))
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
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -387,7 +490,10 @@ def main() -> None:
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

