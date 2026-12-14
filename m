Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278082;
	b=I+5CJZC3wDdjEcaos7ESHjvI3pTkEp7gasoqJiDLSHows3gnvNpXXf0q2vA7JFxuepQY
	 mpZPGkh2EvFCnPY/8WUpanmV1NJ+mAATjuKL5ocZEqPVITLGd2ictez7qTKgl4R1/UXNH
	 J3L5GwYF1G5tX4C1yZNObY2trX/Sgc8Va6dnMtg8YxcxVDGRvMdf7LDKMpycgic35t/sq
	 RR3sHvSpwd1llT+liwaI6yH5ruYiE/hlLF6XoWElQRFJpRD/MDo23wnDOKafl1xCEx99I
	 gqRlnJIjduK+JNH/40+NO7jJ2Fg2N5h566vr6BmKxEyWkM9b2O5LSWjoW2t748/sokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278082;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/5flBRnObhQOXG8B8tJ87XPVJSA3fayUSkvp6FFhG3A=;
	b=FtvCXMmTnuwgfukn4jdUDYCnANOUH7gWlKCFltPIG/LvMGUMN5OVH3BZ09v3doGeCiuO
	 QArdWYXnA5xX1JWk8uSmsd3dczYoM/QiOj8Gg+j3mSFiZdoX9/irVW2ZAPl0Knyym7luI
	 UL4Jn8W79AOrzcs2Bn0Z3t4HAFjZUas4u3A8c+SWnjkFw/y2rFA+aX1khF4AWqm95P5GK
	 1b4uPXJ/mOBKyOoOb92fKXb0lJ5N9HCcbPUwixCQvUQgyon8bhtE03oXQUNeUUJI4m7+R
	 ACed8Sgb1SIgauoXwssHys60Sce2Jk7555KhctITkUoMJVwObw5D2U7sUEi1SA8ftKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhpFl+ga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550BF606A322;
	Mon, 14 Dec 2026 19:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhpFl+ga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04EF41F01566;
	Mon, 14 Dec 2026 19:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278082;
	bh=/5flBRnObhQOXG8B8tJ87XPVJSA3fayUSkvp6FFhG3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BhpFl+ga7elaq32xCzBsWXTIR43MprIucI7qybowTK9xoNMTEb66nLgxRdGIou78H
	 NRcsm9Er7Gi8DMjusNYhh3OT5V4jGoi3ThnxuNtNL41gPzjHxeNvO3dbvZjOw/8xu/
	 dsR8rdSmAD6vHYM2sunD56436cUtGZNERMuKD0TR/bmFpaX7g1cunYFYy8UxdsWuEB
	 QnOtoTZ3Pu7AkhvHpNp96TrxRzuEdJVHbgLUesqMV3Eufe0B1KZ7N+cOEM153V7vX3
	 RzjYl7ov+c32vBJpSxzKABOHxFzayEmIyEoxF0796TL1rKZ2wP5E1Im+0fISpJO5il
	 Rk7e3VRYdwfkQ==
Subject: Re: [PATCH net v4] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, security@kernel.org
Date: Mon, 14 Dec 2026 19:54:40 +0000
Message-ID: <179727808049.3136.6098114296534792779@kernel.org>
In-Reply-To: <20261210-tls-rxlist-rmem-v4-1-444a3b8aec19@certik.com>
References: <20261210-tls-rxlist-rmem-v4-1-444a3b8aec19@certik.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] tls: blocking tls_sw_recvmsg() deadlocks in TCP zero-window band
  below rcvbuf
- [Medium] The commit message says async readers "stop and drain when
  charged rx_list memory reaches sk_rcvbuf".
- [Medium] A reader that only peeks can stall permanently once
  `ctx->rx_list_forced` is set.
- [Medium] tls: forced-peek reserve uses non-copy anchor truesize equal
  to tcp_inq()
- [Low] The marked-peek reservation in tls_sw_recvmsg()
  (`__sk_rmem_schedule(sk, reserve, false)`, with reserve > PAGE_SIZE)…

--

tls: charge decrypted records held on rx_list to the socket

This commit charges decrypted TLS records that are retained on rx_list
(by MSG_PEEK or partial reads) to the socket's receive memory. Normal
charges are bounded by sk_rcvbuf, and at most one record can be
force-charged. It also adds an async-read retry path, sends a TCP window
update when charged rx_list memory is freed, exports
sk_forced_mem_schedule() and __tcp_cleanup_rbuf(), and adds selftests.

[ ... ]

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..37fbc99074c40 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1904,6 +1975,32 @@ int tls_sw_recvmsg(struct sock *sk,
>  
>  		rxm = strp_msg(tls_strp_msg(ctx));
>  		tlm = tls_msg(tls_strp_msg(ctx));
> +		if (is_peek && ctx->rx_list_forced) {

[ ... ]

> +			reserve = max_t(unsigned int, tls_strp_msg(ctx)->truesize,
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
Is tls_strp_msg(ctx)->truesize a single-record size at this point?

In non-copy mode, tls_strp_read_sock() calls
tls_strp_load_anchor_with_queue(strp, inq) with inq = tcp_inq(sk).
That sets anchor->truesize to offset + len, which covers the whole
unread TCP receive queue.

tls_strp_msg_load() only reloads the anchor with stm.full_len when
force_refresh is true. tls_read_flush_backlog() returns false for
records inside a 128K window while tcp_inq(sk) > max_rec. So from the
second record of a marked peek, released is false and the anchor
truesize still spans everything queued in sk_receive_queue.

reserve then becomes offset + tcp_inq(sk), possibly several megabytes,
for every record. In non-copy mode the anchor itself never lands on
rx_list. The retained skb is a new cleartext skb for one record, and
only copy mode can hand the anchor over via tls_strp_msg_detach().

That seems to have two effects:

  - The INT_MAX - reserve check and __sk_rmem_schedule() test the size
    of the whole queue. A peek can stop early under a memcg limit, at
    tcp_mem[2], or on an SO_RCVBUFFORCE socket near INT_MAX, even when
    the record being decrypted would fit.
  - Each record raises sk_forward_alloc, tcp_memory_allocated and the
    memcg charge by the whole queue, and sock_rfree() and
    sk_mem_reclaim() then hand the excess back. That is O(records * inq)
    charge churn per peek. It can force proto_memory_pcpu_drain() and
    may push tcp_memory_allocated past tcp_mem[1] long enough to enter
    memory pressure spuriously.

Was the intent to size reserve from rxm->full_len alone, or to use the
anchor truesize only when ctx->strp.copy_mode is set?

[Severity: Medium]
Can a reader that only peeks stall here once rx_list_forced is set?

This gate exits before decrypting a record that tls_rx_rec_wait() has
already reported as ready. sk_rmem_alloc includes that record's ciphertext
in sk_receive_queue. The only path that releases it is the
decrypt-and-consume step that the gate skips:

  tls_rx_rec_done()
    tls_strp_msg_consume()
      tcp_read_done()
        tcp_eat_recv_skb()
          sock_rfree()

This sequence seems to reach that state:

  - a non-peek recv() partially reads a record while TCP's queue is near
    sk_rcvbuf
  - put_on_rx_list -> tls_rx_list_add(retain=true) cannot fit the
    remainder, so it force-charges it, sets rx_list_forced and leaves
    rmem > rcvbuf
  - every later MSG_PEEK, including a blocking MSG_PEEK | MSG_WAITALL,
    sees rmem >= rcvbuf and returns only the rx_list bytes

Peeks never consume, so TCP keeps advertising a zero window.
tcp_rcv_space_adjust() only runs from tcp_read_done(), so the buffer does
not autotune either. rx_list_forced is cleared only when rx_list becomes
empty.

Meanwhile tls_sk_poll() keeps reporting EPOLLIN because rx_list is not
empty:

    if (skb_queue_empty_lockless(&ctx->rx_list) &&
        (!tls_strp_msg_ready(ctx) ||
         READ_ONCE(ctx->key_update_pending)))
        mask &= ~(EPOLLIN | EPOLLRDNORM);

Take an application that peeks for a message spanning the rx_list record
and the next record, which is already fully queued on the socket. It would
spin forever. Plain TCP MSG_PEEK and the pre-patch TLS code both return
those bytes.

The commit message says:

  Later peeks retry the reservation, so they can progress once memory
  becomes available or the receive buffer grows

For a peek-only reader, isn't the memory counted here releasable only by
the decryption that this gate blocks?

[Severity: Low]
Does this reservation survive until the decrypted record is charged?

Between __sk_rmem_schedule() and tls_rx_list_add(), the loop runs
tls_rx_rec_done(). In non-copy mode that goes through:

  tls_strp_msg_consume()
    tcp_read_done()
      tcp_eat_recv_skb()
        sock_rfree()
          sk_mem_uncharge()
            sk_mem_reclaim()

sk_mem_reclaim() returns any reclaimable sk_forward_alloc of PAGE_SIZE or
more. reserve is larger than PAGE_SIZE, so this seems to include the
reservation that was just taken.

tls_rx_list_charge() then calls sk_rmem_schedule() again. Suppose global
or memcg pressure appears after the probe and that call fails. The
retained peek record then falls back to sk_forced_mem_schedule(), which
charges memcg with __GFP_NOFAIL and skips the tcp_mem limit.

Is this reservation a capacity probe rather than a guarantee for the
later charge? It also adds a charge/uncharge round trip against
memory_allocated and memcg on every marked-peek iteration.

The commit message also says "Reclaim any unused speculative receive
reservation on exit." Wouldn't the sk_mem_reclaim() added at end: then
usually have nothing left to reclaim?

[ ... ]

> @@ -1967,7 +2064,16 @@ int tls_sw_recvmsg(struct sock *sk,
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
Does stopping only at sk_rcvbuf leave TCP able to open a window for the
next record?

__tcp_select_window() advertises a zero window well before
sk_rmem_alloc reaches sk_rcvbuf:

    if (free_space < (allowed_space >> 4) || free_space < mss)
        return 0;

With sk_rcvbuf = 262144 and the default scaling, allowed_space is about
131072 and the cutoff is about 8192 bytes of free space. That means
sk_rmem_alloc around 249600 already gives a zero window. With a large
rcv_mss on loopback or jumbo-frame links, the cutoff moves tens of
kilobytes further below sk_rcvbuf.

Suppose the charged rx_list records leave sk_rmem_alloc in that band.
tls_rx_list_add() succeeds and this check does not fire. When
decrypted + copied < target (MSG_WAITALL or SO_RCVLOWAT), the loop
goes back to tls_rx_rec_wait() and sleeps while still holding the
charged records.

Part of the next record may still arrive under the last advertised
window, but rx_list alone keeps free_space below the cutoff. The window
stays at zero and the sender can only send zero-window probes. The rest
of the next record never arrives, so the reader sleeps until its
timeout, or forever.

This seems reachable on two paths:

  - async non-peek reads on TLS 1.2. Non-zc or ITER_KVEC callers such
    as kernel_recvmsg() queue records on rx_list before draining them.
  - blocking MSG_PEEK | MSG_WAITALL, including with synchronous crypto.

Before the patch the rx_list skbs were not charged, so decrypting
released the ciphertext, reopened the window, and these reads made
progress.

The commit message says the reader stops and drains "so a blocking
reader does not wait for a record that cannot arrive". Should the stop
condition instead check whether TCP can still advertise room for the
next record, for example via tcp_space() or the next record's length?
Comparing sk_rmem_alloc against sk_rcvbuf misses this band.

The peek_window_update test peeks with MSG_DONTWAIT, so it would not
catch a blocking peek stuck here.

[Severity: Medium]
The commit message says:

  Stop and drain when charged rx_list memory reaches sk_rcvbuf, so a
  blocking reader does not wait for a record that cannot arrive.

Is sk_rmem_alloc the right counter for that? On a kTLS socket it also
counts the TCP receive queue skbs that hold ciphertext tls_strp has not
consumed yet. They are released only through
tls_strp_msg_consume()->tcp_read_done()->tcp_eat_recv_skb().

Consider a receiver that is the bottleneck while the sender fills the
window. sk_rmem_alloc stays near sk_rcvbuf, and tls_read_flush_backlog()
keeps refilling it during the read. Each async non-peek record then
either fails the non-retained charge in tls_rx_list_charge():

    failed = overflow || rmem >= rcvbuf || size > rcvbuf - rmem ||
             !sk_rmem_schedule(sk, skb, size);

or trips the check after the add above. Both set async_retry and jump to
recv_end.

The retry path only resumes when the read is still below target:

    if (async_retry && err >= 0 && len &&
        decrypted + copied < target &&
        skb_queue_empty(&ctx->rx_list)) {
        ...
        async = false;
        async_copy_bytes = 0;
        goto recv_again;
    }

For a plain recv() without MSG_WAITALL, sock_rcvlowat() gives a target
of 1. Would the call now return after about one record? Before the patch
it kept submitting async decryptions while tls_strp_msg_ready() was true.

With MSG_WAITALL, wouldn't each pass become submit, then
tls_decrypt_async_wait(), then drain, then goto recv_again, with only
about one record in flight per wait?

The forced MSG_PEEK gate checks the same socket-wide total. It can also
stop while rx_list holds much less than sk_rcvbuf.

Could rx_list memory be tracked separately? If not, could the commit
message describe the threshold that is actually implemented and mention
the reduced async pipelining? The changelog notes that the async non-peek
path was reviewed from code but not exercised.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-tls-rxlist-rmem-v4-1-444a3b8aec19%40certik.com
