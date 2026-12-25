Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224124;
	b=hKoHqOD3mY6yf7kAtNUBh9ea6+BBE2dJ07cqWmCZI+oQy7UigaYmC2EFjnu2Y2BoNUG/
	 8bJLQ432Elc1pYjEbLp5G6nJr1PgpfQqEDxmQPSvNpxrNDQg4uddZDltUAPSHHb95Be0r
	 HZb71CSS6p3iMR+hBwNgzo4HMoKQDuFuYHenUglqHZa6MhizzrtHX+OsdZp3xptv0rC/K
	 qy82aCFvQuwXn0MnCdQkAfEvwqsNnus9fMtDUZ3fYLpCGywcVLZ788UCQ3/DcP8fWxjLz
	 PGj9tRFgLZHok7+NxHkPg5yJqm/A8xPl0hY9Vc54QI/ApjpSq1mVJAs+xe0qDLrLpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cHOk2wc6c32z03AcQvqGTPdKrJanlTyeeoqJAa6jddQ=;
	b=IaXInawrhXbIK1RfYUmDs72oQ89zb8ra2meSEzZgMMkofgUNb2BilwDodvunWH8B3pK/
	 uyOjPfxIQuNC7NNKDBRrGvZwUcEt6hkHYItKkdZIXeildxb4+WIqHYSF1L1qYPr87iC9o
	 lfvPFsfgLqdEjWLGP6/QItqagSLU4Qm5qKTeTpZDVb+bG2S0cSWalacJEQMfLOWflbYyZ
	 7BIrBMfun0ZmELnMSPxkQe6vb7oyAUYcJHZMkmUvVc/MGvAbzVOjqsUDBqeqk+L5zq60r
	 oaK0P0vKFacIf4GtdxyK1vA7nHRdRGGbd94whWK3VCgluT0xG4jiWSOkTLw7bPgoF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSn78qut;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC74606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 18:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSn78qut
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2671821f8f.3
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 10:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224123; x=1798828923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHOk2wc6c32z03AcQvqGTPdKrJanlTyeeoqJAa6jddQ=;
        b=zSn78qutYSihR5GNekQuoz2pjyQBAMsEEP95medcDYpO4UYSL+8pbrBGhIDpCY2c3E
         iK7baOmsqpWv7IpXnpcQv/wu+HNVaPbcvOAlwyt0zF3myMG5PUkQAL9QVM7QMAePwDVk
         4YJYSJXzs4nDZH57TgD+QNpF9T3HvB8dDvPHpqKY8dSXi7lmZHxbJ0Mc/x2Zx3bdWmQ1
         odZpKqGiuhah9q79E66ptdJbrK2jETGKfv0DadCNsHfwoKoM0uZKBc/VIJZNq+H3Dl6J
         ItxMXYl5xoKV0TdwMHNw3iOWpXZDc6o7/ti/S1v4b80QS8cClkbgt0fkK5f6/rgxaTbV
         n2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224123; x=1798828923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cHOk2wc6c32z03AcQvqGTPdKrJanlTyeeoqJAa6jddQ=;
        b=WB3CRCUiwMdoZXOrwJwAm9vSJ6q/JOyQfPuB3VfbCjlZ3h8qSB6mYRqvYg/kTRP/P/
         vtJfV4UH3uIXxWBg3SPvbzm45O9t2AcEUc8lrThwZXogD4TbWkqIUCWoFcTauVOebyyP
         MN7jzZ2JKSzp1/n8xvffY5c03ILSraPlsIouKkvYccqSlR7h5JTFIfwg0okQcRmjm+pQ
         5OPEDPi0zpaxXwB3XSUgimx6ONNjEYKVZAYhOIuikBCYUsfk00HhsS1CgTVn1FtydxLJ
         4Ca5oIZF3hXlW46PtxRWlypFm4RHoJZMCqww3xj4a1qhkmzubgEM0pbI7w4gv9SEBVTR
         MXFg==
X-Forwarded-Encrypted: i=1; AL+hErENRFkHJj074eeqFmlSsSEvTuSzwWgRAlIPVSWxgVxgJvVT+b2E/gybGpMukn2Rty1ohh2fxBTygszWix8e0QM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy7C+o1yA9Hrym+E8yDlid9qXfq2dgmkg7G2kIKvBHJ75hBNAA
	u5p2V4zDu35ScVLin25L9zH2wBYpU+WkWBCtBuNpOOpAm8xxkWDQX0EVGlBHJthmow0=
X-Gm-Gg: AZFdTZc75VmkMTeXP3rG9+XW/UgejrTVUSH41nrblsaG2jrXlVUECF1CZK2CKDm+1KW
	3waX8rW4EpRD+fW6Ey1gWZaCyyGYjiJNoZ6RcIuSsSDOcEp5hqj4Pco4FYa7Z+2SazM3m2Ofe8m
	MPWwwQCV09oUftEKCGSp3eS1/6LtyjVe6sObsUlAxgUZQ8zFeF6RMJiafQer8I3LzEKcgL2vKxY
	tbLGO3ZzkByFa2WtyWeZvBR71l5LeJCtzHch183EI7qEKz3TzhRRRF6Yt+DhasXdRZcNGH7w7vq
	WeYeB+ZvdP2rXj0gVQglc6cOvHel1kaPaxbIhHlR0RyWZJCpcMOOFhK7tIruQGNXeTpg2MPVeun
	avykLdYbXwue4f9Bsp0as6erOTSekkIA7djgE1a2b1EZFIDMqcAijUkIOujItV9GXH0qvOlONB7
	1DG98aZ4NM8CsHOb2Bm2nPPD67N2v3+N5DyTvoarlOxWplF400fmIq4/pDQ8+jH606jmbMFjZkE
	DrY+SSj1kN2g0WUjeiqgLtqCn6+iVgWvAt84ts6TZOwOzDp+TDFBN69dd1CWNhYiu2mSW15IcKk
	jKQqmJpI9isOLkKNHokzP+oy8MtdkEL9+YhkbwQN+e6vb95m6rJHc4Y0flXJXsmdTiPdHiXPj5D
	CDeiu+54u1gJtlhU6dwxuUJksw0jyjQuCWJH6z9hiPtSh4Ir1UAZD6II=
X-Received: by 2002:a05:6000:288f:b0:4ef:bb36:7f8e with SMTP id ffacd0b85a97d-4f00e1e80c8mr20835727f8f.57.1798224122544;
        Fri, 25 Dec 2026 10:42:02 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm22541521f8f.10.2026.12.25.10.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:42:02 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dickson.wu@certik.com,
	linux-kselftest@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [RFC net-next 1/2] tls: push pending open record on close
Date: Fri, 25 Dec 2026 19:41:42 +0100
Message-ID: <20261225184143.1976951-2-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225184143.1976951-1-bohdaq@gmail.com>
References: <20261225184143.1976951-1-bohdaq@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Data written with MSG_MORE sits in an open TLS record until the next
write without MSG_MORE. If the socket is closed before that, the record
is freed and the data is silently lost, while plain TCP sends whatever
was queued before the FIN:

  send(fd, "head", 4, 0);
  send(fd, "tail", 4, MSG_MORE);
  close(fd);

Over plain TCP the peer receives "headtail"; with kTLS TX set up on fd
it receives only "head", for TLS 1.2 and 1.3 and all ciphers. The
close_unsent selftest added in the next patch is the complete
reproducer.

Applications that end the session with a close_notify alert are not
affected: sending the alert through the record type cmsg flushes the
open record first. Closing without close_notify, as on error and abort
paths, loses the queued data.

Before commit 9354544cbccf ("net/tls: fix page double free on TX
cleanup"), close pushed the open record (with flags 0) unless waiting
for a pending writer or pushing a partially sent record failed. That
commit removed tls_complete_pending_work() to stop freeing partial
records twice, and in rewriting the condition inverted it: the open
record is now pushed only when a writer was pending, so not in the
common case.

Push the open record again unless waiting for a pending writer fails.
Use MSG_DONTWAIT so the push itself doesn't block close() on a full
send buffer, and MSG_NOSIGNAL so close() doesn't raise SIGPIPE. Skip
the push on sockets with an error or already shut down for writing.
If the send buffer is full the record may still be lost or cut short
before the FIN, as the peer would see on an unclean close today.

shutdown(SHUT_WR) drops the open record the same way; tls has no
->shutdown hook, which is left for a separate change.

Found by reading the kTLS TX code with an AI coding assistant while
comparing its behaviour with plain TCP, and confirmed with the
reproducer on unmodified 6.8 and net kernels; no kernel
modification was needed to reproduce it. The pre-2019 behaviour is
from reading the code, not from running an old kernel.

Tested on net with the reproducer and the new close_unsent selftest
(fails before, passes after), and with the full tls selftest on a
KASAN, lockdep and kmemleak kernel, including close() with a full send
buffer, after a peer reset and with SO_LINGER 0: no reports, no
SIGPIPE, close() does not block. Not tested: the device offload path
(no hardware) and async crypto.

Backports to kernels before commit 79511603a65b ("tls: remove dead
sockmap (psock) handling from the SW path") run the psock verdict in
this push, which may drop and retake the socket lock; that path now
runs on close and should be checked there.

Fixes: 9354544cbccf ("net/tls: fix page double free on TX cleanup")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 net/tls/tls_main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index 002cc5613bd1..12909a91c506 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -336,9 +336,15 @@ void tls_ctx_free(struct sock *sk, struct tls_context *ctx)
 static void tls_sk_proto_cleanup(struct sock *sk,
 				 struct tls_context *ctx, long timeo)
 {
+	bool push = !sk->sk_err && !(sk->sk_shutdown & SEND_SHUTDOWN);
+
 	if (unlikely(sk->sk_write_pending) &&
-	    !wait_on_pending_writer(sk, &timeo))
-		tls_handle_open_record(sk, 0);
+	    wait_on_pending_writer(sk, &timeo))
+		push = false;
+
+	/* Send data queued with MSG_MORE, as TCP does on close */
+	if (push)
+		tls_handle_open_record(sk, MSG_DONTWAIT | MSG_NOSIGNAL);
 
 	/* We need these for tls_sw_fallback handling of other packets */
 	if (ctx->tx_conf == TLS_SW) {
-- 
2.43.0

