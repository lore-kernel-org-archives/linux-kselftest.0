Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762086;
	b=asQ8b9OTs4Ghk1owLsR+Df2hrfp6cwLuVoLILbOZnai1lNehZKsAKA49XZV67Np+JoZ8
	 pES+46VYKz7I5T8PH8RkWcrSO79wE3JVjnE65V/acBu93XEzGzqXT6DH/tPOwJ0dXNpGd
	 ZbAxaO+FtAmH6H5BNt0uIMM7+2NHFK8KJlLxdps/CXMv/PtCV7wsWqg9GAPnl7CbhX20v
	 ZqHoMvEHqd6//dcHxfMDZuvT1+2dPosYSPop2SKgayVTPNIuUZyiPdOMUtjLK6non9IBL
	 sJHgs9+kzEOtt0YYJKr+3q0orNpIVMM7BYXWT1w8cDKpPUyMhhhCSd/rvv/+eSf+CzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762086;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PS7XHok3a/0/skz5BkTGFmvo9HdeLqd2hkER9TiXoiQ=;
	b=Tq5MDsUqCdv97EWSirCvrAXgdD1MbXO5+UONgpfncbtbYxzFHoXLCDAI8PIDflvqdswR
	 T29Gjl0o0LHNGXGs71Vu988nCqck/eUqmMNffFmPzUEVjJVDXaaaVjOu4yn3dLvJ0g1Ye
	 SLXMXH2ewEL40dlk+i3e7d9MHdBlv5Hb37SJ0g+0VqFNBEsS5we+sPhuqRDqX/Lxz+Psx
	 Z0NCfv+6vDO6TbdO02/+3NYe7Y8axAIM9W6tWsV36NTLU57DZ/rKLZT+plHXtaKemCflb
	 jWVCDzvAIydt7GB6ASzI4dbS57SaDxlGFxnl7AeLxH737q/mQFNRlYR8ZQTQHMddcDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHfC1nho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2365D606A339;
	Tue,  8 Dec 2026 20:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHfC1nho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6360B1F00A04;
	Tue,  8 Dec 2026 20:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762086;
	bh=PS7XHok3a/0/skz5BkTGFmvo9HdeLqd2hkER9TiXoiQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gHfC1nhonMEUN4Ik+YBlwzI3W8hArx4wKf7z+KHNtPuTEuqfjQa9U6bZCwiMRSrwo
	 dreQBWZLfEBYw4CLxuY0zH+w522pXYv1GuKQMKjxGfxSXGH/xEWSw1PWQ6MpzjcINj
	 pfAOnTTsTwBzNz0VsOLvRS17HfQGQJcXYWe/Q198R0RwCLvLnTnnyulFldH5fuDj3Z
	 b+Zbvz078ZO3saMQy1OECalO4T3R85cZi6SrgHzIW8oCgLsVpVLCpHy/qknEP0pKN6
	 NH+gxMLKqCQiC0MF/s+ElAgqGySZb73T4fPiOH4bnYMYMM5fD+mDUxixMtsCLiwElC
	 X3doDp9IrsINA==
Subject: Re: [PATCH net-next v2 03/11] selftests: drv-net: tc_flower_police:
 Test that rules do not leak
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 20:34:44 +0000
Message-ID: <179676208488.3148.9980920961744635436@kernel.org>
In-Reply-To: <20261207053305.1619757-4-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-4-mohsin.bashr@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] _scale_fill() runs `tc [-force] -batch <file>` through cmd()
  without a timeout argument.
- [Medium] selftests: drv-net: police_no_leak() refill with force=True
  masks leaks
- [Low] The commit message says the test targets two driver bugs: a
  missing release on rule removal, and a missing release on a failed…

--

selftests: drv-net: tc_flower_police: Test that rules do not leak

This adds a police_no_leak test to tc_flower_police.py. The test fills the
device with skip_sw flower rules that carry a police action until the
device refuses one. It then flushes the rules and checks that the device
accepts the same number again.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index a87db0324b710..1a283e8d00870 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> +def _scale_fill(cfg, count, force=False):
> +    with tempfile.NamedTemporaryFile("w") as tmp:
> +        for i in range(count):
> +            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
> +                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
> +                      f"{_police(100)}\n")
> +        tmp.flush()
> +        res = cmd(f"tc {'-force ' if force else ''}-batch {tmp.name}",
> +                  fail=False)

[Severity: Medium]

Can this tc -batch run take longer than the default cmd() timeout?

No timeout is passed here, so cmd() uses the default from
tools/testing/selftests/net/lib/py/utils.py:

    background=False, host=None, timeout=20, ksft_ready=None,

The batch has up to 1025 skip_sw flower filters with a police action, and
each one needs a synchronous driver offload. A device that takes more than
about 19.5 ms per offload would run past 20 seconds.

When that happens, cmd._process_terminate() does:

    stdout, stderr = self.proc.communicate(timeout=timeout)

This raises subprocess.TimeoutExpired, but it does not kill the tc child.
The test then fails with a traceback, and tc -batch keeps adding rules in
the background while the deferred tc filter del and clsact qdisc cleanup
run.

Later in the series, police_no_leak is followed by other tests such as
link_baseline and police_rate. Could a leftover tc -force -batch add
filters into the clsact qdisc that the next test sets up?

The bulk flush and the deferred cleanup in police_no_leak() also use the
default timeout, and they remove up to 1024 offloaded filters:

    cmd(f"tc filter del dev {cfg.ifname} ingress")
    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)

Would a timeout scaled to the rule count work here? Other drv-net tests
already pass a larger timeout for long-running commands. This code is
still the same at the end of the series.

> +    if res.ret and "Command failed" not in res.stderr:
> +        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
> +    return _count_filters(cfg)

[ ... ]

> +def police_no_leak(cfg):
> +    """
> +    Fill the device with police rules, flush them, and check that it then
> +    takes exactly as many rules again.
> +    """
> +    _setup_clsact(cfg)
> +
> +    limit = 1025
> +    # Each rule uses its own address, starting with the second one
> +    if _local_prefix(cfg).num_addresses <= limit:
> +        raise KsftSkipEx(f"LOCAL_PREFIX_V6 too small, need {limit + 1} "
> +                         "addresses")
> +    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
> +    if not _wait_police_freed():
> +        raise KsftSkipEx("Police actions present before the test")
> +    full = _scale_fill(cfg, limit)

[Severity: Low]

Does this test cover the failed install case that the commit message
describes?

The commit message says:

  Drivers often reserve a policer or a classifier entry before they know
  whether a rule can be installed. Missing the release on rule removal or on
  a failed install leaks the entry, and the device eventually rejects valid
  rules.

This first fill runs without -force, so tc -batch stops at the first error.
The only failed install is therefore rule full+1, and it fails because the
limiting resource has run out. That means the driver cannot have reserved
and then leaked a unit of the limiting resource.

Suppose the driver reserved a unit of some other resource and did not
release it when the install failed on the bottleneck. That resource held
at least full+1 units at that point. After the flush it still has at least
full units free, so the refill takes full rules again and this check
passes:

    ksft_eq(refill, full, "Rules taken after the flush")

The refill's own failure at rule full+1 happens after the last measurement,
so it is never observed either.

The caveat "it only catches a leak in the bottleneck resource" does not
say that failed install leaks are never exercised. Could the commit message
say this, or could the test take a measurement after a failed install?

This code is still the same at the end of the series.

> +    if not full:
> +        raise KsftSkipEx("Rule not offloaded")
> +    if full == limit:
> +        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
> +    ksft_pr(f"Device full after {full} rules")
> +
> +    cmd(f"tc filter del dev {cfg.ifname} ingress")
> +    left = _count_filters(cfg)
> +    if left:
> +        raise KsftFailEx(f"{left} rules left after the flush")
> +    if not _wait_police_freed():
> +        raise KsftFailEx("Police actions still present after 5 s")
> +    refill = _scale_fill(cfg, full + 1, force=True)
> +    ksft_eq(refill, full, "Rules taken after the flush")

[Severity: Medium]
Does -force on the refill hide some of the leaks this test is meant to
catch?

The refill batch holds full + 1 rules, so -force only changes the
outcome when one of the first full rules fails. If rules 0 .. full - 1
all go in, tc -batch reaches the last rule in either mode, and refill
comes out as full or full + 1 whether or not the flag is set.

When an earlier rule fails, -force lets tc carry on. The extra rule at
index full can then take the bottleneck slot that the failed rule left
free.

Take a driver that uses the action index as the policer slot, where
classifier entries are the bottleneck. Assume the flush leaked the
policer behind action index 1:

- On the refill, rule 0 is rejected, and fl_change() drops the new
  filter through __fl_put().
- __fl_put() only releases the police action later, from
  fl_destroy_filter_work().
- The remaining rules therefore get action indices 2 .. full + 1, so
  rules 1 .. full install full filters.
- _count_filters() returns full and the ksft_eq() check passes.

The same happens if the driver leaks the match entry for rule 0's
destination address while policers are the bottleneck. Rule 0 fails on
the stale key, and the extra rule fills the gap with an address the
first fill never used.

Without -force the batch stops at the first error. refill then comes
out below full and the leak is reported. A device that still accepts
rule full + 1 is caught either way.

Is -force needed here, for example to ride over transient failures on
some device? If not, could the refill run without it? Or could the test
check that the accepted rules are exactly handles 1 .. full?

This code is still the same at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207053305.1619757-1-mohsin.bashr%40gmail.com
