Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412124;
	b=eQR6c7ijMC+APT7k4cMPY1eIRD8lZ8Mm/hSrl61sl8cvYe1iAzOHmYbYo+GosJvdbVw1
	 KZEpWmuidLR37WAKpf9MCdkOxRnvDPRrrUcZEOWqC/eqFowAnvxNujBBGKfPUMPrpU02D
	 6qbPUhSCzuRoMFZHl/2nA/lYjYPsVmfUwPFWvvEhMn+TWU24QHRH1nEITfqZSMdqsgeN5
	 9rflju8ww/S99qJz3gtrLd6GOpdnlKV1qe2zJf6lH8oxbyDwG6ifJxYwHXShNjuG3yKOZ
	 pGPLLfEF0saBfNJbxlhjMmDp/V3/GMggbx1CifbHh/KPntEV2Hi5s6M1B50nt7wR5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412124;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=swfUjHwbXlEKutQldg5trp9YAswX1GCzlzf2q3IJ3nU=;
	b=HVEyfm+4Wex2wpFH2SVFtvc5nG1CBiWaTAb3or60VEnRCb+YRLvm1OR455A8U8kdWlw5
	 alyRCImFH1vSUEisTnRcDeDGprnaWKmdo7MvLzQ+b6Bg+En8/sNXiwtG7ww/gogbiNWeO
	 zqtWhRcFPYztUZpT/UUA9UMob89jEInfZM8vJRO04w/sUxh8DdP5K2UH6XO1FLYqXcCdp
	 tSkZ4kCdRTmVXUKgWCV1uwFOjzwhzZE9rMS3Ez0cZe9BiNaMlLLtxdghMO0sZwoJ2lohZ
	 3qwnyVon6MmsScR9zmqNenaMfBx82LCCE7gmvuxtx0yFC1ZSceYBd3O/PwOY48nfXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pE14bi15;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D284606A31F;
	Wed, 16 Dec 2026 09:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D284606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pE14bi15
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 62C724E419DF;
	Wed, 16 Dec 2026 09:08:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 354C960887;
	Wed, 16 Dec 2026 09:08:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A37DB103C1E8C;
	Wed, 16 Dec 2026 10:08:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797412119; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=swfUjHwbXlEKutQldg5trp9YAswX1GCzlzf2q3IJ3nU=;
	b=pE14bi15vM3Nx5gpSJkXCpfmg/iv64GyWbW9py6+9Q2LLSeYgWLAqLjXkSwhTFC2ar8YgE
	OjnaR4oVEVfT4q9HKrjTV9iTMa3782seIvl+87NuwtGUW+xafnlyj60fMWVKdqDfXgPfzG
	o0m4E5rutotIxCGSXdNLyXedc+zL9DpHyb9BnV77QW3zEiHk/FzSr/Nzp4d/raR+q2IFVg
	h1q3PmvztAnvqXWak7hvE/c4GLlkHES4ut2BHQVCsYFZrha6s1tb3mBTyhAg80tzT/ICGq
	YX8pF4n6IpuHBFQ8ScjM70bHVz5lqfJfxdYqPJ2yZCKRCrYmxKj6Za5y4oOY0w==
From: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Breno Leitao <leitao@debian.org>,
	matttbe@kernel.org
Cc: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>,
	thomas.petazzoni@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH RESEND net v2] selftests: drv-net: pause: ensure the link partner sees the link when probed
Date: Wed, 16 Dec 2026 10:08:27 +0100
Message-ID: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

When probing for the kselftest remote in the Pause test, we try to
detect if it is directly connected to the DUT, or if it's reached
through switches.

For that, we trigger a renegotiation on the DUT, and check if the link
flaps on the remote end. The current implementation may hit a race
condition if the link flap happens so fast that we don't see it when
checking on the remote.

Let's rework the logic by measuring the number of link state changes on
the remote, then triggering the renegotiation, then re-checking on the
remote if the link change counter has changed, or changes within the
timeout window.

While at it, do a small refactor to store the "get the link change
counter" command into at dedicated variable that we re-use afterwards.

This has been found while running the stmmac kernel selftest suite
between an imx8mp + ksz9131 PHY and a Intel i350-T4 card, the
renegotiation happened too fast to reliably see it on the intel card
side.

Fixes: 8f897f26ef34 ("selftests: drv-net: pause: Validate the pause autonegotiation with a partner")
Signed-off-by: Maxime Chevallier (Netdev Foundation) <maxime.chevallier@bootlin.com>
---
Sorry for the resend, it seems this one has been lost in the
flood, it's required to get the pause tests to pass and for
the EEE series too.

 tools/testing/selftests/drivers/net/hw/pause.py | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/pause.py b/tools/testing/selftests/drivers/net/hw/pause.py
index a18d3d7f2653..4f7b1652ba10 100755
--- a/tools/testing/selftests/drivers/net/hw/pause.py
+++ b/tools/testing/selftests/drivers/net/hw/pause.py
@@ -8,6 +8,7 @@ Driver-related behavior tests for Pause-based Flow Control.
 import errno
 import json
 import os
+import time
 
 from lib.py import KsftFailEx, KsftNamedVariant, KsftSkipEx
 from lib.py import NetDrvEpEnv
@@ -99,8 +100,8 @@ def controllable_lp(cfg):
     if controllable is not None:
         return controllable
 
-    before = int(cmd(f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes",
-                     host=cfg.remote).stdout)
+    carrier_changes_cmd = f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes"
+    before = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
 
     ret, _ = ethtool_ret(f"-r {cfg.ifname}", is_get=False)
     if ret != 0:
@@ -108,8 +109,14 @@ def controllable_lp(cfg):
 
     wait_for_aneg(cfg, link_drop=True)
 
-    cfg.lp_controllable = int(cmd(f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes",
-                                  host=cfg.remote).stdout) > before
+    link_changed = False
+    end = time.monotonic() + 5
+    while not link_changed and time.monotonic() < end:
+        time.sleep(0.1)
+        after = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
+        link_changed = after > before
+
+    cfg.lp_controllable = link_changed
     return cfg.lp_controllable
 
 def require_controllable_lp(cfg):
-- 
2.56.1

