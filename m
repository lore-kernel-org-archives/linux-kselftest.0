Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332166;
	b=CH04WWPZrl0oLLVvDIUn8c5pZd2cqqHdPHazEzyANHYodTCuS+7kgkX2ylqizvBiXXYs
	 yEcd0KkvDjRr+V9minxU1DUMafo/NLeVnH9svok05HH9duWkLpVS3cHD6+gU9DOsWrqwN
	 p3pGuVqXrWBjD/3tik/vNh3dmzvVdnpo2tSBypk4Rt+e27Z7W+A336RjN1sjqo/6GYlkM
	 sSWABYxfn8OHaHzq8dz+VyS/PQklDpDZB8EIDuWA1upeirKDK+apB34fsKHYjq0z8G5z/
	 tYIP9ZmQxsK7lyi5Njc4XNqURshbFOfk2dQjhiyxBUbyNqVTprp3XV07jknK6bnmWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GXy5cjCsNSW2eTCmADXzctsD/4ZmGhG87o4UGbGHpFo=;
	b=nfy131mlwh4QTq8n2Q9tcA/JUJJZqL+NUngLJV+jlLGPsy5ShrV5TG2CXOdYWIUi2V9z
	 Js/JYGeY1PvqiCrQrRqJYWBLgUenxfysAtuoR2Ttgruin5iAzCCejde3sL8jv3EU1/ztw
	 8ktlbJdT3EZ62uYGS968C8FrHwAzr6fhsl/An5Xyq19ofd6I98zkP28VbUUYGz/qNINAF
	 dCqzyC3/oQcs8iqWOJ2POYjccDO46aaLvwywLQk/diL5WSfEIV2WjIBdHQhGv9t++bACv
	 WvxRgxkVbrntf++j6yMPyGlNUE3eC1Fpo30Lk19iLDOehaC6g8XAr8S04vrPchjemlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VE4EnEFd;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD52606A683
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VE4EnEFd
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so6157605ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332165; x=1796936965; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXy5cjCsNSW2eTCmADXzctsD/4ZmGhG87o4UGbGHpFo=;
        b=VE4EnEFd7W9AEuYMUYpdrBZw5H42uReD66pwXVsJpgJIyq5yFgcJBim3DC35XODI1l
         Yw4PRKJud+Yb2qVfx3J7lO12JasvMcW+dGvIWSC2xXr5InB28yzn+S8eUQJ4zM29GsN9
         2C9c01Sx616RKR5gyRk2JUbooabP/uJMQ9BaB8F5KZQNFv8KMieOKI0RF7U76lKweVEm
         Hk//ytsbduGLpL6UM1s2XwwgkzE9PX+X1znxhzAy39tjI71C/25hwx6Tdgo356kIVDyC
         r5/7ASK4ZuvGE7YT9e4bzSvBWoDU2a33XliUmGPfYv/elyGWJIqnkpLhDzjiB/2h/L7/
         1H2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332165; x=1796936965;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXy5cjCsNSW2eTCmADXzctsD/4ZmGhG87o4UGbGHpFo=;
        b=1GjrZzfUhZ/2eRC6Jw51HALaEMHGcmPGGXzYZA95yjmfRglwfWS4Q7+eJ99wvoVQ83
         3jYYTWp1tkAltKnZ5fuaTaaninziz8pRXXlYcpq/5n6dBiQ7LcgP+hxljr7jzzMDTcZ+
         nYcOjpx6+LQjHndJ2m/luhyiC0ZCGaHKFyEAf/9a8zoZMJPLA5vPZFcBfGD+MiAQGNER
         Z5ml4DDC/1eFWvqBED0nDdim40Kz0Z7u1vLiHmCSWMMvE/yDwvscGflQGWVNAJWNHHtx
         8dvJbdzZRjKV4s+Z2MggfF8os55Cb87N1bEYqg6J8Cy3a0uozK1RZNUSpgcqrXKOI0xQ
         A3Tg==
X-Forwarded-Encrypted: i=1; AL+hErGcvWcSMnjKzl5mJcWmlDSFKwXq5Bc7SwD2XilEjU6nHRsGSn1OEAKKHbDT5t8P2Q7gwfsL7UuBsXcSCpuoKfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WPx/27XOpynH0xnDXfx9/egytfPAGwqmHMzIUDqgJrNx4conI
	PItV/ZJxzz8L7o/lsnhYbxrRuTbEWFhIq+8N63Hbz0lGMHKofO5DbiCLf/taS0ZrfAQx5JyEAc8
	txQ==
X-Received: from pjbgj7.prod.google.com ([2002:a17:90b:1087:b0:3b4:17f0:1798])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:390d:b0:3b0:e388:d9c9
 with SMTP id 98e67ed59e1d1-3b5cb64f8ecmr1950360a91.12.1796332164644; Thu, 03
 Dec 2026 13:09:24 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:14 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
Subject: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject unreadable frags
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Scatterlist and sockmap/strparser consumers assume skb fragments are
backed by CPU-accessible struct pages. If an skb carrying unreadable
net_iov fragments reaches these paths (for instance via a devmem RX
queue or after attaching a socket with queued devmem data), walking its
fragments dereferences NULL page pointers or livelocks in delayed work
retrying skb_linearize() on non-EMSGSIZE errors.

Fail fast with -EFAULT on unreadable skbs in scatterlist conversion,
__skb_send_sock(), sockmap verdict processing, and strparser, and
propagate non-EMSGSIZE enqueue errors while clearing SK_PSOCK_TX_ENABLED
to stop further pass-verdict ingress queuing onto the faulted socket.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/skbuff.c         |  8 ++++++++
 net/core/skmsg.c          | 10 ++++++++++
 net/strparser/strparser.c |  5 +++++
 3 files changed, 23 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..d20d08682a132 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3380,6 +3380,11 @@ static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 	if (!len)
 		goto out;
 
+	if (unlikely(!skb_frags_readable(skb)) && skb_shinfo(skb)->nr_frags) {
+		ret = -EFAULT;
+		goto error;
+	}
+
 	/* Make offset relative to start of frags */
 	offset -= skb_headlen(skb);
 
@@ -5391,6 +5396,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
 		offset += copy;
 	}
 
+	if (unlikely(!skb_frags_readable(skb)) && skb_shinfo(skb)->nr_frags)
+		return -EFAULT;
+
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		int end;
 
diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 8a3b8536c0c21..f56393b43a462 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -560,6 +560,9 @@ static int sk_psock_skb_ingress_enqueue(struct sk_buff *skb,
 	 */
 	num_sge = skb_to_sgvec(skb, msg->sg.data, off, len);
 	if (num_sge < 0) {
+		if (num_sge != -EMSGSIZE)
+			return num_sge;
+
 		/* skb linearize may fail with ENOMEM, but lets simply try again
 		 * later if this happens. Under memory pressure we don't want to
 		 * drop the skb. We need to linearize the skb so that the mapping
@@ -1015,6 +1018,13 @@ static int sk_psock_verdict_apply(struct sk_psock *psock, struct sk_buff *skb,
 	    skb_bpf_redirect_fetch(skb) == psock->sk)
 		verdict = __SK_PASS;
 
+	if (verdict != __SK_DROP && unlikely(!skb_frags_readable(skb))) {
+		sk_psock_report_error(psock, EFAULT);
+		sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);
+		err = -EFAULT;
+		goto out_free;
+	}
+
 	switch (verdict) {
 	case __SK_PASS:
 		err = -EIO;
diff --git a/net/strparser/strparser.c b/net/strparser/strparser.c
index 9c1559d7923f2..e030eda7509cb 100644
--- a/net/strparser/strparser.c
+++ b/net/strparser/strparser.c
@@ -99,6 +99,11 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 	if (strp->paused)
 		return 0;
 
+	if (unlikely(!skb_frags_readable(orig_skb))) {
+		strp_parser_err(strp, -EFAULT, desc);
+		return 0;
+	}
+
 	head = strp->skb_head;
 	if (head) {
 		/* Message already in progress */
-- 
2.56.1.915.g69d5ec7298-goog

