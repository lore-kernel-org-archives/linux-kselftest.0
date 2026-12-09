Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785401;
	b=vDLKXALX+uVLqwxjvT7hb/SZXTvLdn16lqsjftiOklUOLuamI+ududDZlwqxcY5udexX
	 1HShuoq1MgNVBzBO7cOht1IysCYVHzlP0yi4Pe1DV/BVvV4SAgFaoDQPtmNDm12YQMFfN
	 1RDBGhtkBj/csDOfhFkMSnMKc2iBAykGDCeasXhfyor3BLxxDUUu+oLZjxBUuXeOwVaU6
	 UV86frz1FNHVCL83u4McmTve6Cs0bI/WhFQ3a6MjKCAISjPh15zqLByvB4hoV+8OVboW+
	 l9yL4my14j0jqKTC90h3jyFOQskcC0TMY04xXzIaAGNeZWc6jCLb5NGlsInoq+NDzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rFjjCqOZ1ic5ghYbE+PyCDMaligQiwYf4kx3NEu7c0g=;
	b=Zva/fl6H+SAmafDzExbOb7OOzyeQ9EViufdkWO1Z4Z8WPa2DpKwxBJzPqw38Tu/Gd3lB
	 T/zK9eRit53YC1Ae0IyKCfpr8BSjrPuAnzCwa9jG2aGvVPhf4xdrUNbH4kTeU71Ex9hbm
	 gXl2rCoT3DXk+UBAceXdW8ByJWJbyy5HhepeUV0ULmpqfyE8FqDU+OS7/1P6jGpMO8LnW
	 wurggT1NE/ZB3YPB69YynTEcd1jOQaWH/FltGVODPjG477yO1oxxBkDERCLvnnvso6Zyg
	 OOO2dsxt5Y8Pey4oG2YIMx9XC3oB8qnambqDfOnJoDZjO96XT5ecWameMGrhaLt1brg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=A1N67lSc;
	arc=none smtp.remote-ip=209.85.210.97
Received: from mail-ot1-f97.google.com (mail-ot1-f97.google.com [209.85.210.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB98606A6A4
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB98606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=A1N67lSc
Received: by mail-ot1-f97.google.com with SMTP id 46e09a7af769-86443cedf93so5782a34.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785399; x=1797390199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFjjCqOZ1ic5ghYbE+PyCDMaligQiwYf4kx3NEu7c0g=;
        b=A1N67lSceok/EyC/Iepiv+U3rB+dcBs7zS8cnYsETORcRXEgEdc/ARocDdoxs1iQcb
         /X4su3V+9u9U60BiloGCtxXd1fE98JsKA0xHFDLP/5NyY80tdWv1qLNX93HNPYbLU6US
         DB8jPMoNUnDKJV5qQkNdq8jXNV5eFazHmr270dgkcvZSte24schpYlhfTlUa2mq4BNa8
         bOU64Ylb1g0/Uv4OuQJxYas44qjutWGxhoBiI8ioiw+YAebY4Qwjg6Q3IACtpGsjweEn
         1+k5ouTq8JGnG5DM5rFIGmcpL2eIz+I95hiJtfWYm/dNSn7HPLnbB71Jdaz/u2kJY/lS
         D5Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785399; x=1797390199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFjjCqOZ1ic5ghYbE+PyCDMaligQiwYf4kx3NEu7c0g=;
        b=k1uwCaev6ETYAEWY7UiGdubszoaBVfN8nWIRbnvpmVLoi8q+p3CyOuM86Lyd/MAYpW
         u7BbQuNyc8UcHaTRcGjKFbgr+1jsV1JgnlOC/lk5jOzbYWKQIt2bqb/ptna6UVd0/gQs
         FQEMMzl7l0xDa3gZTr+Mto0g6P4cy/r8Us5yoG5r+IiaZeVtat4K2NpNGEsr+EU31//4
         qpK7F0sJvM4UooGBP8i+Y4mXHpH/QX5uGbwzJ2uRUWMZX6SBNlLGAGthhptbp+fOfiob
         iiLahb3Ph7DQo1f+/YWeN08LfkXLEPN07ozJRniMzu/RICivBo7jpIRnkJvvyXbsu0Ub
         NkhQ==
X-Forwarded-Encrypted: i=1; AL+hErFL8MP26tyuaUedEkp5VrYXDJGTlq+HqkYdjYk/XeXD6nEu77Ec+xM4J/GG7GT5GO/B6FqDeDvLanaAD7+5h6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jiz1mKiDLKfS0XI47Tiadvj+gbuvoxsCORYNcTeIjc4izL+Pm
	zzqHso5TaP/mheaXcKQwDuy/G+U9WoWmCU/+7pMIUXuykbwVIvZs/JSEfjTGw9NN6HlEacrmEip
	7h67N30GgF+ZMsetNe/v/pviCmiA6OlMOQltA
X-Gm-Gg: AZFdTZcLb/scEdLG5O8DxKELTz6DSp5BX5Uv9yiC1ykn7a3yvLvAqc4vDbSiuC5D6K8
	lbncT8JN1IAwJVF9lsv6zNgTPq1qjx8fyaG35f47qOLUxgSHXJh+5K0Y8dGPvQ3mIZiTZCGMJFL
	XA83KNfpUVybUI/JgnhC/0HjoirparuLt9anR/u9WXXxm6NPO4bAzcgxTTN43LG5iGGbtzi2M9x
	G8tirTNxn3UJV4+6yuB1sQum07yai+78I88XkzY1XNxA1oBVfEZ0t3+kw2KOAVB+fI6ZV+WTkcG
	HyrTK9gonGEdJm2JjXoOYdm7r7RNK2YjaSbyaKJ7J1iYO21jhOoudqRBdRiib0SzqZyLw/pM0/u
	W4jxbrH317L8ptSfYZOTr
X-Received: by 2002:a05:6830:3e03:b0:861:57d6:b2d8 with SMTP id 46e09a7af769-8643c312fbamr1049982a34.15.1796785399474;
        Tue, 08 Dec 2026 19:03:19 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8643d940144sm5084a34.8.2026.12.08.19.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:19 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 872D740117;
	Tue,  8 Dec 2026 20:03:18 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 84510DCE148; Tue,  8 Dec 2026 20:03:18 -0700 (MST)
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
Subject: [PATCH net v4 4/7] selftests: net: py: reap commands that fail to report ready
Date: Tue,  8 Dec 2026 20:01:14 -0700
Message-ID: <20261209030310.1207320-5-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

A command that never reports ready gets SIGTERM and a one-second
communicate(). If it ignores SIGTERM, TimeoutExpired escapes and
leaves it running with its pipes and the ksft_wait FD open.

When the readiness wait times out, SIGKILL the command: it may ignore
SIGTERM. When it closes the ready FD instead, send SIGTERM as before,
then SIGKILL after one second. Bound the wait for output: something it
started can keep the pipes open after it exits. Close the ksft_wait
pipe only after the command is reaped, so that EOF on it does not
resume a helper paused in ksft_wait().

Likewise in process(): close the pipe once the command is reaped, which
it never did, and do not write the resume byte to a command it is about
to terminate, as bkg() does on an exception with exit_wait, since the
command could run on before SIGTERM lands. A command that exited before
being let go on, such as on its own alarm, makes that write fail with
EPIPE: collect it as usual all the same, for its exit status and output.

The command stays in the test's process group. Ctrl-C and the
runner's timeout SIGTERM still reach it, and anything it started,
directly.

Also wait with poll(), so readiness works for FDs above FD_SETSIZE.

Fixes: 71477137994f ("selftests: drv-net: add a way to wait for a local process")
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 76 ++++++++++++++++++---
 1 file changed, 68 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 1727bc418073..fde640bb903d 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -28,8 +28,10 @@ class CmdExitZeroFailure(CmdExitFailure):
 
 
 def fd_read_timeout(fd, timeout):
-    rlist, _, _ = select.select([fd], [], [], timeout)
-    if rlist:
+    # poll(), not select(): select() rejects FDs >= FD_SETSIZE.
+    poller = select.poll()
+    poller.register(fd, select.POLLIN)
+    if poller.poll(None if timeout is None else timeout * 1000):
         return os.read(fd, 1024)
     raise TimeoutError("Timeout waiting for fd read")
 
@@ -91,20 +93,71 @@ class cmd:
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
+                    self._reap_unready(kill=timed_out)
                     raise CmdInitFailure("Did not receive ready message", self)
         if not background:
             self.process(terminate=False, fail=fail, expect_fail=expect_fail,
                          timeout=timeout)
 
+    def _reap_unready(self, kill):
+        """Stop and reap a local command that did not report ready.
+
+        One that closed the ready FD gets SIGTERM and a second to exit.
+        One that never answered may ignore SIGTERM: SIGKILL it. Bound
+        the wait for its output: what it started may still hold its
+        pipes open after it exits, so take the output that is there.
+        Reaping is separate and not bounded: once SIGKILLed, the command
+        cannot run on, so wait for it to exit.
+
+        Close the ksft_wait pipe last, once the command is reaped:
+        ksft_wait() takes EOF on it as leave to go on.
+        """
+        if self.proc.poll() is None:
+            if kill:
+                self.proc.kill()
+            else:
+                self.proc.terminate()
+        try:
+            stdout, stderr = self.proc.communicate(timeout=1)
+        except subprocess.TimeoutExpired:
+            # kill() is a no-op once the command is reaped.
+            self.proc.kill()
+            try:
+                stdout, stderr = self.proc.communicate(timeout=1)
+            except subprocess.TimeoutExpired as e:
+                stdout, stderr = e.stdout or b"", e.stderr or b""
+        self.stdout = stdout.decode("utf-8", "replace")
+        self.stderr = stderr.decode("utf-8", "replace")
+        self.proc.stdout.close()
+        self.proc.stderr.close()
+        # Exited, or SIGKILLed above if communicate() timed out.
+        self.ret = self.proc.wait()
+        self._close_term_fd()
+
+    def _close_term_fd(self):
+        """Close the ksft_wait pipe. Only once the command is reaped:
+        ksft_wait() takes EOF on it as leave to go on.
+        """
+        if self.ksft_term_fd:
+            os.close(self.ksft_term_fd)
+            self.ksft_term_fd = None
+
     def _process_terminate(self, terminate, timeout):
         if terminate:
             self.proc.terminate()
+        # On a timeout the command may still be waiting: keep the pipe
+        # open rather than let it go on.
         stdout, stderr = self.proc.communicate(timeout=timeout)
+        self._close_term_fd()
         self.stdout = stdout.decode("utf-8")
         self.stderr = stderr.decode("utf-8")
         self.proc.stdout.close()
@@ -117,8 +170,15 @@ class cmd:
         if fail is None:
             fail = not terminate
 
-        if self.ksft_term_fd:
-            os.write(self.ksft_term_fd, b"1")
+        # Let a ksft_wait() command go on only if it is to exit on its
+        # own: one being terminated could run on before SIGTERM lands.
+        if self.ksft_term_fd and not terminate:
+            try:
+                os.write(self.ksft_term_fd, b"1")
+            except BrokenPipeError:
+                # It exited before we let it go on: collect it all the
+                # same, for its exit status and output.
+                pass
 
         stdout, stderr = self._process_terminate(terminate=terminate,
                                                  timeout=timeout)
-- 
2.50.1

