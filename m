Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518611;
	b=t5+BOYpAEXZ/1tihknRWU6hVebjoSNuq+URc25sXTHD9Jh/chpPVX1pemaz/5551xxn3
	 ojFPxg1BWqm5DCCSJIT53RnFYKDEne4vyelPfqzIhmwFZe9LPKL/fG16b1NLpfeI/9UNo
	 pE/YkloRQkaGUm6AOsPdgDJOcFPzpWcari20e9yyOj/b8IxQeyEkov1onPVW+WBlnWlZB
	 YEtqa4WN6tVJa4evh2b8aq6RKk/YzFwXeP8D4UvpyBrjGwjchSB/Nr3YxHOs1qXe9GsoH
	 OjM3nV4gvA8SZjE18cZ4YzV35CrHAaA4ow3uOM9muADuWWw/IhadFPwfTLQda5R0W3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3Si6/9ZTL/PnN3V3ASN6t/UkHz9R1tRdGGle1xmA56w=;
	b=sPrCVahqJOcJWmxBYHJCzgtBQ7Qfj3bGAgPvrdCulBqEcK5w2irJ72IywQnW4X8P1bxQ
	 x19ZIZc9qOM/5bRfm9Ui82LOdidkf+UOtNsdh5OEZF/PpRAMVKQ2WtpoUv7DT21lxjQD8
	 LYQn66rX0UVYM5FuBP7UTqFxxZnZGRWj5e4Do0YeHFjOm5pp7eFjrBqa5diR+s9rpwi5D
	 wdxWG73+PqhneA4RTK0Lwy+9lFoaUtgtJcbpQW8JpRq4DkLnxi/Z4iSylgde6sSFk8V+k
	 8SSmgaUDffw79KVDwq33EVV0UPXqrqUBV4ZVhTND6N8FDS2n/HMQCuuYtyqHVkLdJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvSzBYyD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4124C606A333;
	Thu, 17 Dec 2026 14:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvSzBYyD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669E11F00936;
	Thu, 17 Dec 2026 14:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518611;
	bh=3Si6/9ZTL/PnN3V3ASN6t/UkHz9R1tRdGGle1xmA56w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CvSzBYyDuANJ9phNgRpSq/OBMvjrZzhm4EQtwvP2y9kXD1oZj0TkZReY0pEminbwy
	 R30GWX0Q5iSG8dl7i7Xkchoz8nx/AuBbQyD8QWGFVvzhQZ4m3Z7B8PijGfFLQO8+wM
	 FN+zhmlTr3sDqH1pX5w00B1HIvBkZTfv5IzNuVqeXZX5yT0yn4Wc5tbxYe2xrRF1ma
	 iUiKK9oSQEvI51v2p0qGtUNhiO7+FTegPt4RnkrJkvYc6hsCRsIuW9xpD5/4nyb1Zh
	 O/fDIz2BfJw5ADe01CIdpqyTnwf7kHPf62H7rQ/wwzg5hhnphtf3RjCE42X0giXi/c
	 NUkovUyws17Dw==
Subject: Re: [PATCH net-next v3 06/11] selftests: drv-net: tc_flower_police:
 Test police parameters
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 14:43:29 +0000
Message-ID: <179751860997.3147.5151441985546446790@kernel.org>
In-Reply-To: <20261215234136.574254-7-mohsin.bashr@gmail.com>
References: <20261215234136.574254-7-mohsin.bashr@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The `peakrate` variant of `police_params()` in
  tools/testing/selftests/drivers/net/hw/tc_flower_police.py sets the…
- [Low] selftests: drv-net: multi-line stderr breaks KTAP output in
  police_params()

--

selftests: drv-net: tc_flower_police: Test police parameters

This commit adds a police_params test to tc_flower_police.py. It has
variants for the pipe exceed action, peakrate, overhead and pkts_rate.
Offloaded rules are expected to limit traffic as configured. If the
device rejects the rule, the test reports an expected failure.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 00175747c4663..95f99bf0e1991 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> @@ -67,9 +68,9 @@ def _add_secondary_addr(cfg, want=None):
>      return addr
>  
>  
> -def _police(rate_mbit):
> +def _police(rate_mbit, extra="", exceed="drop"):
>      return (f"action police rate {rate_mbit}mbit burst 1m "
> -            "conform-exceed drop/ok")
> +            f"conform-exceed {exceed}/ok {extra}")

[ ... ]

> +@ksft_variants([
> +    KsftNamedVariant("exceed_pipe",
> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
> +                     f"{_police(RATE_MBIT // 2)}",
> +                     RATE_MBIT + RATE_MBIT // 2),
> +    KsftNamedVariant("peakrate",
> +                     _police(OFFERED_MBIT * 2,
> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
> +                     RATE_MBIT),

[Severity: Medium]
Does this variant actually test how peakrate is handled?

The committed rate here is OFFERED_MBIT * 2 (400mbit) with a 1m burst.
The peakrate is RATE_MBIT (100mbit), and the offered load is 200 Mbit/s.
At that load the committed bucket never limits the flow. A measured
100 Mbit/s therefore only shows that the device applies some 100 Mbit/s
limit.

tcf_police_offload_act_setup() passes the two buckets to drivers as
separate fields:

net/sched/act_police.c:tcf_police_offload_act_setup() {
    ...
		entry->police.burst = tcf_police_burst(act);
		entry->police.rate_bytes_ps =
			tcf_police_rate_bytes_ps(act);
		entry->police.peakrate_bytes_ps = tcf_police_peakrate_bytes_ps(act);
    ...
		entry->police.mtu = tcf_police_tcfp_mtu(act);
    ...
}

With rate set above peakrate, these broken drivers would all pass:

- A driver that swaps the fields, using peakrate_bytes_ps as the CIR with
  the 1m burst and rate_bytes_ps as the PIR.
- A driver that ignores rate and burst and polices only at peakrate.
- A driver that sizes the peak bucket from burst instead of mtu.

In each case the extra 1m burst drains in about 0.08 s at a 100 Mbit/s
surplus. That falls inside the omitted first interval, which _rx_ivals()
discards:

                for i in res["intervals"]
                if not i["sum"].get("omitted")]

Even if that interval were counted, the burst would add only about
1.6 Mbit/s over MEASURE_SEC. That is well within TOLERANCE.

The only peakrate bug this variant can catch is a driver that ignores
peakrate entirely, which would show about 200 Mbit/s. That does not match
the docstring, which says "A device that offloads the rule must limit the
traffic as configured".

There is a second problem. Hardware with trTCM-style policers usually
requires PIR >= CIR. A driver that correctly rejects this inverted setup
gets reported as XFAIL, so its peakrate support is never tested.
tcf_police_init() has no peakrate >= rate check, and neither does the
test.

Would it be better to set rate below peakrate, as in the usual
configuration?

This variant is unchanged at the end of the series ("selftests: drv-net:
tc_flower_police: Test policing with RSS contexts").

> +    KsftNamedVariant("overhead",
> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),

[ ... ]

> @@ -333,6 +334,53 @@ def police_dst_prefix(cfg):
>          ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
>  
>  
> +def _xfail_rejected(cfg, err, pref, what):
> +    reason = err.partition("\n")[0]
> +    if _filter_info(cfg, pref) is not None:
> +        raise KsftFailEx(f"Rejected {what} left behind: {reason}")
> +    raise KsftXfailEx(f"{what} not offloaded: {reason}")
> +
> +
> +@ksft_variants([
> +    KsftNamedVariant("exceed_pipe",
> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
> +                     f"{_police(RATE_MBIT // 2)}",
> +                     RATE_MBIT + RATE_MBIT // 2),
> +    KsftNamedVariant("peakrate",
> +                     _police(OFFERED_MBIT * 2,
> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
> +                     RATE_MBIT),
> +    KsftNamedVariant("overhead",
> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
> +    KsftNamedVariant("pkts_rate",
> +                     "action police pkts_rate 1000 pkts_burst 100 "
> +                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
> +])
> +def police_params(cfg, action, expect):
> +    """
> +    Check police parameters beyond the rate and burst. A device that
> +    offloads the rule must limit the traffic as configured. A device may
> +    reject it, which is an expected failure. The test skips if tc
> +    cannot add the action in software.
> +    """
> +    _setup_clsact(cfg)
> +    rule, dst = _dst_ip_rule(cfg)
> +
> +    _check_baseline_rate(cfg)
> +    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref 9 {rule} skip_hw "
> +              f"{action}", fail=False)
> +    if res.ret:
> +        raise KsftSkipEx(f"tc cannot add the action: {res.stderr.strip()}")
> +    tc(f"filter del dev {cfg.ifname} ingress pref 9")
> +
> +    added, err = _try_filter(cfg, rule, action, pref=10)
> +    if not added:
> +        _xfail_rejected(cfg, err, 10, "Police parameter")
> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
> +    _check_rate(got, expect, "policed flow")
> +
> +
>  def main() -> None:
>      """Ksft boilerplate main."""
>      with NetDrvEpEnv(__file__, sw_test=False) as cfg:

[Severity: Low]
When the skip_hw probe fails, police_params() puts the whole of
res.stderr.strip() into the KsftSkipEx message. Can that break the KTAP
output?

ksft_run() turns the exception into "SKIP " + str(e) and hands it to
ktap_result(). That function appends the text to the result line after
" # " and prints it as is. Unlike ksft_pr(), nothing splits the comment
on newlines or prefixes the extra lines with "#".

tc stderr is often more than one line. An older iproute2 that does not
know one of these options can print the parse error followed by usage
text. A kernel rejection prints the extack message followed by the
generic "We have an error talking to the kernel" line. Every line after
the first then goes to stdout as a bare, unprefixed line. TAP parsers
will not treat those lines as part of the result.

The commit message names older iproute2 as the reason for this skip
path, so this case is likely to come up in practice.

_xfail_rejected() in this same patch already trims the tc error to its
first line with err.partition("\n")[0]. Could the skip path do the
same, perhaps through a shared helper?

police_params() is not changed later in the series, so this is still
present at the end.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215234136.574254-1-mohsin.bashr%40gmail.com
