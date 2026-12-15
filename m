Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378120;
	b=UTaJNlwNSFgoe3EfNU3kFEjJGgWxfQnnXsAr9pf4aDOUEEfLUYm7FSgpCJbU6miGZQZ/
	 PKNZt4O4SN4PWVKV4eVfF5ApZwbd84/hcBpJ/Pd23gWFdNeSRq/dC//53Kj4sU5rBXBQ5
	 0WZtTAtM1moAu88DcSutmUj/5P04pMZ7Dh59cv+mhBbq2a8pzV13vXTBNF9SseCzLlkjt
	 RD9a8fubPO7WquYb+pftOG0bQbsXOUeJwNZcUeoEjbDGnK1Pg+u1LOobscPivXX1NqBBq
	 zO3Uw+VFuXDsSCZECfeI0CjsPnL6qMVPuwHPZn8i33fBLiQYU2xq1BD8QOZlNRgxUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
	b=zybQuukVEZ5iCrW4ABg2sMl0OEmYnorUe28Fpg6E9045EGBYexCOEOzwUk/IsDZKrG5h
	 vTgY5M8C1QYh0CDGbAbXf7dhQWtlW5dP6b5GBaTVwl+hdbIjhSGJiUD6QdmnYjygh+lX/
	 JynQLE2rEmjI7QLEE6Hj0q8z7s1hC/tVcxSCew/BaQ1sP5am5G9915BbbMERgI5ULvFIn
	 uoS4hmCe6qi0thvn8pFos3EEAZj2CcqYOM9vfmy6CjIrOM+BcFFlTKjgraGL2LX30uPUR
	 BLKkRGtkgjXouE+U+HJVXAbV/mKMHFpSFRATpXzPreyu01SWSPTl2nO3XVEI16tAwNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9d7+qj8;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50905606A699
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50905606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9d7+qj8
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5364d86f7f0so14601961cf.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378119; x=1797982919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
        b=G9d7+qj8nQW58nJT+qXttJZREBZbaisUkQ7XesTWxy9hRcbSJT4btuBwvPGV/tnW4y
         M98/tcW2gOlyriXgwhV1+Wd5amFeEPb34msI4J18sE27ZhHixf5e5xfnAnSHxm5JYs6z
         SQ0ttEyN3pjYa4bEVThxyOk5891lmbKy6cY8HV/T0KGlfLGhbS8u7SqVbWmVlQpTVl0h
         NDJSW05qNoR+tyCdA/sgux4Circ0/27J7gZrBMYY1PYGxqil6+Fwt1avSX17f5tYhwla
         YTbj1AaWsJf/OvmFes5fC4pOBMcVoKP8/e2A4SqHTjtP7Z1GTQQhZcsDKmJeRQDVw/1t
         px0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378119; x=1797982919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
        b=SfoutT6tHDC0z2JqtfbvJyD41U0M7oFreNwCYTVlsxNHRPGyuDhRxRW0eEhuiqEvqj
         opMOzesnIso3IDggfeJvheLMqXpJc+d4iqudj5XIaciBoE1L4NRJriYuuuvrzxySkrXR
         UZQsUMUhhnk3c22e82HBVETb+mjmxRlVtrglpzxNZCogOORmLX78NCZzmOLMPa88EAKY
         3+zPhvuZestAXi5AH10Q8Kx0r8aQrRYafPWk5LXT3D3fUEk+ymoZFETJZPVExOyTd29z
         jD2pNJoYoJd2mkDPRU+G/fnlWcHa77e4ULLkFPSZWCVNtHlBl9F+ZwWo33I13UPf/yht
         NWNw==
X-Forwarded-Encrypted: i=1; AL+hErEPYlVGjT/24FdoT+lZGSh1OvTk0SSZJQkfVREJvsDZL0M+uQSCZgqHD82c77pKlIitkBDxMqp928hrggJKYPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkJ5G3L5vIEfIuai01+d/mrRASpK98T5sQghVDGn1YmKORUiSk
	MiFc7Tm9k3aKMdAh+0wS1B4vW+JlMnl089uHc+j64np2DaB4x+PebuWl
X-Gm-Gg: AZFdTZfuLDitbNTMkdzETuBd9+Duf6B9EzK2SoonknKrHIcxuGHJ5uQQrrAks+Wbcg7
	s0do6cSCC1FkZuNZSPSZPRAlT1Y71lmHKD3m4SJcfJvTDFlj/hpGKogIIJzgWV7twqkhhVmMFfF
	co1MEEGuKFnhPSrp3qvPJbWtSDtLTECd3oGELTeBxVWmmbes92cE+WY0x/sFXWC8kW2z9h2VhLb
	EF3ZvHVvCz9oEM3LAWZwmkADMBf3wFvmBO69asHR71lRMS1OBHxBELsVMAjx6U+bySDoCoJrmE0
	cCxqIzC35ht4FwgrC93nDYsYQ6skKdepAVnXk8RpkEuD9qaoUTsqtvsquarg3y8lPGe0vKQgNCF
	BD3f10200BIz/s2ATgPb11e6rnpyaCvtRpuiWrTqyE6+Q7d9sDzeXP+sAKpq5pvTUdTppapsq3A
	1MDAyO5Q/07OUMfa+/r/SBmv6vVfKrOogC/uiq9QxaUr4zUgq14CpEgJT0pO1k5mYzUAKqAxX+9
	Dh5U1ZSh7e6QBSjsb4MVRWrrsClLBcaCiXMpFZrCHEtVnqzrU991Tn5979xjPftoP7Gw9mU859L
	UFqZBwo1rz/h02fvCUNU3wcXkNg=
X-Received: by 2002:a05:620a:4403:b0:94a:7baf:a2cb with SMTP id af79cd13be357-94d47c01768mr152969085a.80.1797378119389;
        Tue, 15 Dec 2026 15:41:59 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:33::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm60961285a.2.2026.12.15.15.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:58 -0800 (PST)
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
Subject: [PATCH net-next v3 10/11] selftests: drv-net: tc_flower_police: Test policing with ntuple steering
Date: Tue, 15 Dec 2026 15:41:35 -0800
Message-ID: <20261215234136.574254-11-mohsin.bashr@gmail.com>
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

An ntuple rule and a policer can match the same flow, and a device may
implement both with a single classifier lookup. Add police_with_ntuple to
verify that, in either install order, the flow is rate limited and lands on
the ntuple queue. A device without ntuple filters, or one that rejects the
policer next to the ntuple rule, is reported as an expected failure. A
device that rejects the ntuple rule must still police the flow. A rejected
policer must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 118 +++++++++++++++++-
 1 file changed, 117 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index be4f1e204870..d41b2f7e4a14 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -11,7 +11,7 @@ from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
 from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
-from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
+from lib.py import Iperf3Runner, NetDrvEpEnv, NetdevFamily, EthtoolFamily
 from lib.py import set_ethtool_feat
 from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
 from lib.py import rand_ports, wait_file
@@ -570,6 +570,120 @@ def police_ring_size(cfg):
     _check_rate(got, RATE_MBIT, "after ring resize")
 
 
+def _set_rss_indir(cfg, ehdr, indir):
+    try:
+        cfg.ethnl.rss_set(ehdr | {"indir": indir})
+    except NlError as ex:
+        raise KsftXfailEx("Cannot change the RSS indirection table") from ex
+    defer(cfg.ethnl.rss_set, ehdr | {"indir": None})
+
+
+def _require_ntuple(cfg):
+    feats = ethtool(f"-k {cfg.ifname}", json=True)[0]
+    try:
+        set_ethtool_feat(cfg.ifname, feats, {"ntuple-filters": True})
+    except CmdExitFailure as ex:
+        raise KsftXfailEx("Cannot turn ntuple-filters on") from ex
+
+
+def _require_channels(cfg, ehdr, need):
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftXfailEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt >= need:
+        return cnt
+    if channels.get("combined-max", 0) < need:
+        raise KsftXfailEx(f"Need {need} combined channels")
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": need})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot set {need} combined channels") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    return need
+
+
+def _rx_queue_pkts(cfg):
+    cfg.wait_hw_stats_settle()
+    try:
+        stats = cfg.netdevnl.qstats_get({"ifindex": cfg.ifindex,
+                                         "scope": ["queue"]}, dump=True)
+    except NlError as ex:
+        raise KsftXfailEx("Device does not report queue stats") from ex
+    pkts = {s["queue-id"]: s["rx-packets"] for s in stats
+            if s["queue-type"] == "rx" and "rx-packets" in s}
+    if not pkts:
+        raise KsftXfailEx("Device does not report RX packets per queue")
+    return pkts
+
+
+def _expected_pkts(mbit):
+    # The client sends for -t plus the -O second
+    return mbit * 1e6 * (MEASURE_SEC + 1) / 8 / IP6_PKT_LEN
+
+
+def _add_ntuple(cfg, flow):
+    res = cmd(f"ethtool -N {cfg.ifname} {flow}", fail=False)
+    if res.ret:
+        ksft_pr(res.stderr.strip())
+        raise KsftXfailEx("ntuple rule rejected")
+    defer(ethtool, f"-N {cfg.ifname} delete {int(res.stdout.split()[-1])}")
+
+
+@ksft_variants([
+    KsftNamedVariant("ntuple_first", True),
+    KsftNamedVariant("police_first", False),
+])
+def police_with_ntuple(cfg, ntuple_first):
+    """
+    Check that an ntuple rule and a police rule for the same flow both take
+    effect, whichever is installed first: the flow is policed and lands on
+    the ntuple queue.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    queue = _require_channels(cfg, ehdr, 2) - 1
+    _set_rss_indir(cfg, ehdr, [0])
+
+    _check_baseline_rate(cfg)
+    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
+    if ntuple_first:
+        _add_ntuple(cfg, flow)
+        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        if not added:
+            _xfail_rejected(cfg, err, 10, "Policer next to the ntuple rule")
+    else:
+        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        try:
+            _add_ntuple(cfg, flow)
+        except KsftXfailEx:
+            # Rejecting the ntuple rule must not break the policer
+            got = _iperf3(cfg, dst, OFFERED_MBIT)
+            if _check_rate(got, RATE_MBIT, "policer after ntuple rejection"):
+                raise
+            return
+
+    before = _rx_queue_pkts(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    after = _rx_queue_pkts(cfg)
+    _check_rate(got, RATE_MBIT, "ntuple steered flow")
+
+    delta = {q: after[q] - before.get(q, 0) for q in after}
+    ksft_ge(delta.get(queue, 0), _expected_pkts(got) * 0.9,
+            f"Policed flow not on ntuple queue {queue}: {delta}")
+    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
+    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -634,6 +748,7 @@ def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
         cfg.ethnl = EthtoolFamily()
+        cfg.netdevnl = NetdevFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -648,6 +763,7 @@ def main() -> None:
                   police_delete,
                   police_channels,
                   police_ring_size,
+                  police_with_ntuple,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

