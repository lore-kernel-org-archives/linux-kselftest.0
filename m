Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754838;
	b=NLG9TKKAmduroneb3uBa//wByKVAvBmFkFTCCHuy/5UWhrX2c7XRl5w6iEjwNdL2qX+Y
	 2wJgad8G62fp41SvZMa+5to6xAixNP5NAZdcUAHe4s3q5NFm0c+7GzVnxzCGf44/XalIr
	 2P+RbgSaGqWVjbAkiPLGou+W6KvRKL/0NHyVUGxKgQX3xVEdoXS3ptwxBvQ2SwLNd8YfT
	 sBiovlG3K54KkMFUum/3IzYoxqQ5N+wUaBX+lCRNHuf+kM5eJuf2jRDcAQp0+UL/xpOgo
	 Z7VZz3pJvrZj7AV6xnfiFWpBUZgHxv9V3uGLoJ2bKYpu7YhhA4hEQPZC2rrdYQoyIlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aTXQKM+6bcIMwlvouJIFd+IhvELhqftTwWXCWErfPTc=;
	b=AlJoxSp0r7s0hBghaKyNSXTntZFhoVglu81pl4SJcJGsUINBC7orHRbvuyg3uC85O0eK
	 M+7lfbvuC+Zh/mG/x9sKsPu5trkTt+vYOysxMdjWPrP40iddBisKCgHAnlEPFPb9mRm5n
	 71qX3aQJxbMddz+VS4bKR7tOdJaxYuh1C6IFHeLmDV8vPxpTL7tVQ/kyRRw4bXInVNYyD
	 IU/xUU3aPtsOZqeHss2P6Sl7FdftDA7K2EP6Tg77LfOv05jRXvWqf5gaBS9crvAdUkiIc
	 4tfyUPkjFvPTl4SQQcK0xGvwmDnmjat5ZYL2WUH2lknLL8WdFu8LArrCRstOYkjLZcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fxqjm6Ts;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32221606A688
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32221606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fxqjm6Ts
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f8418cf993so27075795ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754836; x=1799359636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTXQKM+6bcIMwlvouJIFd+IhvELhqftTwWXCWErfPTc=;
        b=fxqjm6TsK1rsArpUmp6yx7JEqUKz4Un0we10X8J72SpA221A7IuL9mPuGwKTR4i+0d
         1AZRmCpTAa3Cs+BTHyQV1ZZor1iT76mIUNDFJmW9IRaB7OGWQ8auTzLmBXcYTCbdS+65
         0DFor9pfUMd/SfKPMuLEheJ96vrLb/OBku3SOl2P6pKgOvaIuWILIQeOhZhS6sLE9X6b
         9uR38bNlBGzvHamxYav1lQf5T9vKdHiqOfN6CWAcw/6Gz2tXN5dErrCWwfLc5GMcbZrG
         bHlKd7lLLcRRPUAYG3WLASVVubN5riy+tub11FHlrqpVnprO64qwM7PBxk2iUGbiRvCA
         XLcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754836; x=1799359636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTXQKM+6bcIMwlvouJIFd+IhvELhqftTwWXCWErfPTc=;
        b=z4McQabJQ9qFWRrX2x3ETdzh5Wd1F5LbrlJU0ghcdhLIuZYzM6d81s/VrocLANiOPM
         I/9PFWOJpJD71SPjhsjcSDsMeXFD3mxMKwXkCNCu6o46YSzTPrXv0ENEzGU1y0zu7Yrj
         vsKQD6Wo/fcf24KASeXaI8RTi/a90EiANcYBlgrlHVL9d3EXkQyzQKMmK9aobtDPwSFD
         CpGJZ22PaoZLCN171yQBqIWD5ZlDzKXEymmfLieOsNoLfzSB9y5rGnlsPyZ2A7gwvLOW
         usv8qpKMAxAk78yLH9EOdt5NQCiwRfYAhAw2znf0BlG8lhk+pGU+NlXikQJ4pkNktOFv
         2tCg==
X-Forwarded-Encrypted: i=1; AL+hErEMniYMWhhrdoPI/Mb54FZlvahjFvmat9H3UteAWA9lPILVYKhVqXsSguz1oGlspMZJ7nTugiKToeSph2AqFQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4MJs3/Tol1Q+NIO6RZX9Vhwx9WWWbjbeNIj1J9tICjirbtDYf
	d6Nlo5/U2Tj1QgtCWp7kWi18Rin/2kzp9ifgv4+PUacfmAAkRWgxphhvVcrn6zV3FNMR3mzxuzu
	MK1IwHrZ2Pj16nUGYNrCq5f6JQE/87RL+7UtGf5MTC0/EU/ew2t+F
X-Gm-Gg: AZFdTZd7DYpkOFJtsYy1EsPuhx2b+ty0tCn0iIlKF7y0lWiY2tflAZ/0GBVwWG64Cre
	z9/qD4mgO7vn9A85pOTkBema6hfKqrpHCu+Lu5skA1TVr2DjMX50G6h3ffkRvqew/AK46kzzO70
	BnXbVHTSMSAF5YkIWUu58r8xlS9SteqlQQylu7VqxjDrfDRUuA3Cj1+1JsiJolmxDDb1PVhOlOf
	KwxB0f0t019gGyYTbpnzJWup9fKoAFH6btNv9LurzSbS4aZ4alr+3ETc0QLS4ot47jSeIiREYiB
	WGGypZHuRgJWCbb/2bVQuTwUC0TcmCtp5wDFO4bdEnPFTqF41pTVykkm6wu7rIWOwZ9BYBxKrcu
	RbNB+9Ppt0ojWz1PtilN0CcDOAU6Bng==
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr278759505ad.7.1798754836462;
        Thu, 31 Dec 2026 14:07:16 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f75fd67c68sm10768995ad.19.2026.12.31.14.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:16 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 21C4A40115;
	Thu, 31 Dec 2026 15:07:15 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 1F6F8DC08EA; Thu, 31 Dec 2026 15:07:15 -0700 (MST)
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
Subject: [PATCH net v6 04/10] selftests: net: py: reap helpers on readiness and exit failures
Date: Thu, 31 Dec 2026 15:03:41 -0700
Message-ID: <20261231220634.2990932-5-rjethwani@purestorage.com>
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

A TLS bond test left a helper running when it failed to report ready.
bkg() can also leave a child behind if context exit times out.

Kill and reap the child on timeout. On ready-pipe EOF or an aborted
context, try SIGTERM first. Bound cleanup even if the child is stuck
in the kernel or descendants hold its output pipes open.

Do not resume a helper during teardown: both a byte and EOF release
ksft_wait(). If the helper exits before resume, collect its status
despite EPIPE. Use poll() for ready FDs at or above FD_SETSIZE.

With a sleeping child, context exit still raised TimeoutExpired but
reaped the child and closed the wait FD.

Fixes: 71477137994f ("selftests: drv-net: add a way to wait for a local process")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 98 +++++++++++++++++----
 1 file changed, 79 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 72c5af28cc7e..b022a53cd26d 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -27,9 +27,17 @@ class CmdExitZeroFailure(CmdExitFailure):
     """ Command succeeded (returned zero exit code), but expected failure. """
 
 
+def _check_wait_timeout(timeout):
+    if timeout is not None and timeout < 0:
+        raise ValueError("timeout must be non-negative")
+
+
 def fd_read_timeout(fd, timeout):
-    rlist, _, _ = select.select([fd], [], [], timeout)
-    if rlist:
+    _check_wait_timeout(timeout)
+    # select() rejects FDs >= FD_SETSIZE.
+    poller = select.poll()
+    poller.register(fd, select.POLLIN)
+    if poller.poll(None if timeout is None else timeout * 1000):
         return os.read(fd, 1024)
     raise TimeoutError("Timeout waiting for fd read")
 
@@ -75,6 +83,7 @@ class cmd:
             pass_fds = []
             env = os.environ.copy()
             if ksft_wait is not None:
+                _check_wait_timeout(ksft_wait)
                 wait_fd, self.ksft_term_fd = os.pipe()
                 pass_fds.append(wait_fd)
                 env["KSFT_WAIT_FD"]  = str(wait_fd)
@@ -91,23 +100,67 @@ class cmd:
                 os.close(wait_fd)
             if ksft_ready is not None:
                 os.close(ready_fd)
-                msg = fd_read_timeout(rfd, ksft_wait)
-                os.close(rfd)
+                try:
+                    msg = fd_read_timeout(rfd, ksft_wait)
+                    if not msg:
+                        self._reap(kill=False, timeout=1)
+                except TimeoutError:
+                    msg = None
+                    self._reap(kill=True, timeout=1)
+                except (KeyboardInterrupt, SystemExit):
+                    self._reap(kill=True, timeout=1)
+                    raise
+                finally:
+                    os.close(rfd)
                 if not msg:
-                    terminate = self.proc.poll() is None
-                    self._process_terminate(terminate=terminate, timeout=1)
                     raise CmdInitFailure("Did not receive ready message", self)
         if not background:
             self.process(terminate=False, fail=fail, expect_fail=expect_fail,
                          timeout=timeout)
 
+    def _reap(self, kill, timeout):
+        """Reap without releasing a helper waiting in ksft_wait().
+
+        Bound waits: descendants may hold pipes open and a stuck task
+        may not exit even after SIGKILL.
+        """
+        if self.proc.poll() is None:
+            if kill:
+                self.proc.kill()
+            else:
+                self.proc.terminate()
+        try:
+            stdout, stderr = self.proc.communicate(timeout=timeout)
+        except subprocess.TimeoutExpired as e:
+            stdout, stderr = e.stdout or b"", e.stderr or b""
+            self.proc.kill()
+            try:
+                self.proc.wait(timeout=1)
+            except subprocess.TimeoutExpired:
+                pass
+            if self.proc.returncode is not None:
+                try:
+                    stdout, stderr = self.proc.communicate(timeout=1)
+                except subprocess.TimeoutExpired as e:
+                    stdout, stderr = e.stdout or b"", e.stderr or b""
+        self.stdout = stdout.decode("utf-8", "replace")
+        self.stderr = stderr.decode("utf-8", "replace")
+        self.proc.stdout.close()
+        self.proc.stderr.close()
+        self.ret = self.proc.returncode
+        self._close_term_fd()
+
+    def _close_term_fd(self):
+        """EOF resumes a helper in ksft_wait()."""
+        if self.ksft_term_fd is not None:
+            os.close(self.ksft_term_fd)
+            self.ksft_term_fd = None
+
     def _process_terminate(self, terminate, timeout):
         if terminate:
             self.proc.terminate()
         stdout, stderr = self.proc.communicate(timeout=timeout)
-        if self.ksft_term_fd is not None:
-            os.close(self.ksft_term_fd)
-            self.ksft_term_fd = None
+        self._close_term_fd()
         self.stdout = stdout.decode("utf-8")
         self.stderr = stderr.decode("utf-8")
         self.proc.stdout.close()
@@ -120,8 +173,13 @@ class cmd:
         if fail is None:
             fail = not terminate
 
-        if self.ksft_term_fd:
-            os.write(self.ksft_term_fd, b"1")
+        # A resume byte can race SIGTERM.
+        if self.ksft_term_fd and not terminate:
+            try:
+                os.write(self.ksft_term_fd, b"1")
+            except BrokenPipeError:
+                # Still collect the child's exit status.
+                pass
 
         stdout, stderr = self._process_terminate(terminate=terminate,
                                                  timeout=timeout)
@@ -188,7 +246,6 @@ class bkg(cmd):
                          ns=ns, host=host, ksft_ready=ksft_ready,
                          ksft_wait=ksft_wait)
         self.terminate = not exit_wait and not ksft_wait
-        self._exit_wait = exit_wait
         self.check_fail = fail
         self.expect_fail = expect_fail
 
@@ -200,13 +257,16 @@ class bkg(cmd):
         return self
 
     def __exit__(self, ex_type, ex_value, ex_tb):
-        terminate = self.terminate
-        # Force termination on exception, but only if bkg() didn't already exit
-        # since forcing termination silences failures with fail=None
-        if self.proc.poll() is None:
-            terminate = terminate or (self._exit_wait and ex_type is not None)
-        return self.process(terminate=terminate, fail=self.check_fail,
-                            expect_fail=self.expect_fail)
+        try:
+            # Preserve the exception unless the command already exited.
+            if ex_type is not None and self.proc.poll() is None:
+                self._reap(kill=False, timeout=20)
+                return
+            return self.process(terminate=self.terminate, fail=self.check_fail,
+                                expect_fail=self.expect_fail)
+        except (subprocess.TimeoutExpired, KeyboardInterrupt, SystemExit):
+            self._reap(kill=True, timeout=1)
+            raise
 
 
 GLOBAL_DEFER_QUEUE = []
-- 
2.50.1

