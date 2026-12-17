Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518610;
	b=M6/Xn5NHG85Y20rA15YnClbt6r8xy+7qza5dIHYVZxpmY9quaZShywVqJYzktnIREotm
	 72AseGMsqd3KCBkkxA+3uVhJokY1nKf13j2fJScFaSwRUkf7VxgzJIH1WwOn9LeaQNido
	 EmkAF/NU9EikGhzxoCYdSJ5y+1ytFG2whh1DEE2/JE+27kdTVnoRo8fyRDi9kz304Yp3Z
	 4RuBJzdBItEpIIZAIhDQ/J3PnGJ8EBQxiObbfhDNKS62VmOcjwLatO/mTloBvG8zeWuFo
	 /fpwIUe/SkRPENOO4W6+84VrEUrS+4bIoEDdfTUB0u8QdE1cykPEzWhgURlgcWCjt1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518610;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pO5KUnbcR8aKdE1Suz86K9nUCC7ahsp3iY61rcaAeKY=;
	b=1n/lz2yqPfiv5wk2/wJfQH7W05ugCFb1Q0Ss+vh0gvREbQ9wVb+sF3tndMCK2xe767sl
	 uvFibgSMtHPfw4jgER+p/kkyLttsR7T15wy56lkoeXgASRwIUjxE9o0tIytNB1Kp8m1S9
	 Tg7MEE4fl0+9W64GmL0ol+6J79ZsGXJCweUImXTQTC7WaDIvtBnCjapKie15GUrVVvtsy
	 j0lQGCAc1LAm9hhOUMwofSRlx99qxMzGkWsdgSzNccl7OPRj7+m5PVhI1LUQQvbbAudIU
	 uqRnlm9CIgLN8gOwgO2sYpWcihicQwDRhbzswYmPDXfoUNe52aJ7N1uA+wJSgws3A/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzfgZ2Pd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED97606A33B;
	Thu, 17 Dec 2026 14:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzfgZ2Pd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056A11F01564;
	Thu, 17 Dec 2026 14:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518609;
	bh=pO5KUnbcR8aKdE1Suz86K9nUCC7ahsp3iY61rcaAeKY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QzfgZ2PdiKxX8qvw0wz5oJqqp2PLogpKXuBGN4zkkRW61mxQmONR023x6JMoSHL2n
	 MWFMrNl0KFUn2alXhOkCIiMeLY8tZYvyh0JJHPGpb7Sxys28tKuJspWab4HvTHQ4zU
	 9DxmJMxrLtTx5zncklvMvZwxWvd8YAz6FFPSBOlvZPiYqk8l6XcwhgIoCX3d960Xr/
	 QA49CAMtxArQgJQuWYafKbBKIMQs0f6FdYdWAa7nGbIHTu9Q/Dhjc2nfRtcfAdbtbw
	 SWwJhzvPyz6UY/jHbxmF2HPJXMrGTETfJJgsxwVjzJCs7ki7Qs9BPdLMTGWILhhfkG
	 JP6LZp3OigZ8Q==
Subject: Re: [PATCH net-next v3 04/11] selftests: drv-net: tc_flower_police:
 Test the policed rate and its scope
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 14:43:28 +0000
Message-ID: <179751860853.3147.3273120040919427816@kernel.org>
In-Reply-To: <20261215234136.574254-5-mohsin.bashr@gmail.com>
References: <20261215234136.574254-5-mohsin.bashr@gmail.com>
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

- [Low] selftests: drv-net: _iperf3() leaks server process and pipes on
  timeout

--

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> @@ -79,6 +110,80 @@ def _ctrl_rule(cfg, i=0):
>      return f"protocol ipv6 flower dst_ip {net[i + 1]}"
>  
>  
> +def _payload_mbit(mbit):
> +    # iperf3 rates only count the UDP payload
> +    return round(mbit * UDP_PAYLOAD / IP6_PKT_LEN, 3)
> +
> +
> +def _iperf3(cfg, dst_addr, bw_mbit):
> +    runner = Iperf3Runner(cfg, server_ip=dst_addr)
> +    server = runner.start_server(json=True)
> +    done = False
> +    try:
> +        runner.start_client(duration=MEASURE_SEC, omit=1,
> +                            udp_mbit=_payload_mbit(bw_mbit),
> +                            length=UDP_PAYLOAD)
> +        done = True
> +    except CmdExitFailure as ex:
> +        out = f"{ex.cmd.stderr} {ex.cmd.stdout}"
> +        raise KsftFailEx(f"iperf3 failed: {out}") from ex
> +    finally:
> +        server.process(terminate=not done, fail=False, timeout=5)
> +    return _rx_mbit(server.stdout)
> +
> +
> +def _rx_ivals(out):
> +    try:
> +        res = json.loads(out)
> +        if "error" in res:
> +            raise KsftFailEx(f"iperf3 server: {res['error']}")
> +        return [(i["sum"]["seconds"],
> +                 i["sum"]["bytes"] * IP6_PKT_LEN / UDP_PAYLOAD)
> +                for i in res["intervals"]
> +                if not i["sum"].get("omitted")]
> +    except (ValueError, KeyError) as ex:
> +        raise KsftFailEx(f"iperf3 server output: {out}") from ex
> +
> +
> +def _rx_mbit(out):
> +    ivals = _rx_ivals(out)
> +    secs = sum(secs for secs, _ in ivals)
> +    rx_bytes = sum(rx_bytes for _, rx_bytes in ivals)
> +    return rx_bytes * 8 / secs / 1e6 if secs else 0
> +
> +
> +def _check_rate(got, expect, what):
> +    low, high = expect * (1 - TOLERANCE), expect * (1 + TOLERANCE)
> +    ksft_ge(high, got, f"{what} above the expected {expect:.0f} Mbit/s")
> +    ksft_ge(got, low, f"{what} below the expected {expect:.0f} Mbit/s")
> +    return low <= got <= high
> +
> +
> +def _check_unpoliced(got, rate_mbit, what):
> +    ksft_ge(got, rate_mbit * (1 + TOLERANCE), f"{what} looks policed")
> +
> +
> +def _get_baseline(cfg):
> +    if cfg.baseline is None:
> +        cfg.require_ipver("6")
> +        cfg.baseline = _iperf3(cfg, cfg.addr_v["6"], OFFERED_MBIT)
> +        ksft_pr(f"Unpoliced UDP rate {cfg.baseline:.0f} Mbit/s")
> +    return cfg.baseline
> +
> +
> +def _check_baseline_rate(cfg):
> +    want = OFFERED_MBIT * (1 - TOLERANCE)
> +    baseline = _get_baseline(cfg)
> +    if baseline < want:
> +        raise KsftSkipEx(f"Baseline rate {baseline:.0f} Mbit/s too low, "
> +                         f"need {want:.0f} Mbit/s")
> +
> +
> +def _dst_ip_rule(cfg):
> +    dst = _add_secondary_addr(cfg)
> +    return f"protocol ipv6 flower dst_ip {dst}", dst
> +
> +
>  def offload_flags(cfg):
>      """
>      Check that a skip_sw police rule is offloaded and reported in_hw, and

[Severity: Low]
If the iperf3 server has not exited within 5 seconds,
server.process() raises subprocess.TimeoutExpired out of this finally
block. Looking at cmd._process_terminate() in lib/py/utils.py, when
communicate() times out the child is neither killed nor reaped, and
proc.stdout and proc.stderr are never closed.

Nothing registers a defer() for the server either. The iperf3 -s -1
process can therefore outlive the test case. Since ksft_run() catches
the exception and moves on, police_rate and police_isolation would run
with a stray server and its pipes still around. The server could also
still be bound to an address that the deferred cleanup has already
removed.

On the error path, where done is False, the TimeoutExpired from the
finally block also replaces the KsftFailEx raised for the client
failure. The iperf3 client error then only shows up as implicit
exception context instead of being the reported failure.

Could you catch TimeoutExpired here and kill and reap the server,
similar to what kperf.py does? Or do you think this is better handled
generically in cmd.process(), so that other background users get the
same cleanup?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215234136.574254-1-mohsin.bashr%40gmail.com
