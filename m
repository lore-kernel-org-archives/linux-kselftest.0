Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378107;
	b=eWA1nAvVu16lVvobHW7SoOr2ytL50tfEWCW7+oG9V0wGJSH8A+aNmKC0ZhcYjLqBgWZV
	 xxKeE65RK8pUW+jnwjtuucoVdRN0DbiZ+Zx1P/PoAer/RhC0RC6NrjA2vZSev1+43vAMT
	 1S4NcECf4A5stw+c0vKm7c0oHrUsA5DVMpyjqiPuu/giWqeTaJnvZIheLiTofgn0Grp8m
	 gkmph/OMU9bxkHi9i0niy/2Gs99lbebAzpz/7oG3ynabGF5z1kVIbZJ9RNotxwDj68lN/
	 tnEijtd8jgLOs5VPuIyNjnPVQUr0YUqu3/DkeGv0uxX4tBp8U0osFpc69K9Puqxlkhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
	b=ijiJp3Y6JsezAI36/Xzr3ZCWhWJ+oRpCIMVDU7LMDBuADyzgJWAkRBulh9Gt826IszIs
	 mJNySi4muXu2YoZXgvTam6q8LpnqX2Fj4si9EhBxR5FNaHbwYd3DvT83JOMJJVRbzE77m
	 afhVt3h//xEbIY2PZZTiQ02BGROYzWyOpWkEzXGxvyz4kMXx10Vj0gLOa5WAKFQJWx18y
	 VhM/d9LuuLwZa6D3uJDhbIBmjEzDWPQVnj+ZwN6NjtIz5FfiBdH4E9QW7a+O7ZpDm0Cu6
	 PeIFz2n8fVM1YrgVr4jy4tTw5L18S/+gLWjUx3vsZqMgj1TSqs23slYRGxrbMHP8kYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVgmSka9;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B50606A33D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B50606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVgmSka9
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9215934a14cso12034926d6.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378105; x=1797982905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
        b=RVgmSka950YkEGQ6mCUg6sCSccOvSUo3TPaxjivK4h2Jo6/S04oMOYUpnA5cb6z6rs
         hibmprgkb8kmTYPABWt/dhjKDbclYNH7rcqvM8iGlTp4+/pBPqBsCIk+mP/aiUALjxfW
         Ov2z58dVjywxOV4yx2EPd063scFUQYtawD0/FnWftiz9bA2FMY0cZcpJCCgZbDLx68cP
         qqMk3HiJQL4wsBhD31Yp4Y6x4cavCkIFKBa77Zbdu1FLlyO08tvQk+R9WEtZOzmTTS0R
         uW3yDH7A6evvmyL++zsvdQ+9U7keAjy+cRf51v+F522klFqbJm/jmI7bmGaddcVZriGv
         JShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378105; x=1797982905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
        b=1ZinImTgFeHHMz5cM9QoTA9/IJUSxKMijgt+ak2RI4OjAywa/y1D86UtmQW8QJHTvg
         mBTjHUa0iIqmyoQU9sxEOtKiSlA3MFKMopliwtZUjZ8qoScbejHMpoGGDHaJBDth8ebP
         QRPVZicw0c1A98tBL8dQn9GxG754ygWcqiIEyFVPxwTshcKdVFTyD88lFpZkPiaAxvUx
         MZDroq3egnzyLmH1O3nrl2LqFeEm+6i/C6HwyaBtCTxtWJdPZMt5Siq5Jsz4OXiePXg9
         RbKWK1reu5MJZ9i4+lJExC7v9H27HKohgucCGLCd69qUINmWA5y3T7/NWzP7nP8I1taX
         8yBw==
X-Forwarded-Encrypted: i=1; AL+hErH4dAanWi76+yqXPWw0UyXZbON1amsOVcJ1JGNdsaCLEVVhwiaNSbRwwd4yHIlantZVmJkL+VHUUiT6na9RDds=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeaCl7rmYlql6i6j+32ukr5Er6JENitpXuv8jFyRMqZbtItFXu
	5RTH01xHyJWg1CCQYiv4Yxih5DaAsfZWSnr96eNcJYyIzZihrOGmrCbT
X-Gm-Gg: AZFdTZdVOSmLfbQ4JluKq9AjItAfhVD5LoH46fH1faPIu0A9iThQA65Pr6fAxDyuEwe
	H5FPbsm0VUPd/7ODDl9tn/QwtDrN1SaAYScmzZuljs533lsrIbIeiAgenBZMn09VHWJDhBmrgnL
	DLC3JnShgrZmYGwrasqbl11iJFZNpy9W711eR6mfJoAQDiBhT6fvirg9icTGEWqocALgZyd6oOa
	h2m2quF2USQjFVuK7J7hUjLXZER63AjPlD4oDbllY9P3SHXC9TkfuKQbEgDd4ocCyNQGFzWVqI4
	YmRV3vgzKK0Ygz4gqzbRnSkDiS4jvV3WC+DslrRnLYIRLhoc2rYf45treyjfKIEgsa1LyGsGKC4
	PdZChsME0NzqGRXbVq+zUJk7QbaKOiY6DKatKMLXxh+0kSLwWpes9GLzHV3WvTg8AF3a8HQiKir
	/DKnyqvEuqJ/gcgaZEZgjdQ+lPODgXD6FcAHGXZ91TN5O1i+F47XccRvthKIVOYYJdGML8spJ44
	r/QGKZA0XzPHV3jlZEqypqOuashikdZJ21sXZviModgnnzv2lmlaOgkGvlxFoOlAj5XzF1ywFg7
	h65942PY1NRw5axTrE8FHNXCCRs=
X-Received: by 2002:a05:6214:240f:b0:921:e1d5:9e51 with SMTP id 6a1803df08f44-92436843562mr12677636d6.55.1797378104953;
        Tue, 15 Dec 2026 15:41:44 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:10::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm5768976d6.40.2026.12.15.15.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:44 -0800 (PST)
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
Subject: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police: Test that rules do not leak
Date: Tue, 15 Dec 2026 15:41:28 -0800
Message-ID: <20261215234136.574254-4-mohsin.bashr@gmail.com>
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

Add police_no_leak to catch drivers that leak resources when rules are
removed. The test fills the device with police rules to find how many it
takes, flushes the rules and fills it again. A leak lowers that number, so
the refill installs fewer rules. The test only catches a leak in the
bottleneck resource, the one that limits how many rules can be installed. A
leak in any other resource is not visible from userspace.

Devices have different limits, so the test adds at most 1025 rules and
skips if the device takes all of them. Each rule uses its own address
from LOCAL_PREFIX_V6, and the test skips if the prefix is too small. Some
devices release a policer only once the kernel has freed the police
action of a deleted rule, so before each fill the test waits up to 5
seconds for those actions to be freed. It skips if they remain before the
first fill and fails if they remain after the flush.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 68 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index fb4fe2ec6901..25839a713170 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -3,7 +3,9 @@
 """Test HW offload of tc-flower rules with a police action on ingress."""
 
 import ipaddress
-from lib.py import ksft_run, ksft_exit
+import tempfile
+import time
+from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import NetDrvEpEnv
@@ -92,10 +94,72 @@ def offload_flags(cfg):
     _check_in_hw(cfg, 11, expect=False)
 
 
+def _count_filters(cfg):
+    data = tc(f"filter show dev {cfg.ifname} ingress", json=True)
+    return sum(1 for entry in data if "options" in entry)
+
+
+def _scale_fill(cfg, count):
+    with tempfile.NamedTemporaryFile("w") as tmp:
+        for i in range(count):
+            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
+                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
+                      f"{_police(100)}\n")
+        tmp.flush()
+        res = cmd(f"tc -batch {tmp.name}", fail=False)
+    if res.ret and "Command failed" not in res.stderr:
+        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
+    if res.ret:
+        ksft_pr(res.stderr.strip())
+    return _count_filters(cfg)
+
+
+def _wait_police_freed():
+    for _ in range(50):
+        if not tc("actions list action police", json=True):
+            return True
+        time.sleep(0.1)
+    return False
+
+
+def police_no_leak(cfg):
+    """
+    Fill the device with police rules, flush them, and check that it then
+    takes exactly as many rules again.
+    """
+    _setup_clsact(cfg)
+
+    # One more than a 1024-entry rule table holds
+    limit = 1025
+    # Each rule uses its own address, starting with the second one
+    if _local_prefix(cfg).num_addresses <= limit:
+        raise KsftSkipEx(f"LOCAL_PREFIX_V6 too small, need {limit + 1} "
+                         "addresses")
+    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
+    if not _wait_police_freed():
+        raise KsftSkipEx("Police actions present before the test")
+    full = _scale_fill(cfg, limit)
+    if not full:
+        raise KsftXfailEx("Rule not offloaded")
+    if full == limit:
+        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
+    ksft_pr(f"Device full after {full} rules")
+
+    tc(f"filter del dev {cfg.ifname} ingress")
+    left = _count_filters(cfg)
+    if left:
+        raise KsftFailEx(f"{left} rules left after the flush")
+    if not _wait_police_freed():
+        raise KsftFailEx("Police actions still present after 5 s")
+    refill = _scale_fill(cfg, full + 1)
+    ksft_eq(refill, full, "Rules taken after the flush")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([offload_flags],
+        ksft_run([offload_flags,
+                  police_no_leak],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

