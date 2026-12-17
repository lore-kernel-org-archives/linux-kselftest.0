Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518612;
	b=TN4kU8I2hLJnUd4/T8SNL65rrUU4ulgLlcslROcoVSKkLzWz87ghUFrmPTMZHwEnIxAU
	 4C06NIOIf/932L3O22DgTqduoc9ZHvWyt6Qup89sPzRiM01AOYj44GaqujKoilGB2Y588
	 0MXQ14t/LYdIrbEHY7wc1Q1kvJO7o61HDqCXNYf+Zya51nUH4nE5XIXJVFok0GkZgRuVL
	 NiH5+Zk5zaMrXqhlzKCttwZjDGJAqrk56GpPUNsEdi2JPQ4BP8inbpe2jQs+uBEkJLr9i
	 OFXad+kk9QBWclaHEZQ7qzZkEHvJ1jHa8cutdoFTXEwz1Atts+sLc/0fFXU/jAIecSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518612;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7iWRTN4xGDixjpk/AJ0/4uBzC0V+AwpWA19BdsVVz8A=;
	b=N8NyPk7i479iiPbqAej9M7VXWfVSBzyZr8DDrsWR4oqA9nfWVsP2P3NYZ9So3y5jTg3T
	 G9pavUCQb8JoE+hl3ar4Kjt7inPKjwSNh7iv9D8Tzdi53uxSzHuRgKLsb0kwHPk4Ira84
	 vH3iiuPJIBC2u76dBBcEFRVYX2bW2ENqv8pY2TV8qqOctWX0TP0XU+99OhIk1H01AQgrn
	 hTnL1/4Uau9igX57kD2sU/R9D0zwqn5dtSnmk3PSo/105i902fteuNDOwQiYIDVIsqSn1
	 BYP6W3nutboerdiZmGRr2g2McTwWE7wZSOycyNoUU0m0PNOAB2sBMnEVvdNHnKLyb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf5Lr0JA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784D3606A687;
	Thu, 17 Dec 2026 14:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf5Lr0JA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD3E81F01570;
	Thu, 17 Dec 2026 14:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518612;
	bh=7iWRTN4xGDixjpk/AJ0/4uBzC0V+AwpWA19BdsVVz8A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Kf5Lr0JAI0ivtF8yNIAre9sm08nq2wxTI4W+lj+GJwd7+wynl3ZfVrrGshVxk7cvp
	 SYhPANT8Cbt5WHw4yGwUMOBndLCBbduCPQA2TyTcOTDYpXVolbBycFrktAN4qNrWxj
	 SGYxq0QPmGrBHTC99B2ZCbu5w3/ImMCjc8Pob2XChrhNc7e0cyxQj/A5aorjuomG4h
	 4PAekxyA+8Kp2Ic2u8r3KqC/I90rmkURnuARMpLA5LyiWhdSmD8uNE2dfxiQGT562X
	 wsm0jxCLNfkeTT3cjytm2tZnj0ihMWzRYm3jKJtwLtEk6HLFkcI7jPw4+c8DEbZKh+
	 aJLGTWVRaCjIg==
Subject: Re: [PATCH net-next v3 07/11] selftests: drv-net: tc_flower_police:
 Test multiple policers
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 14:43:31 +0000
Message-ID: <179751861128.3147.1161313515664534011@kernel.org>
In-Reply-To: <20261215234136.574254-8-mohsin.bashr@gmail.com>
References: <20261215234136.574254-8-mohsin.bashr@gmail.com>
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

- [Medium] police_shared_action() in
  tools/testing/selftests/drivers/net/hw/tc_flower_police.py checks the…

--

selftests: drv-net: tc_flower_police: Test multiple policers

This commit adds three tests to tc_flower_police.py: police_independent,
police_shared_action and police_priority. They check that a device keeps
separate policers apart, shares a policer when rules use the same action
index, and applies overlapping rules in priority order. A new helper,
_iperf3_flows(), runs two iperf3 UDP flows at the same time.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 95f99bf0e1991..0940a25c29f3c 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> @@ -381,6 +382,99 @@ def police_params(cfg, action, expect):
>      _check_rate(got, expect, "policed flow")
>  
>  
> +def _iperf3_flows(cfg, dsts, bw_mbit):
> +    runners = [Iperf3Runner(cfg, port=port, server_ip=dst)
> +               for dst, port in zip(dsts, rand_ports(len(dsts)))]
> +    servers, clients = [], []
> +    try:
> +        for runner in runners:
> +            servers.append(runner.start_server(json=True))
> +        for runner in runners:
> +            clients.append(runner.start_client(background=True,
> +                                               duration=MEASURE_SEC, omit=1,
> +                                               udp_mbit=_payload_mbit(bw_mbit),
> +                                               length=UDP_PAYLOAD))

[ ... ]

> +    return [_rx_mbit(server.stdout) for server in servers]

[ ... ]

> +def police_shared_action(cfg):

[ ... ]

> +    total = sum(_iperf3_flows(cfg, [dst1, dst2], RATE_MBIT * 4 // 5))
> +    _check_rate(total, RATE_MBIT, "aggregate of shared action")

[Severity: Medium]
Can this check fail on a device that shares the policer correctly?

Each value that _iperf3_flows() returns is a _rx_mbit() average taken over
that server's own non-omitted intervals. The two clients are started one
after the other with background=True. On a remote host each one gets its
own ssh Popen and its own iperf3 control handshake, so nothing limits the
start gap d between them.

Once the first flow stops, the later flow runs alone for about |d| seconds
at its full 80 Mbit/s offered rate. That is below the 100 Mbit/s policer,
so none of it is dropped, and all of it falls inside that flow's measured
window. The sum then comes out at roughly:

    100 + |d| * (80 - s_late) / MEASURE_SEC

Here s_late is the later flow's share of the policer while both flows are
running.

The commit message says:

    The second flow starts slightly later, so with a shared
    action the sum reads a few percent high, within the 10% tolerance.

That seems to hold only when d is small and the split is roughly fair.
The docstring itself notes that a shared policer does not guarantee a fair
share.

With s_late = 50, the 110 Mbit/s upper bound is crossed once |d| is above
about 1.67s. With s_late = 20, it is crossed once |d| is above about
0.83s. If |d| is above 1s, the earlier flow also runs alone for part of
its own window, which adds to the bias.

Would it be more robust to measure both flows over a common time window,
for example by trimming the intervals to the overlap, or to synchronize
the client starts?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215234136.574254-1-mohsin.bashr%40gmail.com
