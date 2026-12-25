Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224121;
	b=5oi6WvLWT0EHhXPUJJdRDbRytZSCn6qFUCpGqH7+lhjchfNAfZz2iqf0oSmBURMpg7Y0
	 zxWizpMwEFpZMXj6FvBPuXQMSBlYJqufbgP/9yTDZh4x8hT3UPk0ooWKvahbva1nlRDvt
	 trA3yr51FeYGk0B8089UN0w9LxflRTQ63Pxr6jJ0bmpJKYZwDqaNR7tuSMoPO7A+Bvb8s
	 lPJ8VMTuHWCobEtylnWFR/kiiB/YDsjVacYHFdWv9CX2n/RzD7ns2KVUOnQlJLxWaGP7m
	 NJ5zu930FtVskQG8eOIGu30adzeze2ms2OMwGgagpRKJSNF5zyr9uiQ+IeN+kh+i+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nRA1EctKpXeFzRoO3uBRZdU/REpA5LOpbylTYOl3NM=;
	b=ZSYn7BvDDRRBFcGBUJ1oe88D2xVx0ocd2p8kG8yUDrtEdP13HW1djq1MkPiUi1BdaBnf
	 1uQg1oOwS00dA7BsTF8Ov204oQlRhd/aRveti+mOn4TVXM0cfjpLqpwRnUq+x03lGUCU5
	 z1xcvwV/lIfv4u/fDhZP+djDIcCCQgLvz59dVoBVXfPbmPH2Q+K9Gqw4sgDNf7uunmeSf
	 w3V7cyoU5PAHQWViGm2v63H23loo2xlAN5E3jWHjjPVzxyHTrpdExsXnJK3KCdgP1T42J
	 5fihZ7TwTotrKllA1KAquuaAHuKmmOvAuASMiy1ajPKQtEfkysbJpi8iQE80rS6gUHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jE6penQ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571FB606A31F
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 18:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jE6penQ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so31354255e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 10:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224120; x=1798828920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nRA1EctKpXeFzRoO3uBRZdU/REpA5LOpbylTYOl3NM=;
        b=0jE6penQ9v50rFvsrD8qXqvWraQh6jLmOVYziehxaaJ08ATi6lizOVj/swgTvPRvaZ
         8xkSHk5I4BHZZ/ng/U7criAOXmCEcsj/LHgUBq3dC6qikttmCiCs9J8A+koBe1AtVF/f
         BRyWaqzNgbxuh3YasoSCBtT8v1i1tdNBVvHXYnIGlsOvNivMhXHj0T3ctyZ3YWUwFCnF
         m+2EtFgGXNKG/VLTT8isK64J4zgHk9ipT+hUOpa4Ldn5iAnI4wLpLdg7rm30GRdH27QN
         g8LdCCWMvPxv2MOPpX5mdCNyWQ873MgN6ztBpGzv40Z5rhxaU1xcZ6FUntl3vLxM8Qsl
         WfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224120; x=1798828920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nRA1EctKpXeFzRoO3uBRZdU/REpA5LOpbylTYOl3NM=;
        b=qeDnUpoIHLC2kSXmHmEVQ/XtQIOmlZ2Pv8moLAuDYAa2j2TJ3fKKq6rU3/3i09Oyob
         UpeUCeCwJs546MLNDrZvNz4Tf6zzN4LNenBPcArqO1/2qwQKLi+mMrNdcMchC6+1/qEa
         AruY1TfMpc+BzpUZGMTHAc7/JgFFG663PqVS6+NEu4A3vvkL0ddHT44D0uU/JWPPsyQ+
         VFHawa2OSPbktCoiiZbG8mc01fXz1JQpN2gp3GlE0buI4HpXjbH3VQ6/rU2kbo65/jLj
         UKD4bY3ePIgZt8GOjzSNPJdi4fWSURwN92/9bEj4tmnHS2PM2/Jn8CQXbmW9NEGD0aaV
         409Q==
X-Forwarded-Encrypted: i=1; AL+hErHMtMhXGfHQaVxHhtQObqAgjEjP/2kkMMyc1wrBPqH9tuUk5BXrrg7cNT5/nuGY9/yydaACUJjEqza8EGnGe6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWOIfQH9yikcUFnkSbo7cfy67PAbMIlN+MCrrVjmZx0Ov9mwA0
	JFW+vnbSrEQb2Aw8iUf5bgfzSsOuyBxOnRnMbphjT8ZV3UffdC28EDox
X-Gm-Gg: AZFdTZe2ZGM+vrJd8zDKjHOrX7DvOdP8BY9pjX9vzykM3/UjmRrnLlyTfIovhIw5wjS
	lkOpgzEctULrL4td8Lge/AR+cvEqVY3lAwt80V+azXPeT7QkS/0Q6JaF36mY+J+skLy0H/vgHgw
	L/ogemDleq0fP2/HtNgvxEXUlfH3uL6MHJ5XpgcpOVGXkmngllaK85Lwrh6tesQCHifEXR9H5nH
	B2mg7wiRGH5D3/eytIbP7kDxsaYpnNIuPZfAkWaH0m+OZi5Usuds4ALT1KdRN7NSXEqaBuvoqlf
	mKPHsytXc0opElUZvWZHBsT2UVCNgH9GZkKx0t93GrsOxBRXBYkt/2n037WWcCQN2IJO8bxTC9W
	T+v6TT5tI9uOx1tsGRX6LrMZW5WWq7XBI2Swu9HxKlrDRMyKF2Q8BJBC0EJ7+QWPvB0vOS4QyV/
	eeyrqZXvhUOpLCHXk6VGgYpu6cMPVwsSU3tL2vN8i0kT5etxZLjQKUxId020zmpLU4nigvbBANz
	ka6NV2RRLz+nUgjz0KwI7nKsPaDcS3q8onTSYt1uJhZ2Diley2EqOQd6G4vhaA8wLmrEdZXEMJi
	WCtds6fGgAdGWZZxlRco8p0k7qZ4sKwqVPpsD/EfBt6BDL8vReYEDIIWestulpKfB4DCPhpWhPo
	7c1hazWXhjPpIefKuVYtrB6pPRjFrC6KbNiI3zkTQKPKGNZTCBhXn+HQ=
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr179654345e9.30.1798224119555;
        Fri, 25 Dec 2026 10:41:59 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm22541521f8f.10.2026.12.25.10.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:41:59 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dickson.wu@certik.com,
	linux-kselftest@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [RFC net-next 0/2] tls: push pending open record on close
Date: Fri, 25 Dec 2026 19:41:41 +0100
Message-ID: <20261225184143.1976951-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Data queued with MSG_MORE is silently dropped when a kTLS socket is
closed without close_notify, while plain TCP sends it before the FIN.
The condition that pushed the open record on close was inverted in
2019 by 9354544cbccf ("net/tls: fix page double free on TX cleanup").
Patch 1 restores the push, patch 2 adds a selftest.

Posting as RFC because this changes behaviour that has been in place
for seven years. Questions:

 - Is restoring the push on close wanted, or is dropping the open
   record on close considered acceptable? If wanted, should it go to
   net with the Fixes tag instead?
 - shutdown(SHUT_WR) drops the open record the same way, since tls
   has no ->shutdown hook. Worth fixing in a follow-up?

Dickson Wu's "[PATCH net v6] tls: avoid blocking sends from workqueue
context" touches the same lines and keeps the open record dropped on
close as on base. The two conflict only in adjacent declarations in
tls_sk_proto_cleanup(). On top of v6, the open record becomes a normal
queued record, so in its no-waiter contexts an unsendable tail leads
to an abortive close rather than a FIN after silently dropped data.
I have not tested the two together; happy to rebase onto it.

Testing: reproducer and the tls selftest on net-next (the new test
fails before the fix; 978/978 after), on a KASAN, lockdep and kmemleak
kernel, including close() with a full send buffer, after a peer reset
and with SO_LINGER 0. Not tested: device offload (no hardware) and
async crypto. Written with an AI coding assistant, see the
Assisted-by trailers.

Bohdan Tsap (2):
  tls: push pending open record on close
  selftests: tls: check that close() sends data queued with MSG_MORE

 net/tls/tls_main.c                | 10 ++++++++--
 tools/testing/selftests/net/tls.c | 15 +++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)

-- 
2.43.0

