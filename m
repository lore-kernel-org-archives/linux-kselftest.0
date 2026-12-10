Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928533;
	b=0JJDKYCuiM+wMqMC3ZPEx2YoASx9rRai2758UgQgOMgoBSHow1K2E7/GiU6kyUUKQQbl
	 N0723QzThFKQyfzntUflUV+37bcasOy0YK51sZoxHLjSUux1McIu1enuVoy5YETiYdCO0
	 zZ4a9HssndLbJYRymjzmxp9AuGhsDX9NDWoWi5m8AJKpCbVVY3Fh0ODjaJNOEAdZCwBG3
	 nmgun6kqsLQOV+eQ2X3FWiwx8qbINULorwrihWQqJXO0ImNzMdp9nwirXx+dLxdIduPKR
	 HnqKex+daQ45Wd5HpexXyHxP/jB/ZAOaSJ+ZNUuZaYti2vJeEGR5bg+XzZaoGqs7G1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
	b=liPxWUaCtwJRDuflHgApT8h4cuF1gyGwTx2scQBH8ErQLWDLZdK0qXrW8jt/s7J9KN2N
	 XL5mkxKm3FlpuHDN/ro16Y+moLZULWT52gPw6TpzCEABO027Qg5Zq6IPsFnFyFCEveLau
	 SKRb8fIgMkvKqJdpibEliC4DvP7cA51gJrw97e/hc4eaHmiY5n8gJFg0sq2ERXF/SXIOM
	 yje0DiK6XNax8oCH8yWfR0Xtku4jJ4OsCDKoY3NePzTsZoK1FOtoY8ZcwhSi18CUa1ttO
	 VbGG/0GuKozdwke7PCigWewu+Xi/VhicNJZwVgqtmoOneb3s9McOWVqzwX0k3tSAQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fcZLptnh;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F673606A68E
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F673606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fcZLptnh
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2efe591a1f6so70635ad.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928532; x=1797533332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
        b=fcZLptnhgf8Pp56g1+arFI4IQ5zS5NgiY0s0JSvaT4OuP3xZRctJn5GEC7pfnTYbgQ
         +U8RTvSOoNG70TgVWmo7WrngFTbUXlrHJMmaNnubQZL9ovI4FW2bIRV0Sy+B3HQ9EL53
         ucI1r5805yrfpaVeYYuWAEDMfqtsNpo97VsNbATKEc2Kl9kjkO72igYFGJM/LjROAlLs
         sqwh0mOpEmg7MRdmuEpQxTr9THWGY47ERAlB/bOA4mgMRFdTc1IWkcnK6bZIQG36roOu
         gCgmVUdms9NpVoxie34gjtbQT9kKAI5cKDNofAMmCV8eX5ooWBXCBDDz2x8HwO5EBo20
         xTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928532; x=1797533332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
        b=Rf8hVgkvhorZPeGh3l7RzCdyL4jZX3mrAy2yx+vHp9/0iQiHtUEaAyjkTBzj2hEiW4
         2f9YbzF6/xX6Rnefh/+CkBXYJI+xXaBybsOHGP1NZxTSJow58B098BvYcHlZFmq6umpL
         mQYWoQIvmM7koIpuVEDCyjzR3UWSkaAU0zF2+Xgf1ui3Edq4eAwYMiF+10hf6HE2WCUx
         pTHZg1MIxKaiWH1cZUk/w8II2BNOMiLqhxwLyygxhC50Dqa92BvTp//33YCC88qQjxOY
         Ii0mwSv05qbqWtYMnxshS456oWWWSY4fG6vxq9vqvwci+IBtyfbhiRQk25AS/s1WNQqr
         ZD3w==
X-Forwarded-Encrypted: i=1; AL+hErH4Fewiu6bZu18W8pQnP2ZmS0PluKQWtlz90XRtxBPdMsJUDV1c60RBf+eNU2oi781wQSIZ53BDAu/hMKo3wfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKTYXRmGtAm561FH1M/CEL8++F1FQLu2b3kL0HKhAGfgw5d7/t
	D7vmX5dJoOSy7hroL9YLY2AxUtgi5kuqLb0m+pUNbaxxAOPK3qgtoWhOVMWUaUx+QJjM6a128Kf
	ZinJFv43BQoSAcN5iGPA5syf/CqKqqeeUkyeuZy84Ae1Cs5urOBFu
X-Gm-Gg: AZFdTZc6i/bFUYDNs089EEzZmPip9nC8NSsaoZ4rJG7NlFXHiQcwL6lBrymUwO+e6de
	UVk8nBXhc+6V0WDQAfnhQE3FfOzZRNAB9bUilPQyyRWEuIsdDZMJRbIeDv6Uie/QQQ0dhUhSqat
	iEKBg5Mdm3Hd9w45Yo4nPQDpKPGHfcYtXdQq0Fo4LwYTREXSnsDiqJreOg4Tc+coeZTnnmRJh4p
	MiVJ/LI8SSYleonCkZYBl0r03fb7VaCiDGvANHOYgOT6qjKIcGNmFVo14+PJiRwNcnPXYg3sQ5B
	KKLtALSti7e7Ze/9+8tZ9pX5+DgcYaVkD8tdIrzElcVSFBXNe6c0lPql5WP9VSMUXBczXLTrXpL
	d+aecoQ/Yg6mIHbRx3mQ=
X-Received: by 2002:a17:90b:2d07:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8ba6acd53mr523a91.28.1796928532367;
        Thu, 10 Dec 2026 10:48:52 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8ba18383asm12975a91.1.2026.12.10.10.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:52 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id AB88A400B7;
	Thu, 10 Dec 2026 11:48:51 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id A8F81DCE176; Thu, 10 Dec 2026 11:48:51 -0700 (MST)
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
Subject: [PATCH net v5 5/8] selftests: net: py: add a timeout argument to bkg()
Date: Thu, 10 Dec 2026 11:46:54 -0700
Message-ID: <20261210184843.1791918-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

Let callers override the 20-second context-exit timeout for
long-running commands.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 6863535c24f9..180d26f598c9 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -224,11 +224,12 @@ class bkg(cmd):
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
         self._exit_wait = exit_wait
         self.check_fail = fail
@@ -244,11 +245,12 @@ class bkg(cmd):
     def __exit__(self, ex_type, ex_value, ex_tb):
         # If the command already exited, process() still reports its failure.
         if ex_type is not None and self.proc.poll() is None:
-            self._reap(kill=False, timeout=20)
+            self._reap(kill=False, timeout=self.timeout)
             return
         try:
             return self.process(terminate=self.terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         except subprocess.TimeoutExpired:
             self._reap(kill=True, timeout=1)
             raise
-- 
2.50.1

