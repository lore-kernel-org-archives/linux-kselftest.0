Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466055;
	b=UVEW9tvlD0krr2lBJ9hyUg0PaBCKvPSnX/Hv6OYms0GE2vBmOVqtklzBQtqMp6tIditR
	 qVHu/uY0tQjYv4wqtdFce7wb9SOnAGYX8zzbnZtozb+mRxHndgTHa7IwthG1bHFup9H+b
	 C1jZ9ZglhtdNA+5YZKyw52UaTiAoAeca9AXvCCJ8ZwL6SZZqHXJplAlw1guI/TD3/sCTE
	 5cxMEYUqQHa4qJ/+JeSlQc7PqBjwHvpI5JpJsOh0j/X7Q9sjJ4AmDYYWFt/PEiGz9BCE8
	 nwWVEKxPqp+GtagkbQonLk18jbfM4oMO53c4nBXyQIwdOIQEEW0QQ/oy/qDQW03yL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
	b=B856zkBDG4wayfvC0e8d0qayVy9JP/uNC9D9MT43eKVctLqlSfPG9tgMVPkPBGbw0LvM
	 /EizjA1/OCpZROedhVGBstc8LVE4F3LI0AcHgZPn+C+NOCP0oHx6v+UhsSjl6GUu/72mw
	 mhnRMigF2TKCnBaFc2a1b+X14MC8zLSCQME6Edd4gGHAZ7KbclqgyjLYdqNH5ilYos5W2
	 an2yLH+321TaVnggUhB8OH2KobPcIAHm9ydMCVKwJvJAYh1v1/054ouoGfixvYF1aNvGv
	 2LAzQ2J6qWAUQedDJBJlmwFZRUuCg0fJRhGwXLwS3tG1e2zxl9FXo/eBgDo3xGcLMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="fjaJwrS/";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6218C606A682
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 13:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6218C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fjaJwrS/
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c567aacc198so770723766b.3
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 05:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466054; x=1799070854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
        b=fjaJwrS/zSHEI7w67W9gJs9Pgi8CoH9LdIr22TeNZNaz0vpxzS5YyaKKhcESUh86aA
         MLDbcglmUPfgMUI/wITp7u1vaXi7J4hpyekJfodHi9+XPUfPXTDsBobw1CZONPvQ3nLM
         LEASXjYsP8aychAYazZ289iXZ1zPeJpQms0Ov6PelnvMP4P5nvvc+jbs3aBAHwAHObK9
         M6GJcor++7GrsnJ8TCVZIHH+C9g2CMY0v6P7efAM+CSpO+G5HljuDxigxU+jwrmVINTC
         zdY0xe5nniQOaJsN7Vcn6Ayr/s7KvXGMdcVNxKZFWFVqHof3w4m1dsBdyjGkO7HG6ubr
         rTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466054; x=1799070854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2kN/pcyEeM3da62ng5J+9qpC+7tqd9mtFmCAwZyMwsI=;
        b=NPbDIvOGibJXP8tXEeNLcN3IEplrSkKgpfmmIIdJsby2JTiixXtIdCpRVkkP8Odacm
         JAibT7gPuOw+MbbOHGENRtIqGkVcTekaKVRvdfcz7indmtD+sbg1dITWi9TT9YeaBazg
         JWr/0DiyehJpokwWouMGb+DtAXM0SogQkxoNckelBecJmYYy1HDkte6qHfF1zgMxMZrx
         WG2PNph9NETuFKU124kD1NtGb3fe5XtNwI8532ek3d4/35IK+j49J+70ae3iYvmEBxy9
         oBdp8709sU8yfBQF87OgEp2rQYqZgnk8euJrlFN4gw6t1JFrafv3w6FUEWa+KORk9ukh
         mevw==
X-Forwarded-Encrypted: i=1; AL+hErHxQITk9PSOlOvnCqLUVNAK7M5y1M0i3Fn0TorKBiW2DmeZ2Z8BhCmWY9TgYNkZXQEdGiRlflOtzq1j4E03QXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDEIgEuAYhdj5zQjJWfNwZZcbUTsIzv0xrDs54zUKqX2/odOFf
	6qE6UDOqxQSqBq49PbNCeSgjuUJxhpFGwuh5lIojgImLruzUtjhW/K+bqWMCNaR8Zg==
X-Gm-Gg: AZFdTZdABjaJFptvhW8/LeLQ3Hi8MFq9q+XDtvc1/faoxjFgoxpGnxavy9YT13Rw+iA
	aLuXnGR2qMJyn+yvVrj8Ha9zYCqc9JvYRvoRzP2J6fRqMIMl2DvhppmI92eEykU30nDG7+awsly
	fd00hHTGwzFmLkQmOW1fojFfd71M4wVYYf5JwExPws7TyVWD9r+Zje+fD5SVNHkgBpx07yw/Bqf
	krCxmzLLOdTcbvnuR8CXvnzOb5lQCGizEM+Af0zF9kbMD7jgVVUuV2Ah9eg4vZv+DTU0mIE56xe
	PbNcYJvul60RvODPiJHUzTRV//R4JmWwYKcOgn19Pgtr5xNDDu3Zlzb65vaFmoKejcFPMm5BWUc
	CSCLXVvhWGaSwBaBkUeEx3E3l5cXIiFkhmRpPL0GsdRLKDPrP1PP4VqwxLS+2f4mFQ7bHW9+9qz
	aD+ToEZgFfkXSMKJQvB/gh+62GYl4dKCPxTVQ1v+V3LUiNQGY0ZJhwu3kss4uH0N8T/8FOSd7Cy
	blVRtYxK58ztq3EglY0I7O/5XRWCc9kn/Qmf0hT55JojtyyC50WpjHQ/nhxKzt/GJTZmv+3l16A
	GACN413DfQMY9aGOdla8jsFUZSpipoW2tSvr3CtVHD0ML9R/QycyfCNuONbpoyAp/jds7l1E/vq
	Y6qircF76Lfa+KyQ5uWuhtE4NtqFuy6gA1ysPQ0kURMtPdH3X7N3+MI1esKlinD+z1r0WWVFmEn
	Wr7cU/CizgKMC8cDXmMEWJb/x4ZzG2jb06Sm692B0xvKW1Kv82MCysSKRiADrSWYeXRo+2C7MFZ
	I4OCMEq4ctySXMhX4pHZjun+bSMAIO0d4fKiAKHzHEplBqPw1003vQa40LaU5yKZwrMkfg6l4Kw
	//hm7C/Yhgh9BkqiHPkhk04gpWDhQSdNhgPfk6gojd0dlhhCX5bufAamiaHp9P0=
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr1078862866b.38.1798466053766;
        Mon, 28 Dec 2026 05:54:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: gso: TTL of fraglist segments
Date: Mon, 28 Dec 2026 14:54:08 +0100
Message-ID: <cover.1798465950.git.julius@bairaktaris.de>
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

Forwarding decrements the TTL or hop limit only in the first header of a
fraglist GRO packet, and the other segments leave with the one they
arrived with. Patch 1 copies the changed fields to every segment when
the packet is segmented. Patch 2 adds a forwarding selftest for it.

Eric Dumazet asked about this in his review of the ipmr GSO patch [1].
On an IPQ8074 router running OpenWrt (kernel 7.3) with rx-gro-list on
its LAN port, 37 to 78 of 4000 datagrams per run left with the sender's
TTL; with patch 1 none did (IPv4 and IPv6, 3 runs each).

In QEMU, with veth and net at 38541e187605, 3900 of 4000 UDP datagrams
and about 13100 of 14000 TCP segments kept the sender's TTL, over IPv4
and IPv6, and the UDP ones also through a multicast route. With patch 1
none did (3 runs each).

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/

v2:
 - patch 1: read the fraglist flag where it is declared, so that the
   patch applies next to the pending "net: keep the TCP fixed-ID flags
   on the header they describe" (NIPA)
 - patch 2: skip the test when the hardware forwards the packets, drop
   the TCP cases, which plain TCP GRO passed as well, and fix the other
   findings of the Sashiko review and of shellcheck
v1: https://lore.kernel.org/netdev/cover.1797599766.git.julius@bairaktaris.de/

Julius Bairaktaris (2):
  net: gso: give every fraglist segment the TTL of the forwarded packet
  selftests: forwarding: add a fraglist GRO forwarding test

 net/ipv4/af_inet.c                            |  14 ++
 net/ipv6/ip6_offload.c                        |  13 +
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 226 ++++++++++++++++++
 4 files changed, 254 insertions(+)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.53.0

