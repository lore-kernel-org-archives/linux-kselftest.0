Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378114;
	b=tOO+hie438vpd78FqL3TapdUqo0x8VAtC3wypya3e6DfN5OzRqNoGUCMeoQ+EKJKpP+p
	 uSUpmvifYWbsx5h06gEWv5Py+3ZZdIs59vRNBv2ErYQxZzxcwdNB2nrH+o/hR41xR965x
	 YjvWMHMP5HLhLXInBrjO4HpZyj8XgwFcvDZymFXos2345Eplj/xFuKTEuE6+90mCy/ZLh
	 Khs+AyOO1A7k8TgK5Otv4cp8gHHTkMeRHYOTYtNKmHOKou5zYJF9bI0RYRILvPfvKuQpF
	 YaYnw85H34XwP5d6Xo1uWHvivvo5DSz6JFgpA9bqAubTPB45Rc3+xIeNJmhgomy9Kiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhlRkH7HCVqahaH55e7jZ87jnqkekIOKw7jLLUF5I5Q=;
	b=GqMl39kFLh+WBSp3uVqWs/mDsAwWdSq3gq1A5WkduL/5mKk/x038D5CTOGyHE+fEc7W7
	 e55/QsPPH52h+VyzeX4SqqLFnA6b9pp5uQnEzQTZ+VBG11PHDMO+HIJChV7rpfJxSzpqO
	 0xR5mY1ykZ7mQmRfeUaiS99ilAoUQaFwj59DaXvghzaewnIog7PbkjchrjRoJPkiKUxCl
	 K06W8kUsVu2L+jSNX36BSmwqcMw5p/dsGJ86VQpa9sJQKe1hz2SKF4sPciwN3ktr3/2hm
	 QU2lUh4M07o3rTs7jCFTIZFRd1qFc0uNjSm6u7M6sZSCqd09RUu+MU4UiYLPHi7gIJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+b9lPDK;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2212606A332
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2212606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+b9lPDK
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560211b9935so13195471cf.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378112; x=1797982912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhlRkH7HCVqahaH55e7jZ87jnqkekIOKw7jLLUF5I5Q=;
        b=T+b9lPDKro/hjqltIMNiNIEIcmojvixuXkPOz2oB87fOk4LO9SICWDISU46Wf4t2np
         gvJqrndESTVocK0CJ9fsSzmuxarFVItvgJA1anlcnOazr4/mYcsVJ+qYPKwoDSm+0zQo
         7Pa9SZW/bNEg5536hUKvWdBWgu0EsxZK/Y10f02xx7aD6dXpo72vJWiJ359X+2uFYip3
         YLyfo/zB7A9gkkBnJr8hVX/NpbLYxe51216E1GskkMMKwgwP1rDw+lxfRUvlA40Auzpc
         YQ+aGXAqmrr7mHExZ9PEIN97SW0Zd69KXSM3RTDA6VM72yJs8rRqwSLCVymGm4tuxI1S
         co1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378112; x=1797982912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhlRkH7HCVqahaH55e7jZ87jnqkekIOKw7jLLUF5I5Q=;
        b=khAMc4so45iR+BM1RCSb+ELnrAeePnA5NR9fBwLzLuEXsAPMp/uMJ5J59dzopp+GeK
         7CvaPRLNMA/ZXunMYkML7y+9r3kmbEEE8S0QcL3sF/DXc1We3M1Tv6d+3aP6v8O+MCUV
         WOEyDw7LtSYU+4m6eF57DwOlA5XuLTL+Pg++FoLUisdJMoSdg8A4GSapnScRfN3kNkzs
         xDhr6KAQXK2vJlpi52uQ2svMfsUvxJbSy+ajhqJDOBJEuW+rVseInoHEjbyy7GTJriR4
         hTYirUtGjrQaZ/ks9KjWgIJwT536VjQApEHp17vhI3WCANlLnOX4Yni0w8d8LXfG4pE5
         gVDA==
X-Forwarded-Encrypted: i=1; AL+hErGvnuIjpR7dPldwaywiwEGwz3W/0c9xVLolCC6KyvfVyXbvoyjflS0tmt2Hzdc+8XkRcNHcn4Rbgb/wm31sWq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk3V82W92jPuwn4ZjPlWkDXDMPnTJU841bNxypp9yKpPBD25Kz
	rnz/y6hRl/GkyC6OL405bA96f21XSSwK1Fq3XcrjkFOArXEQRkWm1DpN
X-Gm-Gg: AZFdTZf1FCc5vD4gZu3jwSLidebbxqYHKdVsRcad0hOPeCvsUxjF7O7oK6MbHgYTGpB
	HhvA09c2GD2mRcgHWfWYtKXmht5ao7YLnsMIAsOUTZ3iC8JTesXBxwH7tGAMnHkIssC7OIaFvAs
	+DdmxizPZP622apZQQQ0CobFDo2YNrqWKcarDhTcYKZOh4zkCUc1ZhuuQmHLn0mQMCm0Q7EfBAc
	RwDi0o/fosL1tL9VQx5rr7sUG9XKAKpR68EVvt2BROBd9R+3Y3kwIQtMRl0KZQtGsjY9k6JNk23
	uGvg0zwzdiEcwyYY4OqvhfTVqmgY3gLT1ck4jUVhclYwx1cSxuRKmiJ/wIpJfbFzDv8TBNQPOFC
	8K0LUARZStUgtVPj8sKxKKIvLZmK6W+ZJaiNYu6sfBFmUd/5R3BAMmCP7hN8Srp2YLeQB5umFFa
	0wfQbGmiCuRFjYb/cXRelM0dxVkFEbHMUV8NpnE7zrSaFFg8zdPAUyqZqOCQFraAtILMgKeqbhH
	d8mSjKEot7Oha0LNPlRgm111gy4azzwA2yrut1h9O5FqMohwT/AAqPHteWNS80q9nalyVd4fxhM
	RtzV5Tc+YOKvG3FilTUwl7OR46g=
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr18478401cf.28.1797378112557;
        Tue, 15 Dec 2026 15:41:52 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:38::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm6178771cf.10.2026.12.15.15.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:51 -0800 (PST)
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
Subject: [PATCH net-next v3 07/11] selftests: drv-net: tc_flower_police: Test multiple policers
Date: Tue, 15 Dec 2026 15:41:32 -0800
Message-ID: <20261215234136.574254-8-mohsin.bashr@gmail.com>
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
rules is reported as an expected failure.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 99 ++++++++++++++++++-
 1 file changed, 98 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 95f99bf0e199..0940a25c29f3 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -14,6 +14,7 @@ from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
 from lib.py import cmd, defer, ethtool, ip, tc
+from lib.py import rand_ports
 
 
 RATE_MBIT = 100
@@ -381,6 +382,99 @@ def police_params(cfg, action, expect):
     _check_rate(got, expect, "policed flow")
 
 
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
+        _xfail_rejected(cfg, err, 11, "Shared police action")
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
+        _xfail_rejected(cfg, err, fast_pref, "Second rule with the same match")
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, expect, "rule with the lower pref")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -391,7 +485,10 @@ def main() -> None:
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

