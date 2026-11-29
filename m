Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963402;
	b=TxV8Obu0HpWAkM6R3C4BCbWLZC5OGz1d9zh6NwjG3GK1uPwVLUitVOo0yqhdaCNi8PeA
	 zaSMMVMOJTSfrDTCEAkTkpJpmqX9XffFK5RKCm6hUQ2v3/OzfefqFSLfs0ibwKaUSx/Qp
	 9Z1Tjv2TcX8vxw4XpayG2xznsyi7NV5eqhq/7wdfPJoK/9vvhK4v7pT6uxUJY/drojjsN
	 moDSsZw2QbR4SGhtfhxDSPMjli3Ntj2Hm+5XNeMkTvz308RjBj8ZRWGpxPktPKzItjpND
	 0rJ3Mqml382zW5KV26gcwOXUpsfRo+x3b3LQgeMNpVjBL6/ipM8yQvlG/8oxMatIhlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
	b=HkreJYEXenqIr4K+GuI5m2R6bHbNR+17wmkRkhMVzUW+nM4BIkEcO1UKL0olT+sMSY+b
	 F4PKTw6jnEHvPAy73GpAfTX6GaCDiiCd6FhKiILL1yoCHpR3ZNxYkIxK73s+sptSKNLfW
	 lxkbn4GpQ2MeMYrplkcPtEH/wB+7liDzv7eEgEexCtj7fKb4ja3K7EkHVxmftfG+3bV+l
	 r0akluyYCXd4E/sVQNc6gLd2xU3aqO8+ghdIra3ydve9kz22jky/VLy2qkehJbQ/+6bZ5
	 mvWCp07efIdQazXwUu3UVImGFF3iuahASXOjjVew72ZJ95UWTCmlEn0p5tpUXcfURJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AOnkGgA3;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847B8606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 14:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847B8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AOnkGgA3
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4395d31228so1640872066b.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 06:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963401; x=1796568201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
        b=AOnkGgA3E81JwC0p8G2YosScCnekoGMF/ikgNlX0Yf35wmu+4mCFp5YDR+Kv+hypWL
         jRT8kR/wzl17g+qG+5DSznEbU0kBI0Ef5bJ3JQDmvOckZSZRPB5NLtisnlWXov5JUw7l
         Ccxnp/ytCF9O7dvRElu6S1A9RKrJfisjQbVQBTz5hE5sK1tkf131T4zyOvbX2x/t+FW6
         b79kRHxRitEBO+0b5MltZBOg5CMv3N3Yupj5o3L0I8PFlzrzTVa4poi2JEmIWMt/maXf
         oZqzqMUQFnKFkXG7vfNvwLWrAZZPHK2ulsizvvr2nJrB+q+Im9Tzhxc/H5iYBn3ja1Jd
         5FyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963401; x=1796568201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
        b=U10eeJAupOPNaIzsRVcTKwA9pPwX/kOGqSVlUI7tNAVPHY0A4xzvLnFPvFI1Wbr59h
         xj+N0aioQM1w7BBtcWglyL2L4G0kZKzFeZSJ+rslioakYvJs43dYVGPq75X/eGFinysO
         lmCNUtV/Y4lkgG2xST27qdtXrwethhMMNawnOxmJfJkLKy5DWPm7sCNcs/9jk0wrUp65
         evuIBSiqt2NKvDkweJ4VIqBVrCmrNbgH/IPaN+U68qCZhRx7fqteDgTX8AfJKp/JSlbd
         3T1sT6hO04viPShob/kG7UG/9G7X8R6TAk2agqmgtPUe3nDaS9noDMSh2H7hzKdb2fhv
         YA+Q==
X-Forwarded-Encrypted: i=1; AL+hErH0EmOrHwLH7wZArDepZinhEdDmRyOnSOeh8/LngYqXdA1/RpxZahwxi7C3flyuSgSt+JC2CMFVHMBCKRJXXFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tEwCAZGXW/eyb0jIPSaS2SbFr1DgVzTZ/CPbEPBvi8aOpGsWg
	EaYF/nsxdtMhyAlMIzRCaUADcmGAmjO2qNwdvIXEO45jDoeTP7SzzB+Z+dzDLOd+Jw==
X-Gm-Gg: AZFdTZeX9kSdlkP0Ik5D9dus7vKAhBUNTlazhETjbkDUy1a3lHhRS8qxbz16gDn5wWe
	yFxdWslixOsQFfAjJsydWZlc31J/f14lvYZsI52cvHwxqdBFNdyqwXESNrhj/J4YoSw5k41wJOj
	UbDSY0KOoMyLKZW3U+NPzMxXqXqcJYjSSpyLoF1d1GZDG6f/pHwJkApKdOzhFXrNNsILhen+Cge
	83KierO0rNpPy6QDJVNZak8Q4jMevHuc3A9urAHVYB8C3ZSp8j5IP5WzETEuWqXcYYOU+O4ojF9
	UKqa1vOKhqyG3p6GK+/28RgKWbVsXTY+uQfhjMB8S0FOuJvjYGQHngK+gyWWsoIt5SxneGZjGN3
	mJSu61uMrp71/8LsQzLRYSFT/C10/+606ocKYRnrbcAQC4Nm49DuGrZYE4iIZvt7u8cnW+3Htgk
	2XL3lakhjXpdHlm94SZu6cy3SUmpU6t/v0FfXh5FPTyVPmeO9SqLhvpZBuZddy/7POJqysNeLgu
	+SY33XinhkbwqOR7KpnJ8vxf0PwZbvDra/qUnbBK3uK2pgJnyYSpgkUL/cWyFoCYOucy++7pJo5
	FU150SeFdbRQ60cypQepY8L8k7B2y1KpDw6ayOjWVOMG10tb4wff/Zp4VMWLH31ubwFjGS1GnDs
	PqR/GsZpSUYZNlDay+pjIEj5u0JaH+8+QmPnJS2KKx4kxJ7Syw8cS8d8f91QPlEw2rDASHV8boj
	PWvxLWN5o1OOukK1RDYz9aNolMhGcrrxuJHuZ/uEJERtw+LmY72lhvvY6y2xb+Nz+FyK3L+RUbN
	khMDNHNjIRQ3QZ8WpVnJvGWqrtbEVW41jyVlWtTMhwhZw6M4rcOq1vvYQZz+i3s3FYzFhn9z7vf
	EByu7ZV6L80y
X-Received: by 2002:a17:907:d02:b0:c51:558c:7654 with SMTP id a640c23a62f3a-c51558cefc9mr2417738766b.7.1795963400857;
        Sun, 29 Nov 2026 06:43:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 0/3] ppp: transmit data frames without the unit and channel locks
Date: Sun, 29 Nov 2026 15:43:16 +0100
Message-ID: <20261129144319.1489366-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Every data frame sent on a PPP unit takes ppp->wlock in
ppp_xmit_process() and the channel's downl in ppp_push(), so CPUs that
send on one unit at the same time go through the channel and the lower
device one frame at a time. On a router that shapes its upload with
cake_mq on an ifb in front of a PPPoE device, the CAKE instance of each
CPU dequeues into that one ppp device.

Patch 1 sends a data frame straight to the channel when none of the work
done under those locks applies, for a channel that opts in with a new
lockless_xmit flag. Patch 2 sets the flag for PPPoE. Patch 3 adds a
selftest that sends from every CPU at once and compares the PPP and
Ethernet counters.

Measured on the bench: on a Xiaomi AX3600 (IPQ8074, four Cortex-A53)
uploading over PPPoE with 8 TCP streams, shaped to 160 Mbit/s by cake_mq
on ifb4pppoe-wan, the router's CPU time fell from 24.2 % to 21.0 % of
400 % with patches 1 and 2 on its 6.18 kernel (three interleaved pairs
of 60 s runs, 23.8-24.8 % against 18.9-22.6 %), at the same goodput of
149.6 to 150.0 Mbit/s and the same latency under load.

Patch 1 relies on ppp_unregister_channel() clearing pch->chan only after
ppp_disconnect_channel() has removed the channel from ppp->channels and
waited for a grace period. A PPPIOCDISCONN running at the same time lets
the unregister skip that wait today; "ppp: serialize channel operations
with unregister" closes that window:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

In a 4-CPU KVM guest, pppoe.sh and ppp_async.sh pass in five runs on a
KASAN and lockdep kernel with the series, and two rounds of stopping the
client pppd while one TCP and one UDP sender per CPU transmit, then
reconnecting, end without a report.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  ppp: transmit data frames without the unit and channel locks
  pppoe: transmit without the PPP channel lock
  selftests: net: ppp: send on PPPoE from every CPU at once

 drivers/net/ppp/ppp_generic.c            | 85 ++++++++++++++++++++++--
 drivers/net/ppp/pppoe.c                  |  7 +-
 include/linux/ppp_channel.h              |  1 +
 tools/testing/selftests/net/ppp/config   |  4 ++
 tools/testing/selftests/net/ppp/pppoe.sh | 83 +++++++++++++++++++++++
 5 files changed, 170 insertions(+), 10 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.53.0

