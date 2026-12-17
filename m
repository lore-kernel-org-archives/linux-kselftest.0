Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518607;
	b=NCOTLZVnhKou1z2C9f1kFVzSWPHt1bw9KWUWe8IFufBHKu6FH1naUX8mXgtvrP99FoNc
	 LPSgN4xpzeP10ya5/+lLPzR5FnjZpco5HFEyYVMmKELZpW35tmUcp8zZjp0j+uWRikQZ5
	 04SPLt2E4uhmjvbLzZ1if14Kne3EzeQY6WcQQ0Czim/dsVbvpOqISUNIdZdTeduV6/oYf
	 QX9s63S/BX/y2CqBoamSR7WPO6RiCNSuC6soHNOjDO+YMy4vnoQsutQ0KAiyH7Vh1YgAg
	 7nMAPhgEAJB5GDFExXpjBbyh6s00klIqdL078LDG1/Y9YNzZngd0PfGg3zzyeWwg1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518607;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GyBMi1gm5LKsAaqSpHUWTdz/Qxme0afpopcK3w/ANxo=;
	b=hsstVKuSKyJVGbMvsYyCsCZNDpmBFuPcxBiwPu01Ox4pjWzneSBybumI6hIvGTSVztoF
	 AWdN4NoWOcuJ9KopDbdlP7pyMepYDoDJXrUjC/VEAKeT+8fCdjHOrOQZ5lCdlkxE6MfrF
	 yD+GjziZqvtZgLfgbidq7KU7nuSmsRua4Xdy5HJQzchaAd4lUVr1TCGXCqMod3j15qdsZ
	 kSjCDNC4AvGTKULZzEDx4KP/65XbBRvpxpls+vpE0FXJylEqViR63SUV7KaAT0j+8A+n1
	 JBOSzgnCvwLd31B8HY+RlOxU9LpwICiXsISnlcTeoQ9AK9rHeDLUpHAYY+bqT8gjJ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6vmXWuO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DF6606A31D;
	Thu, 17 Dec 2026 14:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6vmXWuO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4E71F01565;
	Thu, 17 Dec 2026 14:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518607;
	bh=GyBMi1gm5LKsAaqSpHUWTdz/Qxme0afpopcK3w/ANxo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F6vmXWuO43sPSjT/HYIUzoPCDTm+7cCz/dUP5VvSxjpuSaKTajecke/t3wGkY8U3o
	 7ErxvHW0pioYfQ7JMX84VBCexurlpnfa5umjG5bkAkTHR58f6gL1ARvJEQqq8kO4fj
	 W0jjh6RSV13s9wq6Y1HejfbEc40QKKwkbLrY8PzXX6bOHJTGCRIKJhKj5bQfGZTqF5
	 glCgLW0k55BW5JA92JOH3eH3kOAEVVBANfBZNVX/RCcrzMtAaVWywm0h3RR+ddr/LE
	 mblVCwB5GPpKL824VxZf59Qtl1x8g7m9fjUIH61t7p9Yff7NioQEqYJ9MKE74Mbr8z
	 FUjcMlGepo4zA==
Subject: Re: [PATCH net-next v3 02/11] selftests: drv-net: Add tc-flower
 police offload test
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 14:43:26 +0000
Message-ID: <179751860610.3147.11892701455219500924@kernel.org>
In-Reply-To: <20261215234136.574254-3-mohsin.bashr@gmail.com>
References: <20261215234136.574254-3-mohsin.bashr@gmail.com>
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

- [Low] In tools/testing/selftests/drivers/net/hw/tc_flower_police.py,
  _add_filter() (lines 51-54) raises KsftXfailEx("Rule not offloaded")…

--

selftests: drv-net: Add tc-flower police offload test

This adds tc_flower_police.py, a selftest for tc flower police offload.
The first test, offload_flags, checks that a skip_sw rule is reported
in_hw and that a skip_hw rule is not. Tests report XFAIL when the device
does not offload the rule or hw-tc-offload cannot be enabled.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> new file mode 100755
> index 0000000000000..fb4fe2ec6901b
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> +def _try_filter(cfg, rule, action, pref):
> +    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref {pref} handle 1 "
> +              f"{rule} skip_sw {action}", fail=False)
> +    if res.ret == 0:
> +        defer(cmd, f"tc filter del dev {cfg.ifname} ingress pref {pref}",
> +              fail=False)
> +    return res.ret == 0, res.stderr.strip()
> +
> +
> +def _add_filter(cfg, rule, action, pref):
> +    added, err = _try_filter(cfg, rule, action, pref)
> +    if not added:
> +        raise KsftXfailEx(f"Rule not offloaded: {err}")

[Severity: Low]
Can this report XFAIL for failures that have nothing to do with device
offload capability?

_add_filter() raises KsftXfailEx whenever the skip_sw "tc filter add"
exits non-zero, and it never looks at the error. The commit message says
XFAIL means "the device does not offload the rule". The same path is also
taken when:

  - act_police or cls_flower is not built or cannot be loaded
  - the tc binary cannot parse the police syntax
  - a driver that used to offload this rule now returns an error

The last case hides a driver regression. A FAIL would be the expected
result there.

offload_flags() adds the software-only sanity rule after the skip_sw rule:

> +    _add_filter(cfg, hw_rule, _police(100), pref=10)
> +    _check_in_hw(cfg, 10)
> +    # A software-only rule only needs flower and act_police
> +    tc(f"filter add dev {cfg.ifname} ingress pref 11 {sw_rule} skip_hw "
> +       f"{_police(100)}")

So a kernel config or tc userspace problem stops at the XFAIL in
_add_filter() and never reaches the skip_hw rule. It never gets reported
as SKIP or FAIL.

This is still present at the end of the series. offload_flags() does not
change, and police_rate, police_isolation, police_dst_prefix,
police_independent, police_delete, police_channels, police_ring_size,
police_rss_ctx and police_link_flap all reuse _add_filter().

The later commit "selftests: drv-net: tc_flower_police: Test police
parameters" already handles this in police_params(). It adds a skip_hw
rule first and skips if that fails.

Could offload_flags() and the other users of _add_filter() do the same?
Adding the skip_hw rule before the skip_sw one would work. So would a
software check that the action can be created, done before a skip_sw
failure is treated as XFAIL.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215234136.574254-1-mohsin.bashr%40gmail.com
