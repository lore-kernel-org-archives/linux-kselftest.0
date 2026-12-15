Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298530;
	b=hIZDqlXwTIDMfV4ZhOok+mnrOAl+utev/qe5gC/nm9NIxhqKqG+FsP8fp6IlxPe7KLEo
	 2BrTUMoh4aU4ZtIQkF1axuBJPqM+DYIOvpdt9lms5Kt3XtQ1OC4DS9HCiDSjythZWSZWE
	 wFwUT6tIlGzXqYH0mHYLFj2Z8FQkmHmF6Zxkwioly9EkMa0kV7/5xJWZfOD7xbxCalp5T
	 vSD588BVQniWn4JANb6ollDGNtinCriiMIoW2OWpCFCN0H90mVksUmpNWKZeGz5mhem3M
	 ymCJMGxkFo+K5PBBwtWfSj6FTihmxcEyC38cvendGYcfsKYXcBfDpaLp7iU1xZzwfyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=L4HDhx0+YYkJ8qdrh7g1FEqU7PZApD9vCyiSjaR7dkE=;
	b=zDLOwEtrbPNuUDTtAgGkul4ONqbCl1UNPN+zNB6DQuadiynb+ccQCE2AarUgphMrqiCH
	 SU55PoMT/onfhWT/VXwc3oCzy9TssBuGaOlFDRrO+/l6BP4YwdltjjL2Hdd5EGirLAjbg
	 5B30FwrFhmmgLdzUyB9GAzu5wgxlaHG+Jv6Xpb6PLTWXQg3kaz+nRtO7SymDjjO1qE7Lw
	 L+ygLK0uAs9V6PudJbYblOA17oPoWZIVlyEKAoK7HK+U8AuCO0GQ0UPL0wcTW4eqjAKof
	 djJJrm5SVhOA04+/1DyjPkEj6zWBn4AGRX862qe6hupgr67+gQyiZ77VEusBqY3e4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdIsDXzk;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD274606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 01:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD274606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdIsDXzk
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso43621185a.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 17:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797298528; x=1797903328; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4HDhx0+YYkJ8qdrh7g1FEqU7PZApD9vCyiSjaR7dkE=;
        b=JdIsDXzkMxPv6yl1ysLFYdkbkJ6jCCZOBr0RMMfV7okMImGZBgW+E90ko/ZDxXjx6Z
         G0L8JUgtGeXJiChEwLa/OBHsnsrVRopQHO0KZ99cr4bOuay0W2zr/0IQRmxqfUXm6MBP
         5ogGS62unrE8swgGEiyhw4Mf1qmJPzKCegTo0oBCLk1Kf9e3g/OPFwIkyDHIQ8SZr0QI
         J7EOmy7bnk8xo0rOQGgjcM1Vz6cRaGXesOQDhL7ohiweE6f+FLUDnASpG4RFkQczhs7X
         ijYujesj8D0OlzJvMs+Flt8PR5RGvbwmVhPYxeEJuefTscwWNkxHnJAwPt3emo5HlJPw
         EwVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298528; x=1797903328;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4HDhx0+YYkJ8qdrh7g1FEqU7PZApD9vCyiSjaR7dkE=;
        b=JiWwrYkoRDyA8KejKBvt+Pi4550Mui8gCdwgS9jCozt6+euTXmMO8hfDlTJn8AwhoW
         Zhv7WfAAoe9/pFBTCEFPX6F5pIlcs8lKH+LuqDXbw03L1dHXCltLy46nYyUybXwziODl
         lcBh6zVx9Qdlv5PfeSzVxDVGlUyxJCjRDygRb0B76aY7Xx5U7ctw0+sp9Elr14HnloLR
         VuH6Mrb+URb/Qpu+JCopg4arwIKam4btlmh3SFfgv7Rq0PAvxYK6VAjv366jh9ICkGvb
         GgyWjFctQqs1Q0L6xh1Txd2WIrMlwrce1Doa3oKAEHbdyQGYbtC2CnyN+9IW6dD6+Ept
         GxMg==
X-Forwarded-Encrypted: i=1; AL+hErFoA947y3xh+GpKe1t7BdIh9x9OVLNRczg8Z5Qhvh6b7OW1JQackUJRw4ZMHGBTIdVkvtqA3o5mG7PfoPCwdhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1tnWeC+jlbrt1R41gy5DuPYE9RAVss8JCFaj0DW2EkrH/W5Nz
	VoYCrTfVRHK5yAp5oCsUIth4Xcoi+WD4n63ObHcubKLcsjYKYAmv7czlvNs6SMEcHboEcp0aqw2
	LSwyCv7mSVA==
X-Received: from qvbkk24.prod.google.com ([2002:a05:6214:5098:b0:923:e3c9:120f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a018:b0:93c:6534:d04d
 with SMTP id af79cd13be357-94caea44c8dmr93703985a.35.1797298528329; Mon, 14
 Dec 2026 17:35:28 -0800 (PST)
Date: Mon, 14 Dec 2026 20:35:27 -0500
In-Reply-To: <20261210003539.3106602-3-joe@dama.to>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210003539.3106602-1-joe@dama.to> <20261210003539.3106602-3-joe@dama.to>
Message-ID: <willemb.17c680b4cfb57@google.com>
Subject: Re: [PATCH net-next v2 2/2] selftests: drv-net: netpoll_basic: check
 traffic still flows after netpoll
From: Willem de Bruijn <willemb@google.com>
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>, Matthieu Baerts <matttbe@kernel.org>, 
	Mohsin Bashir <hmohsin@meta.com>, linux-kselftest@vger.kernel.org, 
	Joe Damato <joe@dama.to>
Content-Type: text/plain; charset="utf-8"

Joe Damato wrote:
> netpoll polls NAPI with a budget of 0, and a driver can leave its IRQ
> masked after such a poll (see commit 73f21c653f93 ("bnxt_en: Fix TX
> timeout during netpoll.")). Nothing polls the NAPI once netpoll is idle,
> so the device stops receiving and its TX queue times out.
> 
> After the netconsole messages are sent, delete the netconsole target,
> wait longer than the usual TX watchdog timeout, then check that the
> device still receives traffic and that no TX queue timed out.
> 
> Signed-off-by: Joe Damato <joe@dama.to>
> ---
>  .../selftests/drivers/net/netpoll_basic.py    | 46 ++++++++++++++++++-
>  1 file changed, 44 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> index 331cdf46edca..f6bdb5453646 100755
> --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> @@ -12,11 +12,14 @@
>   sending netpoll messages (via netconsole) to trigger the poll.
>  
>   In parallel, bpftrace is used to detect if netpoll_poll_dev() was called. If
> - so, the test passes, otherwise it will be skipped. This test is very dependent on
> - the driver and environment, given we are trying to trigger a tricky scenario.
> + it was not, the test reports XFAIL. If it was, the test checks that the
> + device still receives traffic and that no TX queue timed out once netpoll is
> + idle. This test is very dependent on the driver and environment, given we are
> + trying to trigger a tricky scenario.
>  """
>  
>  import errno
> +import glob
>  import logging
>  import os
>  import random
> @@ -31,6 +34,7 @@ from lib.py import (
>      defer,
>      ethtool,
>      GenerateTraffic,
> +    ip,
>      ksft_exit,
>      ksft_pr,
>      ksft_run,
> @@ -62,6 +66,10 @@ MAPS: dict[str, int] = {}
>  BPF_THREAD: Optional[threading.Thread] = None
>  # Time bpftrace will be running in parallel.
>  BPFTRACE_TIMEOUT: int = 10
> +# Longer than the 5 s TX watchdog timeout most drivers use
> +TX_WATCHDOG_WAIT: int = 6
> +# Minimum packets received once netpoll is idle
> +MIN_RX_PKTS: int = 1000
>  
>  
>  def ethtool_get_ringsize(interface_name: str) -> tuple[int, int]:
> @@ -330,6 +338,37 @@ def do_netpoll_flush(cfg: NetDrvEpEnv, ifname: str, target_name: str) -> None:
>          time.sleep(0.4)
>  
>  
> +def tx_timeout_count(ifname: str) -> int:
> +    """Sum the TX timeout counters of all TX queues"""
> +    count = 0
> +    for path in glob.glob(f"/sys/class/net/{ifname}/queues/tx-*/tx_timeout"):
> +        with open(path, "r", encoding="utf-8") as file:
> +            count += int(file.read())
> +    return count
> +
> +
> +def rx_packet_count(ifname: str) -> int:
> +    """Read the RX packet counter of the interface"""
> +    return ip(f"-s link show dev {ifname}", json=True)[0]["stats64"]["rx"]["packets"]
> +
> +
> +def check_traffic_flows(cfg: NetDrvEpEnv, ifname: str, tx_timeouts: int) -> None:
> +    """
> +    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
> +    masked after such a poll stops receiving once netpoll is idle, and its
> +    TX queue times out.
> +    """
> +    time.sleep(TX_WATCHDOG_WAIT)

Does this add a multi-second wait on all runs of this test.

How much does that inflate running time of this test? It could be a high
price to pay in continuous testing, assuming the majority of NICs handle
this correctly and any broken device is quickly found and fixed.

> +    start = rx_packet_count(ifname)
> +    time.sleep(1)
> +    cfg.wait_hw_stats_settle()
> +    rx_pkts = rx_packet_count(ifname) - start
> +    if rx_pkts < MIN_RX_PKTS:
> +        raise KsftFailEx(f"Received {rx_pkts} packets after netpoll")
> +    if tx_timeout_count(ifname) != tx_timeouts:
> +        raise KsftFailEx("TX timeout after netpoll")
> +
> +
>  def configure_network(ifname: str) -> None:
>      """Configure ring size and queue numbers"""
>  
> @@ -364,7 +403,10 @@ def test_netpoll(cfg: NetDrvEpEnv) -> None:
>  
>      try:
>          traffic = GenerateTraffic(cfg)
> +        tx_timeouts = tx_timeout_count(ifname)
>          do_netpoll_flush_monitored(cfg, ifname, target_name)
> +        netcons_delete_target(target_name)
> +        check_traffic_flows(cfg, ifname, tx_timeouts)
>      finally:
>          if traffic:
>              traffic.stop()
> -- 
> 2.53.1-Meta
> 


