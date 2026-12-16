Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404886;
	b=MdnaKn0BkeYW5U9T614a4UqyDdTLQXrqhNcSl0RFhFOOTkdudE59L13gA+7oC5HXHsM8
	 1+fEWnAHfmiEF5QNrOHa6iqGTWD4jY4Z7Xo6foOzvT7Gsq5Q0WUDq9vlINk9OeMBaQ6f8
	 gnMfoSskM0b42GVB43Xf/asBvxN+4PLWbL706rSEx+Ql8kG2jrM8udaymQq3GqN4loHBN
	 FW7JsmPMpDL1FL3HISEe9MtlTI8aOT6nVrHsj8hddCNSILl0KCJGxXNkMaPBCEQ2qh4UG
	 lsUVf9MyJC8og4Xb034LyuxJS+tEJFYeCWFaiid3zIjaKk/nnC5QdfTNQQX1vVnu0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404886;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0Yo1D7P4llzBMyjm2E9nyOmelA9TnDxsFpEvjM0ax9o=;
	b=0FEpGiuSEdTS/c/KXezrvi69OJwUtgPagw4MEa897YajETKHECgheRsUTkt16FkixP2Z
	 FKG1ReHXIarxNzw06dJHXIQ6hjIYaW1p/bQ2qwDfej6a3ZJCkJ11P/20QlFvF2gVsQJ+8
	 mOhBVGdOxfF02Jlw6UCYorpR400GH7+I0FGfuTQICP66hrF+Uk6d49mfm2S4dYF6GY71v
	 xY/ccmT2uKdvoZfhLL90pMLiBkoDAwQBttjZmygPEAkBenwQM8BANV2Cyn1tpEOC+20jB
	 elIwOohGEznvpLs2GsOo6mmB/OOMFgbXb83AD5rHijojX/FfPwDeLuMjKpOLG35NwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrXor0PN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB25606A31D;
	Wed, 16 Dec 2026 07:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrXor0PN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9E61F00936;
	Wed, 16 Dec 2026 07:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797404886;
	bh=0Yo1D7P4llzBMyjm2E9nyOmelA9TnDxsFpEvjM0ax9o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SrXor0PNS3XAy2kWuBAP7iTJdaMYgwa29o/egqgmhnGU2pznbMQuFddnjsXj4kMdR
	 hwpY1Qjf+zPPMrMgeXToNbAilmiHFRkuaPkLPARsAW7j07FPQUKP8/RFxJjq4BGOwy
	 KAeNRV4NLLJ3fkUbVaVwCPwDecYACU09vV+5WcimD+M63WCSoC7gIQGPNELZytnMSz
	 TiXaUArUuYB+XnYEsTqT0txYVm77c7k36v+IA1H6ejoESnS3EjrigQlU0kZgg8/dPN
	 /jeZxscjVCZqjGEAlUcdQxQHzID5E3jFMeUPBXb35Aplk1WeTtFe66C2sd7cMzlypy
	 tGQEZYYUIpHNQ==
Subject: Re: [PATCH net v5] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, security@kernel.org
Date: Wed, 16 Dec 2026 07:08:04 +0000
Message-ID: <179740488493.3136.15145237081433557499@kernel.org>
In-Reply-To: <20261211-tls-rxlist-rmem-v5-1-eae844a31dff@certik.com>
References: <20261211-tls-rxlist-rmem-v5-1-eae844a31dff@certik.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] tls: blocking tls_sw_recvmsg() deadlocks in zero-window band
  below sk_rcvbuf
- [Medium] The commit message says the reader will "Stop and drain when
  charged rx_list memory reaches sk_rcvbuf".
- [Medium] Once ctx->rx_list_forced is set, the MSG_PEEK gate in
  tls_sw_recvmsg() (net/tls/tls_sw.c:1979-2004) refuses to decrypt more…
- [Medium] tls: marked-peek reservation in tls_sw_recvmsg() reclaimed
  before charge
- [Medium] tls: forced-peek reserve uses non-copy anchor truesize equal
  to tcp_inq()
- [Low] The INT_MAX guard on sk_rmem_alloc is a non-atomic check-then-
  add.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the async
  zero-copy non-peek receive path pins unaccounted memory without bound.

--

tls: charge decrypted records held on rx_list to the socket

This patch charges decrypted cleartext skbs kept on the TLS rx_list to the
socket's receive memory. If the normal reservation fails, one record is
force-charged and later MSG_PEEK decryption stops while the forced marker
is set. It also charges records requeued by splice and read_sock, sends a
TCP window update when charged rx_list memory is freed, and exports
sk_forced_mem_schedule() and __tcp_cleanup_rbuf() for modular TLS.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..14de1af13ed65 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1840,6 +1844,69 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)
>  	release_sock(sk);
>  }
>  
> +static bool tls_rx_list_charge(struct sock *sk, struct tls_sw_context_rx *ctx,
> +			       struct sk_buff *skb, bool retain)
> +{
> +	unsigned int rmem, rcvbuf, size;
> +	bool failed, overflow;
> +
> +	if (skb->sk)
> +		return false;
> +
> +	rmem = atomic_read(&sk->sk_rmem_alloc);
> +	rcvbuf = READ_ONCE(sk->sk_rcvbuf);
> +	size = skb->truesize;
> +	overflow = size > INT_MAX || rmem > INT_MAX - size;
> +	failed = overflow || rmem >= rcvbuf || size > rcvbuf - rmem ||
> +		 !sk_rmem_schedule(sk, skb, size);
> +	if (failed) {
> +		if (retain) {
> +			ctx->rx_list_forced = 1;
> +			if (overflow)
> +				return true;
> +			sk_forced_mem_schedule(sk, size);
> +		} else {
> +			return true;
> +		}
> +	}
> +	skb_set_owner_r(skb, sk);
> +	return failed;
> +}

[Severity: Low]
Does the INT_MAX guard here hold when other code writes sk_rmem_alloc at
the same time? The overflow and rcvbuf checks use an atomic_read()
snapshot. The add happens later, in skb_set_owner_r().

lock_sock() does not keep out every writer. sock_queue_err_skb(), which
TX timestamps use from driver or qdisc completion context, checks and adds
without the socket lock:

net/core/skbuff.c:sock_queue_err_skb() {
	if (atomic_read(&sk->sk_rmem_alloc) + skb->truesize >=
	    (unsigned int)READ_ONCE(sk->sk_rcvbuf))
		return -ENOMEM;
    ...
	atomic_add(skb->truesize, &sk->sk_rmem_alloc);
    ...
}

Take SO_RCVBUFFORCE with sk_rcvbuf = 2147483646. Say the reader sees
rmem = rcvbuf - size, so its checks pass. An error-queue skb with a
truesize smaller than size can then pass its own check and be added
before skb_set_owner_r() runs. The final value is above INT_MAX and the
signed counter wraps negative.

The marked-peek reservation in tls_sw_recvmsg() uses the same snapshot
pattern. The commit message says "the socket counter never wraps from
this charge path". Is that accurate when this race is possible?

[ ... ]

> @@ -1904,6 +1976,33 @@ int tls_sw_recvmsg(struct sock *sk,
>  
>  		rxm = strp_msg(tls_strp_msg(ctx));
>  		tlm = tls_msg(tls_strp_msg(ctx));
> +		if (is_peek && ctx->rx_list_forced) {
> +			struct sk_buff *head = skb_peek(&ctx->rx_list);
> +			struct sk_buff *tail = skb_peek_tail(&ctx->rx_list);
> +			unsigned int reserve, rmem;
> +

[ ... ]

> +			reserve = max_t(unsigned int,
> +					tls_strp_msg(ctx)->truesize,
> +					SKB_TRUESIZE(0) + PAGE_SIZE +
> +					PAGE_ALIGN(rxm->full_len));
> +			rmem = atomic_read(&sk->sk_rmem_alloc);
> +
> +			if (rmem >= (unsigned int)READ_ONCE(sk->sk_rcvbuf) ||
> +			    reserve > INT_MAX || rmem > INT_MAX - reserve ||
> +			    !__sk_rmem_schedule(sk, reserve, false))
> +				goto recv_end;
> +		}

[Severity: Medium]
Is tls_strp_msg(ctx)->truesize the right size for this reservation in
the default non-copy strparser mode?

In that mode the anchor does not describe one record.
tls_strp_read_sock() passes tcp_inq() to
tls_strp_load_anchor_with_queue(). That sets strp->anchor->truesize to
offset + len, which covers the whole unread TCP receive queue.
tls_strp_msg_load() only reloads the anchor with stm.full_len when
force_refresh is true. tls_read_flush_backlog() returns false for
records inside a 128 KiB flush window while tcp_inq() is larger than
the maximum record. On those iterations released stays false, so the
anchor keeps the truesize based on tcp_inq().

On a marked peek that decrypts two or more queued records, reserve can
therefore be the size of the entire receive queue, potentially
megabytes. That value feeds both the INT_MAX test and
__sk_rmem_schedule().

On a SO_RCVBUFFORCE socket near INT_MAX, or under a tight memcg or
tcp_mem limit, the peek can stop short for a record that would have
fit. When the schedule succeeds, sk_forward_alloc, the memcg charge
and tcp_memory_allocated all grow by that amount for every record.
Most of it is then reclaimed again. The inflated charge can also push
the protocol into memory pressure.

In non-copy mode the anchor is not what ends up on rx_list. The record
queued there is a separately allocated cleartext skb. Should the anchor
truesize only be considered when ctx->strp.copy_mode is set, where
tls_strp_msg_detach() hands the anchor itself to the caller? In
non-copy mode, is SKB_TRUESIZE(0) + PAGE_SIZE +
PAGE_ALIGN(rxm->full_len) alone the intended estimate?

[Severity: Medium]
Is the reservation made here still in place when the record is
charged?

__sk_rmem_schedule() only raises sk_forward_alloc. Before
tls_rx_list_add() runs, tls_rx_rec_done() calls
tls_strp_msg_consume(), which ends in tcp_read_done() freeing the
encrypted TCP skbs. Each sock_rfree() goes through sk_mem_uncharge()
and sk_mem_reclaim(). With sk_reserved_mem at 0, that hands back all
but a partial page of sk_forward_alloc to the memcg and to
tcp_memory_allocated. tls_read_flush_backlog() can also use the
forward allocation for incoming segments. Most of the pages reserved
here are gone before the cleartext skb needs them.

In the synchronous MSG_PEEK path, skb_copy_datagram_msg() runs in the
same window. Faulting in an untouched user buffer can take the
headroom that was just released. So can any other task in the same
memcg.

tls_rx_list_charge() then runs with sk_forward_alloc below a page. The
gate here only rejects rmem >= sk_rcvbuf. It does not compare reserve
with sk_rcvbuf - rmem. The new skb's truesize may not fit in the
remaining rcvbuf, or sk_rmem_schedule() may now fail. Either way the
record is force-charged again by sk_forced_mem_schedule(). That charges
the memcg with __GFP_NOFAIL and adds to tcp_memory_allocated past
tcp_mem[2].

rx_list_forced can be set while rmem is still below sk_rcvbuf. This
happens after an earlier memcg or tcp_mem failure, after a non-peek
read drained part of rx_list, or after sk_rcvbuf grew slightly. Each
marked peek can then force one more record until rmem crosses
sk_rcvbuf. The per-socket overshoot stays bounded. Still, this is not
the "only one record can be force-charged" behaviour the commit
message describes, and it can take a memcg past memory.max.

Would it help to reject the peek when reserve exceeds
sk_rcvbuf - rmem, and to make sure the reservation survives until the
charge, for example by charging darg.skb before tls_rx_rec_done()? I
am not sure which ordering is cleanest here.

[Severity: Medium]
Can a reader that only uses MSG_PEEK get stuck here on data that has
already arrived?

rmem is the whole sk_rmem_alloc, which also counts the still-encrypted
skbs on sk_receive_queue. tls_rx_rec_done()->tcp_read_done() frees those
TCP skbs when a record is decrypted. So decrypting a queued record only
changes the total by about the cleartext truesize minus the encrypted
truesize. This gate still checks the total before decryption.

Once rx_list_forced is set, a peek-only reader frees nothing. rx_list
drains only on a non-peek read. The TCP queue drains only when TLS
decrypts, and this gate now prevents that.

tcp_read_done() is never reached, so tcp_rcv_space_adjust() never grows
sk_rcvbuf and the receive window stays closed. Every later peek returns the
same short count. If only part of a record is queued, a blocking
MSG_PEEK | MSG_WAITALL can sleep in tls_rx_rec_wait() for a record the
peer cannot send.

The marker is also easy to set. tls_rx_list_charge() compares the same
total against sk_rcvbuf, and each cleartext skb is charged its full
truesize (at least SKB_TRUESIZE(0) + PAGE_SIZE). A peer that sends small
TLS records can therefore leave very little data peekable. The testing
notes show "A 2048-record peek stopped at 46 bytes" with a 256 KiB rcvbuf.

The commit message says:

    Later peeks retry the reservation, so they can progress once memory
    becomes available or the receive buffer grows

With a peek-only reader and a fixed rcvbuf, what would cause either of
these? Before this patch all queued data could be peeked, as it can on
plain TCP.

[ ... ]

> @@ -1967,7 +2066,16 @@ int tls_sw_recvmsg(struct sock *sk,
>  put_on_rx_list:
>  				decrypted += chunk;
>  				len -= chunk;
> -				__skb_queue_tail(&ctx->rx_list, skb);
> +				if (tls_rx_list_add(sk, ctx, skb, false,
> +						    !async || is_peek)) {
> +					async_retry = async && !is_peek;
> +					goto recv_end;
> +				}
> +				if (atomic_read(&sk->sk_rmem_alloc) >=
> +				    READ_ONCE(sk->sk_rcvbuf)) {
> +					async_retry = async && !is_peek;
> +					goto recv_end;
> +				}

[Severity: High]
Does this stop condition fire early enough to avoid the wait it is
meant to prevent?

It only drains or stops once sk_rmem_alloc reaches sk_rcvbuf, and
tls_rx_list_charge() admits records up to that same limit. TCP closes
the receive window before that point. __tcp_select_window() works from
tcp_space(), which subtracts sk_rmem_alloc from sk_rcvbuf. It returns
0 when:

	if (free_space < (allowed_space >> 4) || free_space < mss)
		return 0;

Take sk_rcvbuf = 262144 with the default 50% scaling ratio, so
allowed_space >> 4 is 8192. Say charged rx_list records bring
sk_rmem_alloc to 249600. Both the admission test and this check pass,
but free_space is 6272 and the advertised window is zero. A large
rcv_mss on loopback or jumbo-frame links widens that band.

The loop then continues without draining rx_list. With
decrypted + copied < target and no complete record ready, the next
iteration sleeps in tls_rx_rec_wait(). The peer cannot send the rest
of the record while the window is zero. The rx_list memory that keeps
the window closed is only released by this same reader.

This affects two cases:

- async non-peek reads that land on rx_list (kvec callers such as
  kernel_recvmsg(), or records larger than the remaining len) with
  MSG_WAITALL or SO_RCVLOWAT
- a blocking MSG_PEEK | MSG_WAITALL, even with synchronous crypto

The reader keeps ctx->reader_present set while it sleeps. Other
readers on the socket queue behind it until a signal or SO_RCVTIMEO
ends the wait.

Should the stop test ask whether TCP can still open the window for the
next record, for example tcp_space() against the pending record size,
rather than compare against sk_rcvbuf itself? Or should the reader
return or drain whenever rx_list holds charged memory and it is about
to block in tls_rx_rec_wait()?

[Severity: Medium]
The commit message says:

    Stop and drain when charged rx_list memory reaches sk_rcvbuf, so a
    blocking reader does not wait for a record that cannot arrive.

Does this check actually measure rx_list memory? TCP charges every skb on
sk_receive_queue to sk_rmem_alloc through skb_set_owner_r(). In non-copy
strparser mode those encrypted skbs stay queued until they are decrypted.
The admission test in tls_rx_list_charge() uses the same total:

	failed = overflow || rmem >= rcvbuf || size > rcvbuf - rmem ||
		 !sk_rmem_schedule(sk, skb, size);

During bulk receive with a slow reader, TCP can keep sk_rmem_alloc close
to sk_rcvbuf. Either check can then fail after a single rx_list record,
however small rx_list is.

Async non-peek reads that don't use zero-copy include kvec readers and
records larger than the remaining len. For these, each failure sets
async_retry, waits for all in-flight decrypts, drains rx_list and starts
again at recv_again:

	if (async_retry && err >= 0 && len &&
	    decrypted + copied < target &&
	    skb_queue_empty(&ctx->rx_list)) {
		...
		goto recv_again;
	}

Wouldn't this cut the async batch down to about one record exactly when
the connection is busy?

The synchronous MSG_PEEK path goes through the same post-add check. A peek
can therefore stop after one record whenever the encrypted backlog holds
rmem at or above sk_rcvbuf. The testing notes say the async path was only
reviewed from code.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Still,
the new stop only covers records that go onto rx_list. Can the async
zero-copy path still pin an unbounded amount of unaccounted memory?

Consider a TLS 1.2 async AEAD (ctx->async_capable set) and a non-kvec,
non-peek read where to_decrypt <= len, so darg.zc is true. For each
record, tls_decrypt_sg() does:

	if (unlikely(darg->async)) {
		err = tls_strp_msg_hold(&ctx->strp, &ctx->async_hold);

tls_strp_msg_hold() clones the TCP skbs behind the record, or queues the
copy-mode anchor, with no owner, so nothing is charged for them. Then
tls_rx_rec_done()->tcp_read_done() frees the originals. sk_rmem_alloc
drops and TCP reopens the window, while the clones keep the pages alive.

Zero-copy records never reach put_on_rx_list, so the new rmem check above
(inside the if (!darg.zc) block) never applies to them. The loop keeps
running while len > 0. async_hold is purged only in
tls_decrypt_async_wait():

	__skb_queue_purge(&ctx->async_hold);

That runs at recv_end, or on -EBUSY when the crypto backlog is full.

Could one recvmsg() with a large len (up to MAX_RW_COUNT) pin roughly that
much encrypted data outside socket, tcp_mem and memcg accounting? The
iovecs can alias a small user buffer, so the reader's own memcg charge
stays small.

Repeated over several sockets, this would cause the same cross-cgroup
global OOM that the commit message describes, through async_hold instead
of rx_list.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-tls-rxlist-rmem-v5-1-eae844a31dff%40certik.com
