Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928532;
	b=z/0CiwIQFO7WexqzXtLGMYG6zbVeg8OCQheid/kJ4+rtX7kbEZkcTKp6gzMlz+QI3PX5
	 RUspITMRiixH6cD5+tlMqZbCmSUEPzhSJickyoRDPqarcYcRugPhXXGkSpbgquzuW0QI1
	 qjMWOaH7/VDVFWzAmj80qaaRpyy+fyNW320VjX9APzF/yO8NHEohuSlqLtdVR7uT9FTvQ
	 nJzioGGTS91U6dadwU/KV+AOF16Pat0pjV58hqzJoD1qKzoLTigmvaGETtoEJLUrLREqT
	 944wit9ePnTiOHZYvQZB0r5j6KR5XC4EErjT8b1aRwLq1ij9m8gQExWy0n8eZ+KwHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ocQuuIFubTzHdx2mhkSoiFYjI4COlMkQkTc0zzYYRtg=;
	b=rrY+rS3PabQUpTBcO3iYRIgG/By5r1+6WIcQxrAfAgQSF01YVjy9N3usw1aZRG1kKuqe
	 Cf/+xyPLWUatT7Z8evMxzuTIsMivGcs7xuJ1mj+DjTcZMdPls9eXcxtukr6D8n4lRyu3X
	 ifQQjTKNYolixBZQNTsjjebAhRi3UuhJ944EaFa1AfEdp44Nxa6n5okLMazWm/OCPopod
	 TsW8pX/r8UHarf+V1w0/nKxxKz5dxnD5mLG2xhS7ZntV9ASrqzSfoP861NagZty/Vwviv
	 UJ+zNBZ5sd2EkzKrDQLcaC2ZjFBOIzPan/G2X1IcXEO37lI10UJxdyYLodx+R1zFg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OAfTYlNw;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AA8606A6A1
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AA8606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OAfTYlNw
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso83661a12.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928531; x=1797533331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocQuuIFubTzHdx2mhkSoiFYjI4COlMkQkTc0zzYYRtg=;
        b=OAfTYlNwq99nMk6rqRW1sr2BcTRqIyC/POthJn43FSOP4PBTkKH/zfIaDJ1DdlNG36
         JkHnJnIyoiqoEzxHAUbdSaSX1evBUYS9PnGY3edPFVfNEUUHdPxyI86PLyKfMkRA+xD3
         gFeqTmX2yLLkl9FePsgXBSzIacjygjRSSBHEf0feZPI34XcJ+mJpJOfQk7DbfczWS1ud
         keNDW43uJADTTxIDFAcR19kH+2Sl4bmIsXoC/VSw/JrirXCS2yVGZ+8f6uqrT0O0aXmV
         89dZNUVepGMNIKX1oqOFPlN5qwgkvKT9hPiLvO2p/WQRr1LRF9g4TMwCvOQLT8GsWkZT
         5ElQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928531; x=1797533331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ocQuuIFubTzHdx2mhkSoiFYjI4COlMkQkTc0zzYYRtg=;
        b=CJt3LvXWSmnWSIJQLHZW8Peh4TEqf4BXhlJVMckWJxnG4FsRIg7grinPSqXMgikLpI
         yCuBvTvlg7Dwp8JJullyEFlORLecyNMSzUcwKOTV8Pfeqrurxsyp4RRlEeBLfzpA11Pc
         jALLWRRbLc+z3rSLP8/Xoaipak2neAhiqqCuQZ7K29MeJOx5vA0OrACHouHFTFMBLRDp
         rvTyYdiBfjEiVJw0jxkDC0keewM67shdmGQtinYjpv7qHtjghj5G7vVm1EKXOOlRGrSQ
         Z1A+d1zjez25U3CdMr53iw7gD+3WO25+LeVJ857Tnw0s6XFxCj2BlKVpI7Khfns62F1/
         tsDQ==
X-Forwarded-Encrypted: i=1; AL+hErGDnA0+p8qHzx8vJ3q2p9Y6/fg15J0mmbaohB3CRKINN+LR6umWY24ygcKUFpjLBANpqOx1aLQ68KoVbO5eQ0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NnccWWeKIDB+ayVxzWCpYPcw8JJTKDnxOVqllVNz/DCa9coqB
	x+pn0YrlKqNksfm0bUMS7vlJaFnTGTDdu5ecPvFHGv/CNi0zlsMh2qxiR6WWsoJcT2SzfonFIPh
	VLxLhdtMgtAzF8kjTqVWtyUWGbOwsA7dXAsXn32rlYrZn/bGlU7Ed
X-Gm-Gg: AZFdTZeQummV/78HnByzi+DZEysndzRz8J+inGBfE5tWo0dQI7z+7IMHnmuo4eEsZVf
	cBIvciVV4CQbyv1LiYoSkqibC35H+HobvS4vGKp5u5+whbzFx3RMBrRG75VaLuSoZTXIKpm2JHg
	UNxqfVjGJSKjU+ralhq4PFDQ2thXMaM63eospxxdUO3ee9r907CiVPtYl6XEA08VPaaKU3a5EOm
	HKrm87Q1tItAMYi9Q8I4kLCwZfpjNFM4QB9AsJlR4pJQKB6yXcQjzF//P3PL068fBcOVDbsyE94
	4EcgFxGw7hhyH5MYJ7DRdvwuTenat+DhnxEo2taPaPxHE31Ir7WimJzFC3Q1vf5+aCvgW3Hc2/k
	zLsAN5+0HQiHcHia/h3Y=
X-Received: by 2002:a05:6a20:6a20:b0:3f9:b4c0:d3cd with SMTP id adf61e73a8af0-41f31273e67mr122358637.20.1796928531260;
        Thu, 10 Dec 2026 10:48:51 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce1746c0afbsm34267a12.11.2026.12.10.10.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:51 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id A0AC2400B7;
	Thu, 10 Dec 2026 11:48:50 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 9C7DCDCE176; Thu, 10 Dec 2026 11:48:50 -0700 (MST)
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
Subject: [PATCH net v5 4/8] selftests: net: py: reap commands that fail to report ready
Date: Thu, 10 Dec 2026 11:46:53 -0700
Message-ID: <20261210184843.1791918-5-rjethwani@purestorage.com>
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

A TLS bond test left its helper running when it failed to report ready.
A bkg() context can also leave a child behind if it times out on exit.

Kill a command that times out before reporting ready. On ready-pipe
EOF or an aborted context, send SIGTERM and escalate to SIGKILL if
needed. If normal context exit times out, kill and reap the child
before re-raising TimeoutExpired. Bound the wait for output because
descendants can keep the pipes open.

Do not resume a command being stopped. Reap it before closing the
ksft_wait pipe, since EOF releases the waiter. If a command exits
before resume, collect its status and output despite EPIPE. Use poll()
for readiness so file descriptors at or above FD_SETSIZE work too.

Tested normal exit with a sleeping child: the original timeout still
propagates, but the child is now reaped and the wait FD closed.

Fixes: 71477137994f ("selftests: drv-net: add a way to wait for a local process")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 78 +++++++++++++++++----
 1 file changed, 63 insertions(+), 15 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 1727bc418073..6863535c24f9 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -28,8 +28,10 @@ class CmdExitZeroFailure(CmdExitFailure):
 
 
 def fd_read_timeout(fd, timeout):
-    rlist, _, _ = select.select([fd], [], [], timeout)
-    if rlist:
+    # select() rejects FDs >= FD_SETSIZE.
+    poller = select.poll()
+    poller.register(fd, select.POLLIN)
+    if poller.poll(None if timeout is None else timeout * 1000):
         return os.read(fd, 1024)
     raise TimeoutError("Timeout waiting for fd read")
 
@@ -91,20 +93,58 @@ class cmd:
                 os.close(wait_fd)
             if ksft_ready is not None:
                 os.close(ready_fd)
-                msg = fd_read_timeout(rfd, ksft_wait)
-                os.close(rfd)
+                timed_out = False
+                try:
+                    msg = fd_read_timeout(rfd, ksft_wait)
+                except TimeoutError:
+                    msg = None
+                    timed_out = True
+                finally:
+                    os.close(rfd)
                 if not msg:
-                    terminate = self.proc.poll() is None
-                    self._process_terminate(terminate=terminate, timeout=1)
+                    self._reap(kill=timed_out, timeout=1)
                     raise CmdInitFailure("Did not receive ready message", self)
         if not background:
             self.process(terminate=False, fail=fail, expect_fail=expect_fail,
                          timeout=timeout)
 
+    def _reap(self, kill, timeout):
+        """Reap without resuming the command or masking the original exception.
+
+        Descendants may hold the output pipes open after the command exits,
+        so bound the wait for output, not the wait for the command.
+        """
+        if self.proc.poll() is None:
+            if kill:
+                self.proc.kill()
+            else:
+                self.proc.terminate()
+        try:
+            stdout, stderr = self.proc.communicate(timeout=timeout)
+        except subprocess.TimeoutExpired:
+            self.proc.kill()
+            try:
+                stdout, stderr = self.proc.communicate(timeout=1)
+            except subprocess.TimeoutExpired as e:
+                stdout, stderr = e.stdout or b"", e.stderr or b""
+        self.stdout = stdout.decode("utf-8", "replace")
+        self.stderr = stderr.decode("utf-8", "replace")
+        self.proc.stdout.close()
+        self.proc.stderr.close()
+        self.ret = self.proc.wait()
+        self._close_term_fd()
+
+    def _close_term_fd(self):
+        """Call only after reaping: EOF resumes a helper in ksft_wait()."""
+        if self.ksft_term_fd:
+            os.close(self.ksft_term_fd)
+            self.ksft_term_fd = None
+
     def _process_terminate(self, terminate, timeout):
         if terminate:
             self.proc.terminate()
         stdout, stderr = self.proc.communicate(timeout=timeout)
+        self._close_term_fd()
         self.stdout = stdout.decode("utf-8")
         self.stderr = stderr.decode("utf-8")
         self.proc.stdout.close()
@@ -117,8 +157,13 @@ class cmd:
         if fail is None:
             fail = not terminate
 
-        if self.ksft_term_fd:
-            os.write(self.ksft_term_fd, b"1")
+        # A resume byte could let the command run before SIGTERM arrives.
+        if self.ksft_term_fd and not terminate:
+            try:
+                os.write(self.ksft_term_fd, b"1")
+            except BrokenPipeError:
+                # The command exited before resume; collect its status below.
+                pass
 
         stdout, stderr = self._process_terminate(terminate=terminate,
                                                  timeout=timeout)
@@ -197,13 +242,16 @@ class bkg(cmd):
         return self
 
     def __exit__(self, ex_type, ex_value, ex_tb):
-        terminate = self.terminate
-        # Force termination on exception, but only if bkg() didn't already exit
-        # since forcing termination silences failures with fail=None
-        if self.proc.poll() is None:
-            terminate = terminate or (self._exit_wait and ex_type is not None)
-        return self.process(terminate=terminate, fail=self.check_fail,
-                            expect_fail=self.expect_fail)
+        # If the command already exited, process() still reports its failure.
+        if ex_type is not None and self.proc.poll() is None:
+            self._reap(kill=False, timeout=20)
+            return
+        try:
+            return self.process(terminate=self.terminate, fail=self.check_fail,
+                                expect_fail=self.expect_fail)
+        except subprocess.TimeoutExpired:
+            self._reap(kill=True, timeout=1)
+            raise
 
 
 GLOBAL_DEFER_QUEUE = []
-- 
2.50.1

