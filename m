Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450387;
	b=2QrGmnZ5jsfUukh8TsWAPm+FDcmk2cb+gMsztIp8KmLiOqNdvlltMa06QV4veR8U0pz9
	 WyHoviTTkcmCGv8KIOCr6pGRFNW7XWj/jUIcRN/N+cLhU4cTljnnwrLKZJctQl/mtcveQ
	 PbkAez4IiiQgcfW+w1Sy2X131NueoAMEsCBsKvJHC8SPDhmSu3HzAihO4KUzGh977e5a9
	 /ZtDWmoPmnmUnikIlP/L54ujaDcfUO/SPr/NyfqarhgVpxTQrBw3SfTvvRskGxJp56n1u
	 Zf2TreHf08dDTFPuCxJfj4AfVdiuKIhzdmGXbfAsUcDeuwpQnjVTyPTm6f1lVI1U/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450387;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WCvtNl2jUDEi1pcqaO9MUk2c/2K9oAP4Ll3cHYDTSwM=;
	b=kLgWQNJRG9F0wE+1teVcSIdVvB3t5eIRw7VMaZsEpyaISZhcWtPB8bwW9hqZVI+ml4DT
	 59zmeVOlkcm2jRs0iuEr9GvDhzr5Apt7Ewb83qxniEC03lPJkaR/D2TuaqwXSQ+cqpPn4
	 irQrckwOzFtoUCT6gxuCfMBzibdgE/rpPjW0qTMmHllBfNtYxVPGwmDzKBUktYaUly9YK
	 hMwwMNQpueEfvd01w4gJeImUvaKHdZ3yHIJ78U/JR7HKgPYrnxY/znBFxQHJgWD2I6nHf
	 samgWrOTSpWK48tp3BWqKS4PRl6dUYNTKSFBCzcf62WyeeH0MQoC/W975dJBoMg885A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABSWUiL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6205C606A329;
	Wed, 16 Dec 2026 19:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABSWUiL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8AC1F00936;
	Wed, 16 Dec 2026 19:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450387;
	bh=WCvtNl2jUDEi1pcqaO9MUk2c/2K9oAP4Ll3cHYDTSwM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ABSWUiL2QfnZUHULBhazMY3SvhPvtyClGTsOFZSI3su3mfOhkJYKWTJonUchL13Ax
	 JqzxEC4Qw7cetFLDvUwvlEauN2j6apy6XbmHpltfBx0Xfb0TPPVnSmtHbNacNiJTEt
	 TtrSy3klaKfZbP8Ff2Qq2stANh+E5QykloVnqgMfQjZSiEa/V8q/2fWKSRWZ3suONs
	 jJ7utjCe2L5VJLTcyAQzPYSpjSBhBKNnQgH4mQypI6OgjFtEgVFYwotQUgs928yTN3
	 1M8izwYGTGx23Foy+icVK2B3b+SG3GF3Eg6LYqipt4gX28ujow5AtjPCGhFzeMxmRj
	 1c2EkydBhWcrg==
Subject: Re: [PATCH net v7] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, matttbe@kernel.org
Date: Wed, 16 Dec 2026 19:46:25 +0000
Message-ID: <179745038584.3136.12556123796969018497@kernel.org>
In-Reply-To: <20261215-tls-peek-rmem-v7-1-3d3de3e690c7@certik.com>
References: <20261215-tls-peek-rmem-v7-1-3d3de3e690c7@certik.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds tls_rx_window_stalled() in net/tls/tls_sw.c as
  a private copy of the zero-window decision in __tcp_select_window()…
- [Medium] tls: tls_sw_recvmsg() checks window stall before flushing
  backlog or rcvq

--

tls: charge decrypted records held on rx_list to the socket

This patch charges decrypted skbs kept on the TLS rx_list to the socket.
It limits the retained list to sk_rcvbuf, with at most one forced charge,
and sends a window update when charged records are freed. It also returns
a short read to blocking readers when TCP's receive window would be zero,
and adds selftests for splice requeue, window update and blocking peek.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..daa4f9c9c8a5a 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1840,6 +1846,107 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)
>  	release_sock(sk);
>  }
>  

[ ... ]

> +static bool tls_rx_window_stalled(struct sock *sk,
> +				  struct tls_sw_context_rx *ctx)
> +{
> +	int allowed_space = tcp_full_space(sk);
> +	int full_space = min_t(int, tcp_sk(sk)->window_clamp,
> +			       allowed_space);
> +	int free_space = tcp_space(sk);
> +	int mss = min(inet_csk(sk)->icsk_ack.rcv_mss, full_space);
> +
> +	return !skb_queue_empty(&ctx->rx_list) &&
> +	       (!tcp_receive_window(tcp_sk(sk)) || full_space <= 0 ||
> +		(free_space < (full_space >> 1) &&
> +		 (free_space < (allowed_space >> 4) || free_space < mss)));
> +}

[Severity: Medium]
Does tls_rx_window_stalled() match the zero-window decision TCP actually
makes? It compares the raw tcp_space() value. In both of its branches,
__tcp_select_window() first rounds free_space down to the window scale and
only then applies the thresholds:

net/ipv4/tcp_output.c:__tcp_select_window() {
    ...
	if (free_space < (full_space >> 1)) {
		...
		free_space = round_down(free_space, 1 << tp->rx_opt.rcv_wscale);
		...
		if (free_space < (allowed_space >> 4) || free_space < mss)
			return 0;
	}
    ...
shrink_window_allowed:
	/* new window should always be an exact multiple of scaling factor */
	free_space = round_down(free_space, 1 << tp->rx_opt.rcv_wscale);

	if (free_space < (full_space >> 1)) {
		...
		if (free_space < (allowed_space >> 4) || free_space < mss ||
			free_space < (1 << tp->rx_opt.rcv_wscale))
			return 0;
	}
    ...
}

Say the unrounded free_space is above max(allowed_space >> 4, mss) by less
than one window scale unit (up to 16 KiB with rcv_wscale 14). TCP then
selects a zero window, but tls_rx_window_stalled() returns false.

The shrink path also rounds before the full_space >> 1 test. Its extra
free_space < (1 << rcv_wscale) term has no counterpart here.

In that case the new check in tls_sw_recvmsg() passes and the reader goes
on to sleep:

	if (decrypted + copied && !tls_strp_msg_ready(ctx) &&
	    tls_rx_window_stalled(sk, ctx)) {
		async_retry = async && !is_peek;
		goto recv_end;
	}

	err = tls_rx_rec_wait(sk, flags & MSG_DONTWAIT,
			      released, !!(decrypted + copied));

tls_rx_rec_wait() waits only on tls_strp_msg_ready(ctx) and does not check
the window again. After TCP advertises the zero window, the reader's own
charged rx_list memory keeps it closed.

That would let a blocking MSG_PEEK | MSG_WAITALL peek, or an async non-peek
reader with retained records, sleep until SO_RCVTIMEO. With no timeout set,
it would sleep until interrupted.

The commit message says the reader returns short "if retained data remains
and TCP's current or newly selected receive window is zero". Does that hold
in this gap?

The tls_peek_blocking_window selftest enables tcp_shrink_window. That is
the branch where this copy differs most from TCP. Could the test result
depend on where free_space lands?

Would a helper exported from TCP and shared with __tcp_select_window()
avoid this? It would also stop the two copies from drifting apart later.

[ ... ]

> @@ -1891,10 +2002,17 @@ int tls_sw_recvmsg(struct sock *sk,
>  
>  	zc_capable = !is_kvec && !is_peek && ctx->zc_capable;
>  	decrypted = 0;
> +recv_again:
>  	while (len && (decrypted + copied < target || tls_strp_msg_ready(ctx))) {
>  		struct tls_decrypt_arg darg;
>  		int to_decrypt, chunk;
>  
> +		if (decrypted + copied && !tls_strp_msg_ready(ctx) &&
> +		    tls_rx_window_stalled(sk, ctx)) {
> +			async_retry = async && !is_peek;
> +			goto recv_end;
> +		}
> +
>  		err = tls_rx_rec_wait(sk, flags & MSG_DONTWAIT,
>  				      released, !!(decrypted + copied));
>  		if (err <= 0)

[Severity: Medium]
Can these stall checks fire while a complete record is already
queued on the socket? Both run with !tls_strp_msg_ready(ctx) before
tls_rx_rec_wait() has had a chance to flush the backlog or parse
the receive queue:

net/tls/tls_sw.c:tls_rx_rec_wait() {
	...
	while (!tls_strp_msg_ready(ctx)) {
		...
		if (sk_flush_backlog(sk))
			released = true;
		if (!skb_queue_empty(&sk->sk_receive_queue)) {
			...
			tls_strp_check_rcv(&ctx->strp, false);
			if (tls_strp_msg_ready(ctx))
				break;
		}
	...
}

tls_strp_msg_ready() being false only means the strparser has not
announced a record yet. It does not mean that no record is
available locally. And tcp_space() subtracts both sk_backlog.len
and sk_rmem_alloc. The unparsed ciphertext that would let the
reader make progress is therefore what pushes
tls_rx_window_stalled() towards true.

I can see two ways to get here.

When the previous reader calls release_sock(), __release_sock()
processes sk_backlog while sk_lock.owned is still set. Then
tls_strp_data_ready() sees sock_owned_by_user_nocheck() and defers
parsing to tls_strp_wq. If a MSG_PEEK reader takes the lock before
tls_strp_work() runs, process_rx_list() returns the retained bytes.
copied is non-zero and msg_ready is still zero, so the loop jumps
to recv_end without ever looking at sk_receive_queue.

Within a single call, tls_read_flush_backlog() skips
sk_flush_backlog() while less than 128 KiB has been processed since
the last flush and tcp_inq() exceeds one maximum sized record. That
count includes the record being decrypted, so once tls_rx_rec_done()
consumes it, the next record can be partly on sk_receive_queue with
the rest still in sk_backlog. msg_ready stays zero, and the check
after tls_rx_list_add() at put_on_rx_list goes to recv_end.

In both cases a blocking MSG_PEEK | MSG_WAITALL, or MSG_PEEK with
SO_RCVLOWAT, returns short. ctx->rx_list_rmem is still well below
sk_rcvbuf, and decryptable records are already on the socket. The
commit message allows a short peek at the list bound, or before
sleeping with a zero window, but this reader was not about to sleep.
Async non-peek readers also set async_retry and go through a drain
and recv_again cycle that was not needed.

Would it be better to make this decision inside tls_rx_rec_wait(),
after sk_flush_backlog() and tls_strp_check_rcv() have run and just
before add_wait_queue()? That helper is shared with splice and
read_sock, so it would need a flag or a distinct return value. How
would you prefer to handle that?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-tls-peek-rmem-v7-1-3d3de3e690c7%40certik.com
