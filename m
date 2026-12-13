Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133348;
	b=TbgTlieA3VsS9DuUEtxCDo13dM+Jzictmm9mfRMVAoXZHoNtSmOJPuJxP0V5YitRsSq+
	 1YM4RgY2WXijLKg4SuS1DQKeVnNGejmdEeuvTbqLQUr9FV3/mtiZ/3rremrtzPsTt39Vk
	 YA4hwU/fcO6immPMsqgQCIVD/J0z7tq0mxe/tkgra4QBpMn5kVS+CfzSas+43Bgb3+PJd
	 nxwkPxVMRY9wS4CTZPX5z+QorV4CawlNJsY3Lh1ikuDm/Ls6C64GAnJcTQSoM+v4QF7dx
	 iQGWySiMY7AW8hcT5sbj5jo+yJUwPe6nMAu5ddbf2Xbw0fVYS1xwo1e0K+fgh0LE/Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133348;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DHtic1g3ub4Xzk8Mjz5qYuV99orA83Mx3uyQ4/fC15U=;
	b=TfzckPvQdXIfLB79uJnfOZwDI3CzPwKa+rnjiuUQwfRgihJ9T5jVSZ2xawWrcglVRDZZ
	 7V97Yoge+8FCv6COjAOIcXVH9cNtLFrb7fhv7mFHAw9YuWipbagac+3/cytns58NRDw7F
	 VsONb4fAwtZ21KgLMFFPCuwogQWVk8QCNsUhQt5LzEzAdglgegxZn44ZfiZk/x52RRlv2
	 S6u8h3LGsjTAuhxIaF6PbQNN7tU6/gZeNNmTcbXUpa3vBwbnGInCyfhlF6OsKJ3h+8YNT
	 EiHYLpChSdDfORJnFDSaW5r/34exptYvggNH6t/YMuTLAMv0fusoHrL+/7tafa0tGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUVyIyDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C848A606A32C;
	Sun, 13 Dec 2026 03:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUVyIyDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD361F01562;
	Sun, 13 Dec 2026 03:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133348;
	bh=DHtic1g3ub4Xzk8Mjz5qYuV99orA83Mx3uyQ4/fC15U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YUVyIyDo8iJ+SNLh3x7kEkYyuAbfCpupztUU8rOZgYgWe73k1VQP9S7fqFiIofqoM
	 kzitKf7EVABoY4HdsuxZhYmqcJtCmP4NRO3ZEZ3lsgZdibdrX5NkNZmhi8goNRwIkL
	 fZexO9eqCC54kdCWOVKrXkTsoyXBPi5Hf+s0SYA7XBZNNhwdc9naFQ6CIN1UaCXvn8
	 oeLeQ2rIkJUBww/eVet7HN2PcjAjnjosMFvahxIq2S1d5Pl9IglQ1CHlqUqOSqgNQA
	 +9+bQV9gqLFWIyxxiYrovKj96lfmiN3XQaBwaR1hDzWl6G8xe4zWSSFbml20+ZL5jT
	 YGwaWTM9gggmg==
Subject: Re: [PATCH net v4 4/7] selftests: net: py: reap commands that fail to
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
Date: Sun, 13 Dec 2026 03:42:26 +0000
Message-ID: <179713334676.3136.6649543024873606214@kernel.org>
In-Reply-To: <20261209030310.1207320-5-rjethwani@purestorage.com>
References: <20261209030310.1207320-5-rjethwani@purestorage.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes the baseline behaviour on a
  readiness timeout wrongly, and leaves out the main bug that the patch…
- [Low] cmd._reap_unready() in
  tools/testing/selftests/net/lib/py/utils.py ends with `self.ret =…

--

selftests: net: py: reap commands that fail to report ready

This patch changes the cmd class in the net selftests Python library. A
command that never reports ready is now SIGKILLed when the wait times out.
If it closes the ready FD instead, it gets SIGTERM and then SIGKILL. In
both cases it is reaped before the ksft_wait pipe is closed. The patch
also stops process() from writing the resume byte to a command that is
about to be terminated, and fd_read_timeout() now uses poll() instead of
select().

> A command that never reports ready gets SIGTERM and a one-second
> communicate(). If it ignores SIGTERM, TimeoutExpired escapes and
> leaves it running with its pipes and the ksft_wait FD open.
>
> When the readiness wait times out, SIGKILL the command: it may ignore
> SIGTERM. When it closes the ready FD instead, send SIGTERM as before,
> then SIGKILL after one second.

[Severity: Low]
Does this describe the old timeout behaviour accurately?

Before the patch, when the readiness wait timed out, fd_read_timeout()
raised TimeoutError in cmd.__init__():

    msg = fd_read_timeout(rfd, ksft_wait)
    os.close(rfd)
    if not msg:
        terminate = self.proc.poll() is None
        self._process_terminate(terminate=terminate, timeout=1)

That exception went straight out of cmd.__init__(), so neither
os.close(rfd) nor the "if not msg:" branch ran. The command was never
signalled or reaped. rfd, the stdout/stderr pipes and ksft_term_fd all
leaked, even when the command would have honoured SIGTERM.

The old code only sent SIGTERM and called communicate(timeout=1), with
the TimeoutExpired escape, on the EOF path. That is the case where the
command closed the ready FD without writing anything.

The message also leaves out that callers now get CmdInitFailure instead
of TimeoutError when the readiness wait times out. No in-tree caller
appears to catch TimeoutError from bkg(), so this only affects the commit
message.

Could the commit message describe the old timeout path as it was, and
mention the change of exception type?

> diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
> index 1727bc4180733..fde640bb903d3 100644
> --- a/tools/testing/selftests/net/lib/py/utils.py
> +++ b/tools/testing/selftests/net/lib/py/utils.py

[ ... ]

> @@ -91,20 +93,71 @@ class cmd:
>                  os.close(wait_fd)
>              if ksft_ready is not None:
>                  os.close(ready_fd)
> -                msg = fd_read_timeout(rfd, ksft_wait)
> -                os.close(rfd)
> +                timed_out = False
> +                try:
> +                    msg = fd_read_timeout(rfd, ksft_wait)
> +                except TimeoutError:
> +                    msg = None
> +                    timed_out = True
> +                finally:
> +                    os.close(rfd)
>                  if not msg:
> -                    terminate = self.proc.poll() is None
> -                    self._process_terminate(terminate=terminate, timeout=1)
> +                    self._reap_unready(kill=timed_out)
>                      raise CmdInitFailure("Did not receive ready message", self)
>          if not background:
>              self.process(terminate=False, fail=fail, expect_fail=expect_fail,
>                           timeout=timeout)
>  
> +    def _reap_unready(self, kill):
> +        """Stop and reap a local command that did not report ready.
> +
> +        One that closed the ready FD gets SIGTERM and a second to exit.
> +        One that never answered may ignore SIGTERM: SIGKILL it. Bound
> +        the wait for its output: what it started may still hold its
> +        pipes open after it exits, so take the output that is there.
> +        Reaping is separate and not bounded: once SIGKILLed, the command
> +        cannot run on, so wait for it to exit.
> +
> +        Close the ksft_wait pipe last, once the command is reaped:
> +        ksft_wait() takes EOF on it as leave to go on.
> +        """
> +        if self.proc.poll() is None:
> +            if kill:
> +                self.proc.kill()
> +            else:
> +                self.proc.terminate()
> +        try:
> +            stdout, stderr = self.proc.communicate(timeout=1)
> +        except subprocess.TimeoutExpired:
> +            # kill() is a no-op once the command is reaped.
> +            self.proc.kill()
> +            try:
> +                stdout, stderr = self.proc.communicate(timeout=1)
> +            except subprocess.TimeoutExpired as e:
> +                stdout, stderr = e.stdout or b"", e.stderr or b""
> +        self.stdout = stdout.decode("utf-8", "replace")
> +        self.stderr = stderr.decode("utf-8", "replace")
> +        self.proc.stdout.close()
> +        self.proc.stderr.close()
> +        # Exited, or SIGKILLed above if communicate() timed out.
> +        self.ret = self.proc.wait()
> +        self._close_term_fd()

[Severity: Low]
Can this proc.wait() in cmd._reap_unready() block indefinitely?

The docstring says "once SIGKILLed, the command cannot run on, so wait
for it to exit". However, SIGKILL does not wake a task that is in
uninterruptible sleep in the kernel.

Take a ksft_ready helper such as xdp_helper or napi_id_helper that misses
the readiness deadline because it is stuck in D state, for example on a
lock in a driver's bind or ioctl path. The sequence would be:

cmd.__init__()
  fd_read_timeout() raises TimeoutError
  _reap_unready(kill=True)
    proc.kill()
    proc.communicate(timeout=1) -> TimeoutExpired
    proc.kill()
    proc.communicate(timeout=1) -> TimeoutExpired
    proc.wait()    <- no timeout

Before the patch, a readiness timeout raised at once and the Python test
run carried on. With this change, the whole test file stalls until the
kselftest runner timeout kills it, and the results of its remaining
subtests are lost.

If the kernel operation finishes eventually, wait() just returns late. It
only hangs for good when the kernel stays stuck.

Would it make sense to bound this wait as well, or at least mention the
trade-off in the commit message?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030310.1207320-1-rjethwani%40purestorage.com
