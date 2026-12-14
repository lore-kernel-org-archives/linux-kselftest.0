Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277137;
	b=HTHsbEeP6upbzdZr+YxlxnyTrywTRWV9K7MqJeRNSkRljDqvj/8GPz6saO3Gj6UgCuWH
	 fJ0d31AvIGcZPjDnH/yKu0Zay3xNCot8RtaJCGI+MkhY8+qX5Pl5ywGUKr/sY9DVS+SUn
	 KT4dkDFHTHxQnEr4i8Y5yvItq77+uQ9fUdqVQIk9innfzKlwWMt6Y6ob914hXtE/Y6Lsd
	 9rOMED84Mwzo2lAccTu2Dam4wdRVdkme9ePV8kYF36ix01rZXiqrT3lJY5okZXlo4LsW9
	 CsomsicVJf1sXXTtGyzLOXr2JZ8Ogsx4PDKph7ottI7Rgb/y4oQuF1pfcpJ4mDNjQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277137;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y+c7OTq1jUR2dfZDpllxpfklu4rvD43haTuuA7cz9Jg=;
	b=yeU3nlH/z8yxmRH/Ln2sPwHhmAIeYOHO/TImoJGnSHRxdxxZSAKpuXRMYfLQzFyZj/K0
	 CYJzGyZeKSzq8MO6KcgxUvrEo1+rVfBJgMZPxVgBEGvo+1iO7RBCUD16eHHTJvhAD7lKC
	 +/sbQP6s7kGU64RsrB0HL2jtfII8jiW49xP0Ll0eFPPHxgfzt1rFMXLypCeOR0RyX8l82
	 oTGHP3a1cJpYizuCLPx4AcKZ7vD1DXOIcQelIN7maKNsxxAW6JJKECRXwYJUfjDwsDi67
	 aKDfUj8GwObd0Lcmz5Dq+FnGvRQYqew9SDv5mbDTcVrNRQ0ppDoM+h+cafXYESzC/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRHtn8cF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED45606A684;
	Mon, 14 Dec 2026 19:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRHtn8cF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CE61F01573;
	Mon, 14 Dec 2026 19:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277137;
	bh=y+c7OTq1jUR2dfZDpllxpfklu4rvD43haTuuA7cz9Jg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RRHtn8cFf+UCwehOR3delQoIZi2hDAtca2yXHc6YfSdhYRQkkhHAN8HZO6KAiOKAN
	 63+G69B4k6U/sdCBY0iVtNbh8meRXzYWz85+MBO61KkixWt+MVF6cv7+jDWPS+ztl7
	 mBZCGn3RY3j+SQSinJyCdnvfzM/V5rs2Ekqjiz2qRhnWFCcprb+VJUYjtCOjoHwtNe
	 prbf0EJc+KEAF30XMUOGKY4tuy6IdxKqFSkBVytlJr2AoXD7CqmGCQWpGArUKQu5KZ
	 NGUrBczmKcvZ/KRib9emTx5l077Yq2Yz2tPu0hsofoz+My1OsQIInKfW154mxdUZo/
	 B6CgJ8XfTpaeA==
Subject: Re: [PATCH net v5 4/8] selftests: net: py: reap commands that fail to
 report ready
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 19:38:55 +0000
Message-ID: <179727713551.3136.6875674370160773910@kernel.org>
In-Reply-To: <20261210184843.1791918-5-rjethwani@purestorage.com>
References: <20261210184843.1791918-5-rjethwani@purestorage.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] cmd._reap() in tools/testing/selftests/net/lib/py/utils.py
  finishes with `self.ret = self.proc.wait()`, which has no timeout.
- [Low] bkg.__init__() still sets `self._exit_wait = exit_wait`, but this
  patch removed the only code that read it: the old `terminate =…
- [Low] The new comment in bkg.__exit__() says "If the command already
  exited, process() still reports its failure." That only holds when…

--

selftests: net: py: reap commands that fail to report ready

This commit adds a _reap() helper to the net selftest cmd class. The
helper kills and reaps commands that fail to report ready, and also bkg()
children left behind by an aborted context or by a timed out exit. The
commit also skips the ksft_wait resume byte when terminating, and it
switches fd_read_timeout() from select() to poll().

> diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
> index 1727bc4180733..6863535c24f90 100644
> --- a/tools/testing/selftests/net/lib/py/utils.py
> +++ b/tools/testing/selftests/net/lib/py/utils.py

[ ... ]

> @@ -91,20 +93,58 @@ class cmd:

[ ... ]

> +    def _reap(self, kill, timeout):
> +        """Reap without resuming the command or masking the original exception.
> +
> +        Descendants may hold the output pipes open after the command exits,
> +        so bound the wait for output, not the wait for the command.
> +        """
> +        if self.proc.poll() is None:
> +            if kill:
> +                self.proc.kill()
> +            else:
> +                self.proc.terminate()
> +        try:
> +            stdout, stderr = self.proc.communicate(timeout=timeout)
> +        except subprocess.TimeoutExpired:
> +            self.proc.kill()
> +            try:
> +                stdout, stderr = self.proc.communicate(timeout=1)
> +            except subprocess.TimeoutExpired as e:
> +                stdout, stderr = e.stdout or b"", e.stderr or b""
> +        self.stdout = stdout.decode("utf-8", "replace")
> +        self.stderr = stderr.decode("utf-8", "replace")
> +        self.proc.stdout.close()
> +        self.proc.stderr.close()
> +        self.ret = self.proc.wait()

[Severity: Medium]
Can this block forever if SIGKILL does not reap the child?

When we get here, SIGKILL has already been sent and both communicate()
calls may have timed out. But self.proc.wait() has no timeout.

The direct child might be stuck in uninterruptible sleep in the kernel
code under test. Examples are lock_sock(), or a hung close() run from
task_work in do_exit(). In that case _reap() never returns.

Before this patch, bkg.__exit__() raised subprocess.TimeoutExpired after
20 seconds in this situation. The test case failed, and the remaining
cases still ran. Now all three callers end up waiting here:

  bkg.__exit__() timeout branch:  self._reap(kill=True, timeout=1)
  bkg.__exit__() aborted context: self._reap(kill=False, timeout=20)
  cmd.__init__() ready failure:   self._reap(kill=timed_out, timeout=1)

The test then hangs until the external kselftest runner timeout sends
SIGTERM, and the remaining cases in the file are lost.

Would a bounded wait here be preferable?

There is a second, smaller problem. The second communicate(timeout=1) can
time out inside Popen.wait() instead of while reading the pipes. That
happens when the pipes are already at EOF but the child has not been
reaped yet. The TimeoutExpired is then raised without any output.

Does this line then replace the output Popen already buffered with empty
bytes?

    stdout, stderr = e.stdout or b"", e.stderr or b""

> +        self._close_term_fd()

[ ... ]

> @@ -197,13 +242,16 @@ class bkg(cmd):
>          return self
>  
>      def __exit__(self, ex_type, ex_value, ex_tb):
> -        terminate = self.terminate
> -        # Force termination on exception, but only if bkg() didn't already exit
> -        # since forcing termination silences failures with fail=None
> -        if self.proc.poll() is None:
> -            terminate = terminate or (self._exit_wait and ex_type is not None)

[Severity: Low]
This isn't a bug, but this was the only code that read self._exit_wait.
Should the assignment in bkg.__init__() be removed too?

    self._exit_wait = exit_wait

After this change, every live bkg() in an aborted context gets SIGTERM
through _reap(kill=False, ...), whatever exit_wait is set to. Keeping the
attribute suggests that exit_wait still affects that path.

> -        return self.process(terminate=terminate, fail=self.check_fail,
> -                            expect_fail=self.expect_fail)
> +        # If the command already exited, process() still reports its failure.

[Severity: Low]
Is this comment accurate for a default bkg()?

With exit_wait=False and ksft_wait=None, bkg.__init__() sets:

    self.terminate = not exit_wait and not ksft_wait

So self.terminate is True, and check_fail defaults to None.

If the context aborts after the command has exited, the code falls
through to process(terminate=True, fail=None). There:

    if fail is None:
        fail = not terminate

fail ends up False, so a non-zero exit is silently accepted.

The failure is only reported with exit_wait, ksft_wait, or an explicit
fail=True. In those cases the CmdExitFailure replaces the test's
in-flight exception, which is chained as __context__. The _reap()
docstring says the other branch is meant to avoid exactly that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
