Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518603;
	b=PgTzQnYoypWOub/19sQeQCxxLvIKtR3Eadrr8BH03qZPHpom2tdR3pXcLmN04mDV3RjJ
	 W1bUU/FxuAiqR7/dczUXXiX9wRDK0EzSWEumsWYi6nTNqK5scoSgIYnabRG+6lHW1rY2A
	 CvzfJErgaMgSr2sm+GBejz5bJ3V+zFwQIqMOf2zVyxpFGAtxSAiplI8qCACs99dwxgO8Q
	 fppVJxbuE5yBv8SazAzxbevseymcmkxL5a+9PkLuNmgN2R86mkWnH75efT6suQOpYU2yi
	 3mlBqbSvprfYU5sZEN6jVzxGiGUy6t/Ywt7CKBoXVv3IXIwWvUg3SGM/slB2FS7dVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ABW344iLxFWGm7nFB7YslaUlWmt/BkhxnjDE0zJtKDU=;
	b=1wh7Icv7MmvRjyx2EnMYIsCv41C8EJV1fYUykr5iAtv8Uo62veUMFiNln5NMLUC6Ygwk
	 VmeXY+DczS95Z0vxX7Utv5sAUoQsYpfaMQ2ReRd3ECSPlf+UoXS0JvCJvefw6m6KLodNC
	 eTXrwdKVrM2HldrKMyNQm4YcjOCNNzJ9IL0DlR2W4LSYKu+DdAxfaO3Lth6kJCK9KGjIi
	 ddMgYPNFmLRBLjine2W7pFf43JCjJGWT/TdM6gHYviFg8KoU+hMWWHhLPQaala4vUhQL6
	 gYkUJqL5eIRlZy5vVTmSp6ZbwKK3HLO22DT395giCxQv1ShQvFipH1M3znWK3hUJ60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtZK7Ep1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD37606A31D;
	Thu, 17 Dec 2026 14:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtZK7Ep1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0979B1F00936;
	Thu, 17 Dec 2026 14:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518603;
	bh=ABW344iLxFWGm7nFB7YslaUlWmt/BkhxnjDE0zJtKDU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HtZK7Ep1SNj9/burCu82MH9msgDln7yJK1Wq8539Ktw+5VjVVVSPhf20hOR0TdGD+
	 8/nhX8h0SVRVBdmBPdUrnVaIGmKCKiPs2FSKBE9p9nhE86m0XRvutRAgYVSzXWf/SS
	 m5NvkW1btUA7pJ2L0BawnQCX8Zepc5Pu+5S5wmKxqiju87KYo4ye1Z838X2ljAOvss
	 anTWrUYtmRbi7zYyZm5pjtIJK/Mwxdf1Inxs285Enf4PczYo48ABTasNryO1rDt8QI
	 5Wn3BOg9BlqVnXNE4hb93mC3npBbTwI1mSS1KA76sqvFWgQdceWkGJsnApnDbpNs9V
	 iVP0yfFxChttw==
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com,
 kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, matttbe@kernel.org
Date: Thu, 17 Dec 2026 14:43:21 +0000
Message-ID: <179751860152.3147.3985778154107037166@kernel.org>
In-Reply-To: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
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

- [Medium] In net/tls/tls_sw.c, tls_rx_window_stalled() copies the zero-
  window test from __tcp_select_window() in net/ipv4/tcp_output.c, but…
- [Low] The new selftest tls_peek_blocking_window in
  tools/testing/selftests/net/tls.c writes 1 to…

--

tls: charge decrypted records held on rx_list to the socket

This commit charges decrypted records kept on the TLS rx_list to the
socket, and bounds the retained memory by sk_rcvbuf. A blocking reader
with retained data returns short when TCP's receive window is, or would
be, zero. It also sends window updates when charged rx_list memory is
released, and adds selftests for splice requeue, window update and
blocking peek.

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..daa4f9c9c8a5a 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1840,6 +1846,107 @@ static void tls_rx_reader_unlock(struct sock *sk, struct tls_sw_context_rx *ctx)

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
Does this test match the zero-window decision in __tcp_select_window()?
TCP rounds free_space down to a window-scale unit before it compares
against the thresholds:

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
}

The shrink_window_allowed path does the round_down before the
full_space >> 1 test. It also returns 0 when free_space is less than
1 << tp->rx_opt.rcv_wscale. tls_rx_window_stalled() has neither step.

Raw free_space can sit up to 2^rcv_wscale - 1 bytes above
max(allowed_space >> 4, mss). In that band __tcp_select_window()
returns 0, but tls_rx_window_stalled() returns false.

In the default non-shrink mode, tcp_select_window() then keeps the old
right edge:

	new_win = ALIGN(cur_win, 1 << tp->rx_opt.rcv_wscale);

The reader in tls_sw_recvmsg() passes the check below and sleeps in
tls_rx_rec_wait() while a partial ciphertext record is queued:

	if (decrypted + copied && !tls_strp_msg_ready(ctx) &&
	    tls_rx_window_stalled(sk, ctx)) {
		...
		goto recv_end;
	}

	err = tls_rx_rec_wait(sk, flags & MSG_DONTWAIT,
			      released, !!(decrypted + copied));

The old window may be too small for the peer to finish that record.
Nothing then reopens the window, and tls_rx_rec_wait() never checks the
stall condition again.

Can a blocking MSG_PEEK or MSG_PEEK | MSG_WAITALL reader, or an async
non-peek reader, then sleep until SO_RCVTIMEO expires? With no timeout,
would it sleep until a signal or teardown?

The commit message says the read returns short when "TCP's current or
newly selected receive window is zero", so this looks like the case the
check is meant to cover. Should the helper apply the same round_down,
plus the shrink-mode 1 << rcv_wscale check?

[ ... ]

> diff --git a/tools/testing/selftests/net/tls.c b/tools/testing/selftests/net/tls.c
> index 59e403b5f12cf..aea50c5f13d6b 100644
> --- a/tools/testing/selftests/net/tls.c
> +++ b/tools/testing/selftests/net/tls.c

[ ... ]

> @@ -889,6 +910,265 @@ TEST_F(tls, splice_to_pipe)

[ ... ]

> +TEST(tls_peek_blocking_window)
> +{
> +	const char *path = "/proc/sys/net/ipv4/tcp_shrink_window";

[ ... ]

> +	file = fopen(path, "w");
> +	if (!file) {
> +		free(peek_buf);
> +		SKIP(return, "TCP window shrink sysctl is read only");
> +	}
> +	written = fprintf(file, "1\n");
> +	close_err = fclose(file);
> +	if (written != 2 || close_err) {
> +		free(peek_buf);
> +		SKIP(return, "cannot enable TCP window shrink");
> +	}

[Severity: Low]
This test only runs with tcp_shrink_window set to 1, so is the default
non-shrink mode ever exercised?

With shrinking enabled and a non-zero rcv_wscale, tcp_select_window()
advertises a real zero window. The !tcp_receive_window() term of
tls_rx_window_stalled() then becomes true after the next ACK.

With tcp_shrink_window set to 0, tcp_select_window() keeps the old right
edge through ALIGN(cur_win, ...). Only the free_space,
allowed_space >> 4 and mss terms can stop the reader before it sleeps
in tls_rx_rec_wait().

So the configuration most systems use is not tested here. The rounding
difference from __tcp_select_window() raised above would not be caught
by this test.

Could a variant run with tcp_shrink_window left at 0?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-tls-peek-rmem-v6-1-7fa5151a02c1%40certik.com
