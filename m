Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489923;
	b=lBKXehUgf1F1hGHmgG5YAkG12Fruw0M8LNpqd1sEe+xhQZWG6erIeHFnWtj/OYzKswot
	 KzJtPWiG6EhNpcVTfw/7EQgkI9rYR7Ddo0wCFCXJMNEjVdjb0E4ajdM0ZiRBKC2onjk3U
	 ozlLj8pxU7EoR6i0tm1RJ+EEO46FSb2TEDu9uhSRVXt/trlXnJEhjUClWZcGNjO+SgTpT
	 V44tFgm06dhu5a3ZXizKGp/kCDYRWMGixLOcPJ3mHli9/wyAG2XI+QEfz82kgOqawhVwT
	 /70gTWIJqnCOf/c2JLzo6tu19C/KRbUg4X5PgyXH1dls5VmDwnLVcCJQ7D1GY6+3Rxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489923;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RujR2bbHn92bAQn4lF2VN/7LV4a1S7xHYLRx9ZAl5wc=;
	b=JZl/0a+qKQvEaDYPjp0IRocVJ2ryZC/JEEq5VMzqu41qsANUJgiZ15P2ux7d9LVnXoDo
	 SQeft5NkFyw5fITtzfR/DcN4zLpOp/YzNjkW4BTWBpm2g1vDH/ofpBmGc85otSlOi4Gul
	 ARunlsTbWsgiAGRh+pYPsa7TdIh3Y7FbjpUp1x/KxRh2cAkfLzQpST6jdIqRum7NLZcD8
	 y4DQSvp/MWF6tzJWWaPDVzoAnAr6Zkng9N91T1CFlIl6/K+6JdYy1KVUZ7ZkdnBgpc5kT
	 kuupgwkDwQv46RERrLGKWF8Q/cAy5Sh78gEfzKvEA0ivVYPl3n1K9sEEVztM4ggfmlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd4AYZB7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2FC606A322;
	Thu, 17 Dec 2026 06:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd4AYZB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671001F00936;
	Thu, 17 Dec 2026 06:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489923;
	bh=RujR2bbHn92bAQn4lF2VN/7LV4a1S7xHYLRx9ZAl5wc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bd4AYZB7Eji4tPks6b6zuqAvPuZtRFfFfc5AsliMMYfqFJ9k92xaLw+GKszh9nkPD
	 C694pnDXq2G0saqDmedy2RY8rQgBOn9GiU562vwuQj3nfbpm3jNrgF8Zm4gV+2RN4I
	 Gp2ZSr0m47nxQelK5rpCHX4G2UGf+OzrL2JWCb1KbDJ494viGv2wpXKoAg+bYWbx6K
	 k0fsM3SvjFXRR/hTQHpZdR0y/AcTszOUJpehNd67sRJ6K2Wc4Mc/ynvcy72Ey7xz6j
	 xFJvw2LZmtGehnQ5cuPyoubzbM/UdACpHiiU7HVZQKYcPYhpzOpG4/ziZTaQ2Oaglf
	 CLYOvG2wCirwA==
Subject:
 Re: [PATCH net 1/2] tcp: record the TSval of ACKs sent by a request socket
From: netdev-bot+sashiko@kernel.org
To: tobias@hueske.digital
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 06:45:21 +0000
Message-ID: <179748992191.3147.8934229598109959133@kernel.org>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
References: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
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

- [Medium] The patch reads the TSval at function entry (`u32 tsval =
  tcp_rsk_tsval(tcp_rsk(req));`, tcp_ipv4.c:1090 / tcp_ipv6.c:1224).
- [Low] tcp_v4_reqsk_send_ack() (net/ipv4/tcp_ipv4.c:1155-1156) and
  tcp_v6_reqsk_send_ack() (net/ipv6/tcp_ipv6.c:1284-1285) update…

--

tcp: record the TSval of ACKs sent by a request socket

This patch stores the TSval of ACKs sent by a request socket in
snt_tsval_last. These are the out-of-window, PAWS-rejected and challenge
ACKs, and the change lets tcp_check_req() accept a peer that echoes that
TSval. It fixes stalls with TCP_DEFER_ACCEPT, where such echoes were
dropped as TcpExtTSEcrRejected, and it changes both the IPv4 and IPv6
reqsk send_ack paths.

> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index c817120aa1480..5367d9dc34cf7 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -1087,6 +1087,7 @@ static void tcp_v4_timewait_ack(struct sock *sk, struct sk_buff *skb,
>  static void tcp_v4_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
>  				  struct request_sock *req)
>  {
> +	u32 tsval = tcp_rsk_tsval(tcp_rsk(req));

[Severity: Medium]
Can the later store move snt_tsval_last backwards, or even below
snt_tsval_first?

The TSval is now read when the function starts. The TCP-AO/MD5 key setup
runs after that: tcp_ao_do_lookup(), kmalloc(GFP_ATOMIC) and
tcp_v4_ao_calc_key_rsk(). Only then is the value written to
snt_tsval_last.

Request sockets are handled without a lock. tcp_synack_options() writes
the same fields from other CPUs, and nothing orders those writes against
this store:

net/ipv4/tcp_output.c:tcp_synack_options() {
    ...
		if (!tcp_rsk(req)->snt_tsval_first) {
			if (!opts->tsval)
				opts->tsval = ~0U;
			tcp_rsk(req)->snt_tsval_first = opts->tsval;
		}
		WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, opts->tsval);
    ...
}

A SYNACK retransmit can land between the read and the store. The older
TSval then overwrites the newer one, and the peer's echo of that SYNACK is
dropped as TcpExtTSEcrRejected. The commit message mentions this race.
Reading the TSval before the AO crypto makes the window wider than before
this patch, though.

There also seems to be a case where last ends up below first.
tcp_conn_request() hashes the req before it sends the first SYNACK:

net/ipv4/tcp_input.c:tcp_conn_request() {
    ...
		if (!want_cookie &&
		    unlikely(!inet_csk_reqsk_queue_hash_add(sk, req))) {
			...
		}
		af_ops->send_synack(sk, dst, &fl, req, &foc,
    ...
}

Another CPU can process a segment for the same 4-tuple in that gap. If it
has no ACK flag, a non-zero TSecr, and is out of window or TSecr-rejected,
it reaches the reqsk send_ack. It is not rate limited, because
last_oow_ack_time is still 0:

CPU1                                  CPU2
tcp_conn_request()
  inet_csk_reqsk_queue_hash_add()
                                      tcp_check_req()
                                        tcp_v4_reqsk_send_ack()
                                          tsval = T1
  send_synack()
    tcp_synack_options()
      snt_tsval_first = T2
      snt_tsval_last = T2
                                          snt_tsval_last = T1

With last < first, the check in tcp_check_req():

	tsecr_reject = !between(tmp_opt.rcv_tsecr,
			tcp_rsk(req)->snt_tsval_first,
			READ_ONCE(tcp_rsk(req)->snt_tsval_last));

evaluates between(x, T2, T1). That wraps in u32 and accepts almost any
TSecr.

Would this turn off the check from 3ba075278c11 for this request until
the next SYNACK or reqsk ACK?

Could the TSval be read just before the store instead? The store could
also only move snt_tsval_last forward (for example with after()), and be
skipped while snt_tsval_first is still 0.

tcp_v6_reqsk_send_ack() has the same pattern.

>  	struct tcp_key key = {};
>  
>  	/* sk->sk_state == TCP_LISTEN -> for regular TCP_SYN_RECV
> @@ -1148,11 +1149,17 @@ static void tcp_v4_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
>  			key.type = TCP_KEY_MD5;
>  	}
>  
> +	/* tcp_check_req() accepts a TSecr between the first and the last TSval
> +	 * the request socket sent: record the one of this ACK.
> +	 */
> +	if (inet_rsk(req)->tstamp_ok)
> +		WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, tsval);

[Severity: Low]
Can this record a TSval that is never sent?

The ACK is sent with tsecr = req->ts_recent. tcp_v4_send_ack() only adds
the timestamp option when tsecr is non-zero:

net/ipv4/tcp_ipv4.c:tcp_v4_send_ack() {
    ...
	if (tsecr) {
		rep.opt[0] = htonl((TCPOPT_NOP << 24) | (TCPOPT_NOP << 16) |
    ...
}

tcp_openreq_init() sets ts_recent from the TSval of the SYN, and
tcp_check_req() can update it later. A peer whose TSval is 0 leaves
tstamp_ok set with ts_recent == 0. The ACK then carries no timestamp
option, but snt_tsval_last still moves to the current TSval.

That does not match the new comment ("record the one of this ACK"). It
also differs from tcp_synack_options(), which only updates
snt_tsval_last in the branch that actually sends OPTION_TS.

Should the condition match the one the sender uses, for example:

	if (inet_rsk(req)->tstamp_ok && req->ts_recent)

The same applies to tcp_v6_reqsk_send_ack(), because
tcp_v6_send_response() also only adds the option when tsecr is non-zero.

> +
>  	/* Cleaning ECN bits of TW ACKs of oow data or is paws_reject */
>  	tcp_v4_send_ack(sk, skb, seq,
>  			tcp_rsk(req)->rcv_nxt,
>  			tcp_synack_window(req) >> inet_rsk(req)->rcv_wscale,
> -			tcp_rsk_tsval(tcp_rsk(req)),
> +			tsval,
>  			req->ts_recent,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-tsecr-reqsk-ack-v1-0-de83533e284d%40hueske.digital
