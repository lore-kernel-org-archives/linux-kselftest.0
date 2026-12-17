Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518608;
	b=4WmlhU+97yjy/Bh+LVvclO7iphoNstZDKb7mmZXHjhK/TG3LME8narpWjeh+BPSdr3lR
	 /A15Wn0M4v4KyYbo9Vhmnl+1R5JjkWqgf5MPSj/w1VSFpG2AismB0vHBf4fXKK4/InrjZ
	 qRxsLcLe/3NSXhBbQOUR7ApwcWMah8/CGfsbtQCZALQzIbOvp1PY0Ax+OZm7NEspZO/OH
	 a6cdDL7XETl5sHWpcJ14UWJMuecmvXVtPZ/MNTfVs0Jad8CkWgWcoNljdchaNgd7aEbO9
	 IZ9hgzTrRTU5NUFOg2XJYWU9nLrMZyjTpWjuGgqGAJWrSxDFGgsvrHyi90iRh6LXJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LzqWSgQTQT3DVbFzo+RrwzCL45XCd8SiBUhuAS0EvHs=;
	b=Yo/8ku4FC12KgAwQ5ITJ8Io+sgvbYRKg4yg7IL9R2KpG5OnZG0FMKcIXaKAJWKVg4MS0
	 zINHi3uSHrB2xOZQpucsjIvWg6v1D0cqy0JMNEiIMgwQRyhEFCPd7bgg57EJbUR0YpnvZ
	 YJann5ghEw182+o25GepneOEiRN0jQVWU72kBG/KylQ1GfIWhtBLveahfda62IyLyha+j
	 Wz249kDnsqEFlVFC8aNop2eJU3tOzlRzQAJwkllhAYZu7bPrsgbljW8RndyLVP2ToQOwB
	 Cf0BrLcoyBY3guSfrZcFpr+APMYP29E8Vj9gFT0JN4TsfvttDxBOJmFogaVVt4+11Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdzFWKAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7E8606A332;
	Thu, 17 Dec 2026 14:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdzFWKAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F971F01567;
	Thu, 17 Dec 2026 14:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518608;
	bh=LzqWSgQTQT3DVbFzo+RrwzCL45XCd8SiBUhuAS0EvHs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GdzFWKAL5e0umtQ32oYddiRWysknuc+pLUETTYc1PtdUp+ULwR9YDVlliiSXGUKa7
	 p0wPPSOsi7Ams0YHkSj3sk51OCremEzunfefe1RRFG2NlC+JlUgwjGSOTZ4wpa77Vu
	 eM73VJ0h3CxYZGqkr5ChDI7DfidVWHvuOmPv7Q1tmX4VxARkzNO/VvfaOQtAMZXbSk
	 Q3hk5c4lZ3yQSRFhuw8HeznANn3OXYsXqwsj4soP9i4Ol5vrqKPSReEbQzQveJ23d1
	 8rgsiphUX342TyJ5eXq9U1PrZ7D2N65BhQI9/XIDkC1cJ4JskIhK4BRNA41WzI1Dyz
	 mzd7Z92uAbGIA==
Subject: Re: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police:
 Test that rules do not leak
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 14:43:27 +0000
Message-ID: <179751860732.3147.3052125380687529423@kernel.org>
In-Reply-To: <20261215234136.574254-4-mohsin.bashr@gmail.com>
References: <20261215234136.574254-4-mohsin.bashr@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] police_no_leak() sends bulk hardware-offload work through the
  shared cmd()/tc() helpers and never raises their fixed 20 s timeout.

--

selftests: drv-net: tc_flower_police: Test that rules do not leak

This adds a police_no_leak test to tc_flower_police.py. The test fills the
device with skip_sw flower+police rules using tc -batch, flushes them, and
then fills the device again to check that it takes the same number of
rules. It skips if the device takes all 1025 rules or if LOCAL_PREFIX_V6
is too small.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index fb4fe2ec6901b..25839a7131701 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> @@ -92,10 +94,72 @@ def offload_flags(cfg):

[ ... ]

> +def _scale_fill(cfg, count):
> +    with tempfile.NamedTemporaryFile("w") as tmp:
> +        for i in range(count):
> +            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
> +                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
> +                      f"{_police(100)}\n")
> +        tmp.flush()
> +        res = cmd(f"tc -batch {tmp.name}", fail=False)

[Severity: Medium]
Can this tc -batch run take longer than the default cmd() timeout?

This call does not pass a timeout, so cmd() uses its default of 20 seconds:

tools/testing/selftests/net/lib/py/utils.py:cmd.__init__() {
    ...
                 background=False, host=None, timeout=20, ksft_ready=None,
    ...
}

The batch has 1025 skip_sw flower+police adds, and each one is a separate
driver offload request. A device that averages more than about 20 ms per
rule would go over the limit. That could happen if each policer install
goes through firmware, or on a debug kernel.

If the limit is hit, cmd()->process()->_process_terminate() calls:

    stdout, stderr = self.proc.communicate(timeout=timeout)

This raises subprocess.TimeoutExpired. cmd() does not catch it and does
not kill the child. ksft_run() then reports a generic failure instead of
a leak result, and the orphaned tc -batch keeps adding rules. Passing
fail=False only changes the exit code check, not the timeout.

The same 20 second limit applies to other calls in police_no_leak(). One
is the flush:

    tc(f"filter del dev {cfg.ifname} ingress")

Another is the refill through _scale_fill(cfg, full + 1). The last is the
deferred cleanup:

    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)

The deferred flush could run while the orphaned tc process is still
installing rules. That would leave the device in a state that is not
clean.

Would it make sense to pass these calls an explicit timeout that scales
with the rule count?

> +    if res.ret and "Command failed" not in res.stderr:
> +        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215234136.574254-1-mohsin.bashr%40gmail.com
