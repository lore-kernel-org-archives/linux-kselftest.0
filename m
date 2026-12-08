Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758128;
	b=FRDwmIh/VdWgH5Z0UmRsko0Kj2Hc1tnybPQSgoewJd19uuPGviuV1a0//BL9EmK/btTj
	 FUgB7iLiK7Gwl1yoS9R9D+2rtlAhQFersWAzTrqUDWHib2ogaS++w19JyKyufqVkIHn1h
	 XA8eFcp4DlW/d6dUmmfjiyVEyT/ZLZ7I7fRAa5jYKhL02UCya5hAY59zCZE37ofe3FDAX
	 iV7aJfUECcu+fU2/yEDDmCQtKI9nWcf5+NNc1nudPepCaNmSPSIotFoQvVAc1SKCGyGJh
	 0o/LED0jhpy4RXJuj5Ktgf9NgPONKmJWObO/Fa70svBinIyPOqGOtGyIiIUT9kTELRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IEOGIrgGE1d4U2SwtWoXvPWROjUj+zm8tqhT5Gggv9o=;
	b=tBpbyMxTy2Pa2Zr4aWStPy/I6JY73DmMCR0Tqldhhofy5H3N375vHtjk8TTnxKQ4IsIR
	 cvJ4L8VKb4dloPwh2ZieT7TxwLbAs6r2ortbIt1ymaSg7YxGqgjUC741vJ3htl2cGKdUS
	 ami03lR5H/vt+fiZzW1MLCL/r6nmNaI3iIvwVxC9hurju2IXnfrAxUpzGcBHmophxuDkt
	 j/STLzBuuIBk6m1aVHPyKos0LcVKs0hTRIOcVSgcn+fW4W7ex9dskCcTQzUyA7Y8RIAqI
	 ltGFbwj3xWKoKMBxn8knjHNlNBRGiCUfrRlHub4X1j9BIHlMxfO62IPNGXMB8R8BWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D6tsnxqR;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DBD606A33B
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 19:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DBD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D6tsnxqR
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso88562a91.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 11:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796758127; x=1797362927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEOGIrgGE1d4U2SwtWoXvPWROjUj+zm8tqhT5Gggv9o=;
        b=D6tsnxqRmI/eEx5VkoKJkX+6omULi3uQyfpmH7Cljdx59iH8t/vShFOEArrVcqjwjY
         22oPGjF4KmFRRWI6u0rxus3oBidE1F/VpMPpQeoi9lwxNqyJD1wXCjZDKZOz1TkH2yPu
         8V1O7vHpWzWvKoqY1tau548XZ6AyoQ5N6hvUWUr2s9lO0DfkNs3PA+JOjECtjDO6L6Uj
         wHrcm9whca9paXTo1KnimTbwvpypGeoHn/vMxp32sP6JyCpL5W7B05PT9U3WXtoWP7Gn
         HjJEYpdFgCGGCnnwmyzY8waWAlj5DSXiJJBGnCe0NSlWmjPWl7sack6crrhsqRYGABP5
         0Udg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758127; x=1797362927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IEOGIrgGE1d4U2SwtWoXvPWROjUj+zm8tqhT5Gggv9o=;
        b=EEQK7jCNnL20AVXY36daDFhF6yiAnKwWTFjOVUWSlqqEM2/xjqttE5nZs6wPgq48sA
         HsMW1Z1hpG0DYGB+CZ7WLMHrxMlRr9eZqCyYZbvFRGeZ40qfITsOhOfWgbrslcfC7TSF
         KBmUDOVQojG/VA/h7un42ZqF+b0WSBsJXxDnLka0X8OD61UC+jEfW/rHxYXru44jW7Ew
         Oi6P3q5xPuY7rbiU3UI4qzaWNM8pLHf+8TFh68EWn3Xk9L3y+u51VSJYoj5ukQWHjYvO
         0p3YBYj6epq3FwyTn7K0EzYdSlYryU1TTti/tR/A2VmSPKsRRdacps5s0q9OvMTdyZxy
         WHbQ==
X-Forwarded-Encrypted: i=1; AL+hErFkBe10c8CnjXIc4eCu38ffbnPhRCAYw7TigK72NERQB72Wt0WKjfx002ehT/2+22rUhRKlzlM20VvHInzah5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVLnbdtkKBE0wHeak3jcy8jD1QRCpY9T/p9u/MsC1xKKs5IFeR
	c4OH1cHC++VsEPx0FNoXXD+ktwHUHCFTT2Ui8BONdQ9uko63XloUEUc97Ac1HP71G0gYKIT0YYR
	56mnM
X-Gm-Gg: AZFdTZdn7x1G/1+0VaSEwSl6WxXauiqs0EJ6oiay9rtegrtOrrAnLVnjk2a6Le45q07
	6Cn7cBI8RVkRyyaeGo/L+134Njwd2Pn+WNktT1p4/AKyL4qj19WgX9sotGxCd5f1Oq2xRpTndqf
	lf1/Qd8k3KpEzxvLXmkLYndNjnBcFmY83gUD/cFMjr0tD+oZ6LH8TnZpVd0I3esOPwfMrpQN75i
	VVGHhfODcRGlGXmrGnod/E1T44XWShK1KGzRgWaYadBgDuvWCCNjmiljDAIAG2YlBBbl9sGEUiP
	gCO69cPRTOXGrwY6JP7TmTxsExqxL7jx2kDEyMnOfT2elLe+CL/WBoX+gxMMHpSdGUjtf84nWcl
	FicgATlyghJMk769RiQzRtoixr/LVhar3f44E9V7oQpzeSY3sTX74PZX4zVyHEUwaf26aNVKDdr
	ny7BmifBXeOzbato5MFuVj4CYs4oF0uas+kahMbYaysMNAY/T4TjlwPBIyUY7Sw8Z1HXzn2heH4
	o8L3O1CTnRZgm51cKf+oMJCJ6dzZwL/AEnHqUKIZdUVPlislrJjeXw5iLx0XxjyFhjQe5Ic+aLP
	OBvV1dfA3r+fiyLWLHFSCdl4xBhffuJ913U9X/OWsKE=
X-Received: by 2002:a17:90b:3c81:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b86f6db0d4mr552490a91.33.1796758127172;
        Tue, 08 Dec 2026 11:28:47 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:54::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8708d1e90sm436952a91.10.2026.12.08.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:28:46 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Joe Damato <joe@dama.to>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 1/2] selftests: drv-net: netpoll_basic: report the number of polls
Date: Tue,  8 Dec 2026 11:28:37 -0800
Message-ID: <20261208192840.2808568-2-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208192840.2808568-1-joe@dama.to>
References: <20261208192840.2808568-1-joe@dama.to>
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

Print how many times netpoll_poll_dev() was called, to show how much
the test exercised the driver's netpoll path.

Signed-off-by: Joe Damato <joe@dama.to>
---
 tools/testing/selftests/drivers/net/netpoll_basic.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
index a4dc68c828cf..331cdf46edca 100755
--- a/tools/testing/selftests/drivers/net/netpoll_basic.py
+++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
@@ -290,7 +290,7 @@ def do_netpoll_flush_monitored(cfg: NetDrvEpEnv, ifname: str, target_name: str)
     do_netpoll_flush(cfg, ifname, target_name)
 
     if bpftrace_any_hit(join=True):
-        ksft_pr("netpoll_poll_dev() was called. Success")
+        ksft_pr(f"netpoll_poll_dev() was called {MAPS['hits']} times")
         return
 
     raise KsftXfailEx("netpoll_poll_dev() was not called during the test...")
-- 
2.53.1-Meta

