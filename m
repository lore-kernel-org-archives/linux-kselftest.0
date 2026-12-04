Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428615;
	b=mY62/uCu/mUann/M3d/5MPL/8r57gPKI/FDSpJwyoWsg9ErAY6RTR/tMjREg5GJybcqO
	 JvVn+FDTcY1VFibDYXZ9N4IPZOf3h0ay4R+fjRkFMKvCIJkSG3iV79ZQ8z2u8hDd9wXqR
	 pQLVRUjgrk+LD4RffDAcLV3/8LSlEa5mIsKcJt3xe7oW4TyyGvHM4POINvtw9MF/WA48f
	 6JXiVro33UWhnL14kOJsMEQE0rmsYChn54EmgASfSOlU3/jeGPVDlXPWr8SMC121B1w3f
	 Fp0wuxoK/MriNnbY9cWPAJeXA3QDJbASiaRACvObQxbXCKErJih7aoo+ef8zPZx4vbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LDsgjiS9Gg/Tm+d05AfDkDvxJyirchilfuco3ArnlCw=;
	b=lds8rflpfo3Kh6Xn4RxKdjj0cV1jvh6Q5NTY5dpz+MzkPNUxZYaS/JgXUcGyGjr4Wu27
	 IaR7lPAgQ2CCntXZRJ1L9SU94diTR0SKnj+gzEvPKJq1HQX2INfikhR1Cylw/0ok3wHeR
	 SAjUGHnsSCRWs84Ygqhb5gqAVV+wdNBFjzbqfmHkTyJz9uF8n2gsAQ+ZzyeWzcD7J+hv4
	 a1JyQ454RFSuAVMzC0TY0xFYhfc/SkWvVHQNkOIvJvfzfCx1JHeyQr+LXUAn/LhCrCmuf
	 i/G/rjo5V2z/oCOsmICgE8dOWUVYQ71GqJUtDV+/NuqIedowPOu5JgzuPnR+ynVwknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Kjjv6gjY;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D143606A33E
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D143606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Kjjv6gjY
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso778455a91.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796428614; x=1797033414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDsgjiS9Gg/Tm+d05AfDkDvxJyirchilfuco3ArnlCw=;
        b=Kjjv6gjYFObplhmLQdXvIt7LoG5qWgfyprLebhObLoSFsOVoBezvY37OFlAPz+r1bx
         HVK8qGqaTplt8vJCzkFqGZ7wlUWl+SlYUF8uoh7EchTpIpsGHAa5B57m/UgUTT2BQGE/
         SadSBJdF6tk3s2sVgZ5nK0YCJMFSDmaYUvzWIgkERHuNF8qnhZNgMRP1CludkhLD+86N
         UHSHuN3R4ztABGCW0DOSp7iqoT3CmKjGdv3GnmyLbl+C9VKmqgOitRovTJ6Z8ZUMwzZ+
         J0LUNj+kY02UwCtcun5uwdNgCJxJkEm48NgIKVjQ6/KsVH1U9APMoygDgtz1flx95aH7
         SmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428614; x=1797033414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDsgjiS9Gg/Tm+d05AfDkDvxJyirchilfuco3ArnlCw=;
        b=g+Z1tM9RO7sfAeDgaPUWTAhRkZs52k01TtGSFVYo7oFdED3PUkyXN3O55CzsvK5vk+
         KslUiF8AFiJl/eEKIJEQJV6qMMywsUzQvSNuT8s+stQIN/FAgOgC6rEhTq1OLuY3uQ/G
         1tlJXxNDLA2xvZDtxHiGg7Bcw5yMAaxAAyySVzjoLkcc2+i873d904ImUwj1UQkkT6Nc
         5L+nR2xWYv2iXCP5VxxDV6DYs+1eJbnYYyfJGgE/aiG/1wckO31/0FieVQGfUyCDyF0I
         SIgA0LSTwOrVeYK+YW1YVjc785OpVCkDlJMHzriJn+BMsjnSe8gXOcuJ1RZNeOcp1Ph4
         dEYQ==
X-Forwarded-Encrypted: i=1; AL+hErGBggtM3Xm/y1NqF6NETsFD7S8qmeg22DERKtJ6AP+RndQpnH7+zlgEoaBA6lizmBGTCNjRgDNkB7wgMvQHAeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqCk52PmjGpSJCwBzCT8eDMDESjIsJ3I1xW5I9iq+P+3dxCN1Z
	BPRHNY2tU0FczXBWVMSK5WIWa9lFAX3VIQ324G1nKNnb0TqWFnnTJy1Oog4/RSEoNKuGOyIoESQ
	NC6nmFa0ec1BD51kmraRoA2qT2pVBlDOS2D31
X-Gm-Gg: AZFdTZfJHFF6dNtOmRlRkr+MARtM3xBaJiOMqC1TFjavu/4j9MmEUEzUsfreaqJbh7w
	8jx4q36RAx5MGd0+ycjNdu9O6ApumJIKq1dmP4VTTOYEpnkeoi4rDVpqHVx6BQwkDTn4Zx3C52W
	VtChQ6buXrRnHfJRZE18fxLXoq+UdXcEEmQPrXoxlUPeJw+pn+5SPrLg4SnowoGjbQmVM9Eh3yR
	kvY+QREqm4N497lST3FINuVoS2/TuAvt76DFBTGKFZdPzZViewAghzEY6w7+hca6IynCBXj43CO
	7qVfgniINhTInZruDnhsgKFOjhPrzN4A/6wA4XxYkUzSPESC5ukx/HzjyPmNz1m0y1tMG5VfjGD
	8ViKOcRY5K22g7C38qLcehqI9czmdlfF1s3A=
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr3185816a91.10.1796428613749;
        Fri, 04 Dec 2026 15:56:53 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc55a30sm2492289a91.7.2026.12.04.15.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:56:53 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 1DDD6400F2;
	Fri,  4 Dec 2026 16:56:53 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 1B7F5DCE140; Fri,  4 Dec 2026 16:56:53 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Rishikesh Jethwani <rjethwani@purestorage.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v3 6/9] selftests: net: py: add a timeout argument to bkg()
Date: Fri,  4 Dec 2026 16:53:53 -0700
Message-ID: <20261204235642.36653-7-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204235642.36653-1-rjethwani@purestorage.com>
References: <20261204235642.36653-1-rjethwani@purestorage.com>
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
long-running commands. None waits indefinitely on normal exit, but
gives a readiness-enabled command one second to exit on cancellation.
An explicit zero still means no grace period.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 9edfc4f88621..1db7a21db642 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -274,7 +274,11 @@ class cmd:
             if self.proc.poll() is None:
                 if terminate:
                     self._kill_group(signal.SIGTERM)
-                self._drain_until_exit((out, err), timeout=timeout)
+                # None waits forever elsewhere; cleanup must end. Not
+                # "timeout or 1", which would change an explicit 0.
+                self._drain_until_exit((out, err),
+                                       timeout=1 if timeout is None
+                                       else timeout)
             self._collect_reaped(out, err)
 
     def _collect_reaped(self, out, err):
@@ -385,11 +389,12 @@ class bkg(cmd):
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
@@ -410,15 +415,18 @@ class bkg(cmd):
             terminate = terminate or (self._exit_wait and ex_type is not None)
         if ex_type is None:
             return self.process(terminate=terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         # Cancelled, e.g. by Ctrl-C: stop the command and what it started,
         # without replacing the exception in flight.
         if self._own_pgrp:
-            self._cleanup_quietly(self._reap_cancelled, terminate, 20)
+            self._cleanup_quietly(self._reap_cancelled, terminate,
+                                  self.timeout)
         else:
             self._cleanup_quietly(self.process, terminate=terminate,
                                   fail=self.check_fail,
-                                  expect_fail=self.expect_fail)
+                                  expect_fail=self.expect_fail,
+                                  timeout=self.timeout)
         return None
 
 
-- 
2.50.1

