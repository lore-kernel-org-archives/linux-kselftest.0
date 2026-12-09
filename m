Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847136;
	b=1WLH6qePvxOXHnnlYRHUVD6za2xclzq3lz5C5gSpFDeyvXwxD8xsZKPMgfrzkpgg4/vY
	 s52PKnCGQNPKvJ0aoVamMjeHnVEmS7xqLx96+3YS79lN2yiw2q9VncNUA1Py7sQ99F7eK
	 Cj8yLlhVk1FVzELUDUwkJ9leLQLP1oSrjXeAe7CoI+6OozXb4i+YqJZmETyP7Hid0g5WM
	 8O9oGhwPbMQMrmZKvxRGqKizkxn7psAoC7rsCCrbL/yIzsXQCjd9vfwFGXf7XNolNjI0n
	 FcmDmOSwtycGWhoL7zVLe50IC2HZ++F58RaV92UGJyiW4rmq0x550Ojq2sbUkvw7ISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9EW06oZkJ0F5LDkiHO3XbTkzjn9xj4NW1Ko5woo3R5Q=;
	b=eEY1US2tz/jZLpItBD3xO1xYIeWyPPhTzIgOk8ixjkFTK4vxdNmLcVdzvEYC5bQ03CsL
	 wY6S9OvbXTTRqaqh6xQK52FKxyW+sGGNFTuSb0AQf1QU9TW/tUD707Xz19Tw8reitU24M
	 5Ec6Nt0YioTkjVvUN6S1SQwznEyqdYPxyOxL8PMhWjxwZjmaydk4nC4rtjh3/ou00ZWur
	 uUJIizd4FAYI4J9y4aa04V3JJeRGZNCUpt4R5uwYT1fYLjSYKE0te1EQbdWDs56Wu2cp2
	 iAIYy8UQIJ46L2H7QoiTOQ1Xl8QiyicvCv7fLMZd/rm+D5IJgzxU3jRJwYh+b3JEW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XPPgP07O;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E288606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 20:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E288606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XPPgP07O
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso140229a91.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796847136; x=1797451936; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9EW06oZkJ0F5LDkiHO3XbTkzjn9xj4NW1Ko5woo3R5Q=;
        b=XPPgP07O1dveE2tu797MRKhO0C1VjKyS2Brfc9qa/FZlb0rkGNXcpWqHw9zq+b7AgE
         RTt+mj9q71ct1UrJ04b0yI9fscIJa44bQNLz70wVifcvbQ3zF2Psv52GxZ4Y13oL3+a7
         xbZOcUGv0vhfomsEdkZsQPOsLl5mhN9CEsDhSrkpEgGyKMUsWZ15PtocQzhY9+s9IXi/
         V30EDJY8hyhoh+zCsdp2iQot9N9SYcOy8xym0tzmNSKDGr8bBgOBScHu5gd13oXipcy8
         afaG8kcTZRVzy4j9Otr0kMnGIIZiHOC0kz1XaYJgX7127XSPJXO+kcYk3qZuUhjOkQSo
         57WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847136; x=1797451936;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9EW06oZkJ0F5LDkiHO3XbTkzjn9xj4NW1Ko5woo3R5Q=;
        b=y65Q7VEwPJqclSx6aIDncFpEZusDYWNh8d7U34yw1W0RLOP+j5IKtRgK1Pp4ephgon
         Gp7VeRoBqUdlfbN7XlM0QcPaZxnLn9SmoRJnvfRntpwe6bbcKBnNDT1WB2NEqf1CVvL/
         QednbFNjL66k0pR7TppBo/ZaoEYLieD+NBtrzCNC3ZJKODv/teeuNjqvjwMuSEAGX5WD
         yaTjV7/KLrgXsB5YAJwkRxttwaBH1pap7Ak8XL7QUWnoMbYsV4Oiv2KXqjQe+9x2wXKU
         JTti1pQ7WhvM8MPey0EjpSLJxmQd82dW9HxFFdz2Dyvm2KRzmeZ1ZqAnM9lHooRbf215
         WJuA==
X-Forwarded-Encrypted: i=1; AL+hErEdxQ9JO+aG7ee2Tk+KQsZM3iJkV8mEa1GmrYqyLEkXSfM4RdZR2EIfLzbyE1NCsL4tLj4FW4PLui+/VJRxV+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2X1tG3SsTCw1pvO59H86TIkwqKFeuLk82abI6FAeGfBmvkl6/
	t4NRj+HkYVSU1R788VJdIIB7rkAg2UJuKDyD5ttDacdf/xj5F6Yw6EKdFBHNSE2FQ1E=
X-Gm-Gg: AZFdTZeC8Y0OGSHsFn1hiCFtfccut0ZemiJUgFilzRzVFUHCWvRbOPQHTsU3bfgsZ+z
	KGiBh/l8n2dzJtQDhL6beGKRK/fF+DtC3cj9tbNOoPP89XR/BeVDjD8+OeDG82FU9fy/NE1909G
	IcBTYo2fx6SIHdTm0c0MS8fGJ1J9jYgoF4pYoikrEzvHYNcrl5jSdBiEYuqXc26t+OgipsVnZal
	KDLXN+I9PzN3ewA6Ab8oYk10zFYOOZ8+sEmV11+QqOHLGWZ4fQ88G7Wb2q+Ec11oMc2IXA7zod4
	QhCgonEJoWBwYboxZYv+hffatjNxdrCrIgfqm+4HIEjAXSodKk331uZEA+3R+K4JdTcp00cc32Q
	INq30i1Rx8hOlCx/oeQ3veUhmb6LlWFkwSPMfWE07XXB/I7L07P86OAnwTR8asCiVtDvoVHd/Ol
	JGLw1jdYBl0OUJkMIdJWr+MlMWaduU88wUBa/4PkhY1gLvPKIZ9VPv8SQVckgrPwAEzaH8wX70L
	ASCxEzJamSgzKZs1eFH14mXtZ7OHZ/BOje2hAZM2GupTOXSGtZiSHMbUupvEvRbws+MT9u12F42
	8RmBp8Xd2I1PMG91Bh1EiC6M5EhHT0/2Sh3g6ycqgQ==
X-Received: by 2002:a17:90b:3e8a:b0:3b4:f093:f83e with SMTP id 98e67ed59e1d1-3b89d240484mr316947a91.33.1796847135603;
        Wed, 09 Dec 2026 12:12:15 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:4f::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm2366759b3a.36.2026.12.09.12.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:12:14 -0800 (PST)
Date: Wed, 9 Dec 2026 12:12:13 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shuah@kernel.org, leitao@debian.org, matttbe@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: netpoll_basic: check
 traffic still flows after netpoll
Message-ID: <axm2HT+wqurKdvy4@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shuah@kernel.org, leitao@debian.org, matttbe@kernel.org,
	linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-3-joe@dama.to>
 <179684460436.3148.7414116316120804613@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179684460436.3148.7414116316120804613@kernel.org>

On Wed, Dec 09, 2026 at 07:30:04PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] check_traffic_flows() in
>   tools/testing/selftests/drivers/net/netpoll_basic.py (lines 359-364)…
> - [Low] The module docstring in
>   tools/testing/selftests/drivers/net/netpoll_basic.py (lines 14-16)…
> - [Low] The TX-timeout assertion in check_traffic_flows()
>   (netpoll_basic.py:365-366) is unlikely to catch a TX stall in this…
> 
> --
> 
> selftests: drv-net: netpoll_basic: check traffic still flows after netpoll
> 
> After the netconsole messages are sent, netpoll_basic.py now deletes the
> netconsole target and waits longer than the usual TX watchdog timeout. It
> then checks that the device still receives traffic and that no TX queue
> timed out. The target is drivers that leave their IRQ masked after a
> zero-budget netpoll NAPI poll.
> 
> > diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> > index 331cdf46edca6..cebd5fba10d3b 100755
> > --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> > +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> 
> [ ... ]
> 
> > @@ -62,6 +64,10 @@ MAPS: dict[str, int] = {}
> >  BPF_THREAD: Optional[threading.Thread] = None
> >  # Time bpftrace will be running in parallel.
> >  BPFTRACE_TIMEOUT: int = 10
> > +# Longer than the 5 s TX watchdog timeout most drivers use
> > +TX_WATCHDOG_WAIT: int = 6
> > +# Minimum packets received in 1 s once netpoll is idle
> > +MIN_RX_PKTS: int = 1000
> 
> [ ... ]
> 
> > +def check_traffic_flows(ifname: str, tx_timeouts: int) -> None:
> > +    """
> > +    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
> > +    masked after such a poll stops receiving once netpoll is idle, and its
> > +    TX queue times out.
> > +    """
> > +    time.sleep(TX_WATCHDOG_WAIT)
> > +    start = rx_packet_count(ifname)
> > +    time.sleep(1)
> > +    rx_pkts = rx_packet_count(ifname) - start
> > +    if rx_pkts < MIN_RX_PKTS:
> > +        raise KsftFailEx(f"Received {rx_pkts} packets in 1 s after netpoll")
> 
> [Severity: Medium]
> Can this fail on a healthy device whose rtnl RX counters only update about
> once per second?

i think this is real and cfg.wait_hw_stats_settle should fix this, so I'll
send a v2 that addresses.

[...]

> [Severity: Low]
> This isn't a bug, but should the module docstring be updated to match? It
> still says:
> 
>  In parallel, bpftrace is used to detect if netpoll_poll_dev() was called. If
>  so, the test passes, otherwise it will be skipped.
> 
> check_traffic_flows() now runs after a netpoll_poll_dev() hit. The test can
> therefore fail on the RX rate or TX timeout checks even when the poll was
> hit.
> 
> The "skipped" wording was already inaccurate before this patch, because the
> miss path raises KsftXfailEx.

OK i'll fix the docstring since i'm gonna fix the issue above anyway

---
pw-bot: cr
