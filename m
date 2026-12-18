Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600091;
	b=IPcFIdc1aQuF29g5lCmqcTU0MzNri6FFVkDI/r0+k6DBW2G37MMaukjv4mFF6V28iYP1
	 Gf/rEWpj7w/J5sW26HP6P1zMZTrvEzqIM0+Glw0vUZ6MAttFumpRJPjVzkmX0UcK9+Tb8
	 /KRdOdV3OYSrGZfFVJy/Y2gYzP8093AlKEX8Gezk8SSlM/U4MsyhRJ0nUT0GdMKSk2w1O
	 VmcxRr/R+yJBZnHCpg2Is2OI/Q60Lc40iQUCiIpXDi62akUUZLMtDokAH+YFifPsmaSO+
	 vrc4PBq0R6f3+klmk1IJCPwRt4nDKZxSwbOHxy+nHGtX0O+qK6P4LrUKldwYSvmCHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
	b=ki6i4wxRxbfJqbKntkotG/0If0BKXHNlCztckotDK1djXJG3mBtpeFQXakG9kywS04pK
	 Ofgrob13vqZNtMjBV9He4IS52Wh+/fIoymz/ao184+viMohmy/tmiUZ/sRxc9Hg/EdIms
	 ORVTZm1TTlywc4IFz0dxZE6mSNsq3SKKsKEnNHGAnga6awtdOGup8HsvepPprQ/GrJ6rk
	 F8wohVi9CAFVVPAmd+ZyPDYm+f9B97CnHcf7OE+V9c0kKYXldVaCxoSt5PqIcdJiyitEq
	 LCFI7cmBky29JJUav/CyVNfvkzbpCnv5bBrdmRElCFm3r2iCWwZyhMZTtyihGR7moDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aP1j1ccM;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9986D606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9986D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aP1j1ccM
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c521de65d01so328959966b.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600089; x=1798204889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
        b=aP1j1ccMtKXPMuhhMHr8cp45JK4Sa7zXfa5KMcB9O48Hulc0Xd5BmWdsje6dHIHabP
         eis9kLb3ufXhGjKu4j08Tsd32tpkurjYUk8jNovjymhgyzceGbbj3vkr/9CgAHolRCpK
         Py3At4RDU333CAqPFoSwzUUETfKfrB4zpruBjPLFjXTyfkoM1BeVyXx5tBT4zsZIcdYh
         ng2bp8E/U4Y9GXhVRCDTzV0kM0Tn3BuUQYQr3kmyFC9bqg7/sVABNw9WljHTZFuK1Tkt
         J7JsMCccCQtUyUvyKN4H7LZgfj2DrpSVmH70soEpNrbePzaR76ZW+zvhyAppgJB7voaH
         wgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600089; x=1798204889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
        b=xkFPHGxjerVwC4HKLup03hjO0LB8DGpIhoGgMLlWTf5FbAYHzRN8QcVIyjOnb4NnJ4
         fDcCz4z9Xud8ePBiCkQ4QA3/5c6cj41OAgb0pb90grJZrxwnBKtDTZJMrU4dza/6uWQc
         /UpDLfKtCTtGyio+E4HWYe+l7Zs/nT53UkFjFhq/DR9tac0PoyJnagR6SyAJLXCyEz/D
         f7m8oPaItTKxEkVhFlPaLd6Z1BDvc/hxoiXbDtVBOyvrbmJaadON4QZbvJIp2M63bCQi
         h7RBxmb/ZKzPV3rwMYpS3OtsPGoPp/XH5qDiYvJwGhqxpk9+mZZZTFC8shIad/DAQRAS
         P9Pw==
X-Forwarded-Encrypted: i=1; AL+hErEWC72k2JQkkHcIOU/VAlslaq9EFSLECijJyusuHoCC/H7sgnO3kyPW4xkc4kUOvZ1aYriya5AfKKzKi/zpSb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkfDJKZL4RtyYen+QOnZBhd47VP6CucnloYdaHJy6hGCJuZit3
	wKYpby17v5l0dLeA/xcpg5/5iGY4HuraIdMFpXHr4rL1MQiRTVDy6TfAxNCOS65K+g==
X-Gm-Gg: AZFdTZfcG5Zfy9z9GbeZ+K1Fau0sKJWLNuMCq9Ztmz+6Z2NIcv4jM6gp3dQU6tf68Kg
	jssgpbF+bKjg3HECjilJYgxGxyASCe8v2FYPJ7Og7HIVahywxXwGWA3QDO4P2HNMN1KulABM1hm
	R/nK1CuT7o/gXhJcgNgw9kW1xHsitt3o38BAxzdCpgGQt5WUvCWKgWmkUGzy6fWxGkGpCMhs5ne
	WBUtihbfYtHgfFL4F6d6qz5XBlLpbCEQrQA6W3IfOACZKLdIa/9N+u9XioUpWer9xGW8ZtozJw7
	qoasKouSG2EzXzt5oWbzzPgqEPse9tNVvKxDHtybOJFv+pankWDpLbC7M23RYo1R1ADS09sw1S0
	MugWa/95vnGloxR82xqjD/kXaALdm1bpWBjxytFcg9qh6iISXbKnyA8MHqGpGBcnxU7YfBA7pIZ
	BxIjx6Q/rMSuycFgAa4FDlBNN4UH4AByvTA8yvtvIFWX9h1+6kPLFzAXuLEMQdxFbl1al/IfUb0
	UQQwxF1NVgamrJIX1wnaEwPIqCBa1ml8MxIDZ6AD5s0ahVCvmVB77klFMzAC7DyFJOauiIV6IZ5
	MzcAlmu7oblzz6q0joFZl5obaERcoXJfbxTaantPpTh7f2Fdr1pbrUFoXNVvczZrdKL2QhfF05l
	2jzYVmez8s+XFVC4TQIMMrQX5gkiioXlt/Tjf80Oo9GQNtMoE+qVq2dj3DBuUcFvjfPl6KDkrXn
	tDbCZD0jPT7EIPzZABd5/2u9YKRW2/PzM85nRxBG3YpVrNNpbCmz7FOQKrpjv0k73RVshen2oTB
	mzr9fQPmTt9zHy1qo0pmEwN20dJr5A4wPTHwpbv8Nfs1867DBlj6XZ/iCPToN396EI5v3SIRKoq
	vgJtcjyw5Wk/z46IYqr4VbZLEf83/31OjsrpkJc0/NJBHy8DY02g00Tm8OhcggE=
X-Received: by 2002:a17:907:d489:b0:c52:5d38:c205 with SMTP id a640c23a62f3a-c56a3713678mr411182066b.35.1797600088772;
        Fri, 18 Dec 2026 05:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:28 -0800 (PST)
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
Subject: [PATCH net 0/2] net: gso: TTL of fraglist segments
Date: Fri, 18 Dec 2026 14:21:23 +0100
Message-ID: <cover.1797599766.git.julius@bairaktaris.de>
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

Forwarding a fraglist GRO packet decrements the TTL or hop limit of its
head only, and the other segments leave with the header they arrived
with. Patch 1 copies the fields that GRO required to be equal from the
head to every segment in inet_gso_segment() and ipv6_gso_segment().
Patch 2 adds a forwarding selftest that checks the TTL or hop limit of
every segment, for UDP and TCP, IPv4 and IPv6, unicast and through a
multicast route.

Eric Dumazet asked about this in his review of the ipmr GSO patch [1].
On an IPQ8074 router running OpenWrt (kernel 7.3) with rx-gro-list on its
LAN port, a UDP_SEGMENT stream of 4000 datagrams with TTL 8,
routed from one LAN host to another, arrived with 37 to 78 datagrams
still at TTL 8 per run (IPv4 and IPv6, 3 runs each); with rx-gro-list off,
none.

In QEMU on net (210f0db78707) and net-next (d3b2e59b37b1), with veth and
rx-gro-list on, 3900 of 4000 UDP datagrams kept the sender's TTL,
unicast and multicast, IPv4 and IPv6, and 12648 to 13240 of about 14000
TCP segments did, in each of 3 runs; with patch 1, none did. With
rx-gro-list off, TCP goes through plain GRO and every segment gets the
new TTL on all three kernels. The new selftest fails all 6 cases on net
in 3 runs and passes them with patch 1.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/

Julius Bairaktaris (2):
  net: gso: give every fraglist segment the TTL of the forwarded packet
  selftests: forwarding: add a fraglist GRO forwarding test

 net/ipv4/af_inet.c                            |  18 +-
 net/ipv6/ip6_offload.c                        |  18 +-
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 334 ++++++++++++++++++
 4 files changed, 369 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh


base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.53.0

