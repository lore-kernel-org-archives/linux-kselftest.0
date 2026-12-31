Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754839;
	b=oKbfR19jU7/4wBiZg4G3Mbfymfd/rhFTqQuAf74eTQcTHR4VQzvws1RchD0fC6KWVcET
	 1MI/56ynPLZVKophRrZKfi0twomT6qF7Yp4EJ2efF90+Q3Yh20+40DfZfM9lDH2RFaGvu
	 iVNOv4Sih4HgUyhtFYCYbBhQvH4fPOVKd/EoAnMm/Sqjp91uBM3UoBwJF8BPw9+XDczCg
	 5kU7l8lXDXd9mPPW+0i8w4ig5Ao+Fzaw8bHUtwyF4+OELZ8LD2uSjXEL3PeL7Y1WZLEyH
	 wh7fbF5gAepaupR3c8Sw8hhtf3AbdWdyvaU5FdvlVhQhsJi9EyeyTGzrLGfNEUvsvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
	b=Dm5y/Xqb0sTd2On85CcnaPcoVnjhb5YcHlxw4nmem8V5NInv9yL69Cukj7UtGZuYiXlx
	 mk/E2EEG8qGdQK1TgIXg2MINv/maHauUhRGiENHncudHyvaqOFQ5N1RyzL7WsWd9bydfC
	 dXfKLHH4BZGVymsNShBzhNIkMujEv0GO205LwdhrUvq0wzcMfpdG0NW+4JxylaFrtztGu
	 QpARiboZizGORAdXG3POYv8gdj/niSGJG1irJKkAJ6SD8DONeB5YYgM6dWOYG0cnKvHvh
	 0P4UdpHIYLFPspSEdEmOudn6TMjEmQ5Q1zIszFwDVmyAwY2LF3jEEtDsAX/ysTutB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KjqZ0ghM;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A321606A68A
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A321606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KjqZ0ghM
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so891231a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754837; x=1799359637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
        b=KjqZ0ghMx2ZynbkFYdBenGH+TWUxaCnnfm/3nBXSyKxO/kklJ1kBo6BQrnysm6hQYX
         8ywRyalkP/skfh+B0vp3AvppZvbhrGhGj7JmyrkznHJVzu6LKex/UhVGkv6sAjYrOrRL
         AbaxNhdB3Mw57f+RK+1XDGiop0qnHxGVBMKmpZAKhXI8MM914qDO7geHz7ELxQC21cGC
         kJx8fgBIhdmypwYXajxdqsq+IjcG7dQbe99VoItz9t4vJjBCk2XZtzTwPHt4XIUzKsIR
         Zrymzb7/A2zITDjN5OvC398xfj+d1nYZUInStlUidZZpznmdbIWL6cbn701IXti0BHlB
         MktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754837; x=1799359637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
        b=DVUAvi1354yZnU8ag5CeTNIr15rSly4KM2srW4MOnSRl7LghFGN2lmVkkGb2jwFFtA
         +u/YIC0n7HDiUyHIsm6x0j6t3JpgahUveIldn+yFGTG5RPl2d4QaTYly7xmY+TP/YYSA
         97BJAHaYpQkdCnsWPHjhWqyFcUd1O3L0o0l2G9s3jbwh6n8v7PJNWsdTVko1AHRQVLh4
         DPcxNHbajCXgbPU3Y3ZqK848T8ugiZaaMHIlYZwlogPitHQmapJuhiX3Lv/JZXpsX2Z4
         3yI34IIRYkCFX4P1fLJ35y6NDm4XSIaRyduibGoA37pgXKV4Sz7GIlIMD9O8M9ZKWxTE
         1vew==
X-Forwarded-Encrypted: i=1; AL+hErGK4P0beFuBcP1nJdfh7RrIG6bssMwAYk8Y/v5MWAaNlZvUt+Nz9G50g0gFW+AE2+grcEAMkF6pBVVB5EzYByA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6pxleYxa0Oou98wIsNjT2/4t1fsUsjvwRJHHqHbynOxZ4L3ga
	JVukGKnXPSo83JYdBaJM0wR1UV91crrVPcMe7l25Qxywfj9trU9OLSpaugGJ4zlXl3JVr+CXMfq
	UKMY3PtlTGho6O4qOr2wEvmNtIbis9rSsQO1CKw72ju+ND9SBaImh
X-Gm-Gg: AZFdTZcGrG8ggzVy0HTuyj+DapqP05Ifv/c2XPq03Axj4nvnqxHvDpcm6knH3KPdyvv
	an2v5VKRtI4GI2NytxNKfuENNlnZ/lnTVZT97q1aGPhufTQp/qslX+Pajm4UeQ9AOAa1jOcp4Qz
	rFsZUOLEVFqVeFhYgYd9XJihzO0MDZES4nX4gzVXGgJUgy7W6CgZAPAmWlclCcWuhbPnFugB8zr
	qWhPIs5lf46CJVccSrKQBqdykACkj+6mrQSj/34u0jPZOi83ymAykOGBkxGpLA3tsIvPgG7r3PK
	mG9uwnu/Y1NDUehNY4dHM17r04tSSBAdqkRiBeG/9/ljMOwza9Gdgx31bBywd74rmJJLakL1OyH
	gDQe420ReghJoGE8LPY6RW7DXC4GLWg==
X-Received: by 2002:a17:90b:48c7:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3bbbb7d40cbmr16612708a91.37.1798754837407;
        Thu, 31 Dec 2026 14:07:17 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm21841082a91.6.2026.12.31.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:17 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 89A7240576;
	Thu, 31 Dec 2026 15:07:16 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 86C70DC08EA; Thu, 31 Dec 2026 15:07:16 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v6 05/10] selftests: net: py: make the bkg() exit timeout configurable
Date: Thu, 31 Dec 2026 15:03:42 -0700
Message-ID: <20261231220634.2990932-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

Link recovery can exceed the 20-second default.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index b022a53cd26d..5cd798d569d7 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -240,11 +240,12 @@ class bkg(cmd):
     """
     def __init__(self, comm, shell=None, fail=None, expect_fail=None,
                  ns=None, host=None, exit_wait=False, ksft_ready=None,
-                 ksft_wait=None):
+                 ksft_wait=None, timeout=20):
         super().__init__(comm, background=True,
                          shell=shell, fail=fail, expect_fail=expect_fail,
                          ns=ns, host=host, ksft_ready=ksft_ready,
                          ksft_wait=ksft_wait)
+        self.timeout = timeout
         self.terminate = not exit_wait and not ksft_wait
         self.check_fail = fail
         self.expect_fail = expect_fail
@@ -260,10 +261,11 @@ class bkg(cmd):
         try:
             # Preserve the exception unless the command already exited.
             if ex_type is not None and self.proc.poll() is None:
-                self._reap(kill=False, timeout=20)
+                self._reap(kill=False, timeout=self.timeout)
                 return
             return self.process(terminate=self.terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         except (subprocess.TimeoutExpired, KeyboardInterrupt, SystemExit):
             self._reap(kill=True, timeout=1)
             raise
-- 
2.50.1

