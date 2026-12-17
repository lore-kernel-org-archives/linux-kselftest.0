Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489925;
	b=eeJzg8l3kINvROBoUpVoXZCskpri4M/KjPM6w/+2wa5zG+qoAlXoG/WPyR8rpWQpOSja
	 BaynJ3jdOFxgl6Qc2wHnJ0wiqPB9CZp0gAF2R6uKbBSAE1CzuqkjmmNXGElo7fXUAEYK4
	 cr6UYXzJaOBNqSyi+Kqcl9p81eurhC46tT+L0IANrdK9L6DDAxyZZSeDytaszY7Tx0GYt
	 P2R9pXYn/V9Zg9s60RomQXtRvri+uLrqmCNN2B05yMyVSe0vOiM2NCKdZFQwf/h9c2Ozl
	 d/NziPEQqYX88Gwjn5Sw6KXBYSpx55RPs41ovtShRT2Lr2do0WWFlUbwaFcA8GybsfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489925;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cDAIUCBeYqATqpNy2w0TfDd5ol1lfA6BKow6RKGexKI=;
	b=3YrimbViwqqTYfCilhLfoF0vWoHXJ3aq/dnBSzCA11qsy/rLbmi7nr6GN3vMgYA00mrC
	 7QCHlj3Xrr1y6yR2cdwGJ1KLpiIIsgpIBHr3AZxexVrfi2/XILgnL8zqln91o+IiZaRkN
	 OsXA++liie7ftz+AR4OpcYQ9DAamtEUpuuIptZGOagvZ2thqGSuYmu4JRhaWjw1Ikkeep
	 JBzt7bxAKjCBToGyZGtRmN9/RwiBEY5DLXsQ7gEv5ci0GH60V7O67mVYunYbzFmKlPIST
	 3rNwj0jhqaqAL5QS3MRE7wHOhvVJup8YWhrKUrokJ+4Ji1koOltLN5ycocImX1GtiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfYnIQx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED374606A337;
	Thu, 17 Dec 2026 06:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfYnIQx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A7C1F01566;
	Thu, 17 Dec 2026 06:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489924;
	bh=cDAIUCBeYqATqpNy2w0TfDd5ol1lfA6BKow6RKGexKI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nfYnIQx4hkmNGoFf4xL1pYkQKXiXrjZt8lSi/T0MRapwxFcMnYH98GNGvyCj33SSm
	 cExRrlEnnkHb+bNmpcqsluUif2MopUmMZ1g6RCY9u1xwsAB+3Dhm9dfVPfQW0o9EFj
	 NpyC9Ub7Cf3xvuLtAr5OL2UNOJkwwOmE4y9Rg6XUn6j7b7prhT69XtlVsy3LIDaEWl
	 mkZseR8VBObXJIknW33UaroQgef5Z+7RHYY3HF4MPI9hikQ94S0RaZSSv4noo2cQlB
	 gcSM0ul7QK9rMUpRpf+OTR5+ZeWkowz/TTo6xLiMCOCO//tQVE+N1R9FW3Z95v3fWz
	 TG1FKP8jyIJKQ==
Subject: Re: [PATCH net 2/2] selftests/net: packetdrill: add a TSecr test for
 ACKs of a request socket
From: netdev-bot+sashiko@kernel.org
To: tobias@hueske.digital
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 06:45:23 +0000
Message-ID: <179748992328.3147.10971007227406017785@kernel.org>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
References: <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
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

- [Medium] In
  tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt…
- [Low] tcp_ts_tsecr_reqsk_ack.pkt does not pass
  `--tcp_ts_tick_usecs=1000`, so packetdrill never checks the outbound…

--

selftests/net: packetdrill: add a TSecr test for ACKs of a request socket

This commit adds a packetdrill test in which a request socket is held in
SYN_RECV by TCP_DEFER_ACCEPT. The request socket answers a keepalive probe
with an ACK that carries a new TSval. The test then sends data that echoes
that TSval and expects accept() to succeed.

> diff --git a/tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt b/tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt
> new file mode 100644
> index 0000000000000..0910fdf367d2d
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// A request socket answers an out-of-window segment, such as a keepalive
> +// probe, with an ACK that carries a new TSval. A segment that echoes it
> +// must pass the TSecr check of the request socket.
> +
> +`./defaults.sh`

[Severity: Low]
This isn't a bug, but is the TS val 300 on the outbound reqsk ACK further
down actually checked?

The script does not pass --tcp_ts_tick_usecs=1000. Without it, packetdrill
uses the outbound TSvals only to learn the script-to-live offset and does
not compare them.

The other timestamp tests in this directory start with that option for this
reason. Examples are tcp_ts_recent_fin_tsval.pkt,
tcp_ts_recent_reset_tsval.pkt, tcp_old_ack_ts.pkt and
tcp_accecn_tsprogress.pkt, eight files in all.

The test still tells fixed and unfixed kernels apart, but only indirectly,
through whether the later data is accepted. The step described as "gets an
ACK with a newer TSval" is not asserted.

Adding the option would not fix the rounding concern on the data segment
below, because packetdrill's TSval tolerance would accept 299.

> +
> +    0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
> +   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
> +   +0 setsockopt(3, SOL_TCP, TCP_DEFER_ACCEPT, [5], 4) = 0
> +   +0 bind(3, ..., ...) = 0
> +   +0 listen(3, 1) = 0
> +
> +   +0 < S 0:0(0) win 20000 <mss 1000,sackOK,TS val 100 ecr 0>
> +   +0 > S. 0:0(0) ack 1 <mss 1460,sackOK,TS val 100 ecr 100>
> +
> +// TCP_DEFER_ACCEPT drops the bare ACK: the request stays in SYN_RECV.
> +  +.1 < . 1:1(0) ack 1 win 20000 <nop,nop,TS val 200 ecr 100>
> +
> +// A keepalive probe, one byte below the window, gets an ACK with a newer TSval.
> +  +.1 < . 0:0(0) ack 1 win 20000 <nop,nop,TS val 300 ecr 100>
> +   +0 > . 1:1(0) ack 1 <nop,nop,TS val 300 ecr 100>
> +
> +// Data that echoes that TSval completes the connection.
> +  +.1 < P. 1:11(10) ack 1 win 20000 <nop,nop,TS val 400 ecr 300>

[Severity: Medium]
Can this data segment be dropped on a fixed kernel now and then?

The ecr 300 here sits exactly on the upper bound that tcp_check_req()
accepts. packetdrill learns one script-to-live TSval offset from the
SYN-ACK. The live TSecr sent here is therefore the live SYN-ACK TSval + 200,
not the live TSval of the reqsk ACK.

On the kernel side, both TSvals are truncated to whole milliseconds. The
SYN-ACK TSval is skb_mstamp_ns divided by NSEC_PER_MSEC. The reqsk ACK
TSval comes from:

include/net/tcp.h:tcp_rsk_tsval() {
    return tcp_clock_ts(treq->req_usec_ts) + treq->ts_off;
}

The previous patch stores it in tcp_v4_reqsk_send_ack(), and the same
happens on the ipv6 side:

    if (inet_rsk(req)->tstamp_ok)
        WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, tsval);

The SYN is injected at script time 0, but only after socket(), the two
setsockopt() calls, bind() and listen() have run. The keepalive probe, in
contrast, is spin-waited to exactly +0.2s. So the real gap between building
the SYN-ACK and building the reqsk ACK can be slightly under 200ms.

If a millisecond boundary falls inside that shortfall, snt_tsval_last ends
up as SYN-ACK TSval + 199. tcp_check_req() then rejects the echoed
SYN-ACK TSval + 200:

net/ipv4/tcp_minisocks.c:tcp_check_req() {
    ...
    tsecr_reject = !between(tmp_opt.rcv_tsecr,
                            tcp_rsk(req)->snt_tsval_first,
                            READ_ONCE(tcp_rsk(req)->snt_tsval_last));
    ...
}

The segment is dropped as TCP_RFC7323_TSECR. No ACK is sent, because the
probe ACK set last_oow_ack_time 100ms earlier and the reply is
rate-limited. The accept() below then returns EAGAIN on the nonblocking
listener.

The chance per run is probably a few percent. The script runs three times
(ipv4, ipv4-mapped-ipv6 and ipv6), so this could show up as an occasional
CI failure.

The other SYN_RECV tests only echo the first SYN-ACK TSval, which maps
exactly.

Would echoing a value with some margin below the ACK TSval avoid this? For
example, ecr 250 maps to SYN-ACK TSval + 150. On an unfixed kernel,
snt_tsval_last equals snt_tsval_first, so that value is still rejected.
With the fix it is within range.

> +   +0 accept(3, ..., ...) = 4

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-tsecr-reqsk-ack-v1-0-de83533e284d%40hueske.digital
