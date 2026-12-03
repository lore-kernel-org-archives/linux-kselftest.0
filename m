Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332165;
	b=mrLzRqnN0G0jdJxG0qHzsUFdMRrqy4qlB+ZnJfu6UhWw3Bt5+M/emZDRYAahqVVddXbs
	 8gPn5GgjViDXivZ7wErfLc8lTnOHyWvrNhi0XII+ochyDiWMlSBivWf8YYYIC2EIc9iv7
	 EqyaIpElZTyZoQCw+wv8aXPhsNIMuZ7YkmdijaezQJljulGaJpDDUesRzM2XH1GH8RhnS
	 Fj1CDyThQwISy3q1bv6TRF4XK89ToZfGRZ6cr4tlEPBAflezKXSBQ1GsCDxPjWNkGKwdR
	 rwfQ6VEyq4orbzATA2IiS62vVjVn9HQ79nDz2vgFVKDDCzav9XHV9OZNnhcRE4LkUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KZUl/wrgvZG0SuPfPUOscpw47SHYPHFGr+kpTuGZsag=;
	b=VuYkNz8CO4gzBRXQs57mdMlP8+jNnL+4Jqoa28PmP3jC3BsY8qmOC2YuoJQOhZcXppw5
	 p1MJbo4SCm+FsRePYqi+tIKvNAi+ax7jpL9Xc0JUzYhYkzCUz71kZZvxpuIVpgi1AP1Gt
	 LSsjUeCY9Fd+E4CX+BlCt18DpROdqof8HrnkS/B5PM45FIXmY4b4qjHmee/yf8WeUQ4LJ
	 CmJgTmG+TcoENeX1PWwLb3c9toQ7FRbY2pNZpIIt+FudE/KSh1zBnUYnFMFNvR3m1rgvE
	 swVWipyjLj9TjyvAhv+xWt7Hv7Bp4dQQmDpgmFfQ09BhQ8ck4BjHPZvoBxMMQ1N27FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hYcUFlAL;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E9E606A6A0
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 21:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E9E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hYcUFlAL
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0291cc0f2so3536315ad.2
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 13:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332164; x=1796936964; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZUl/wrgvZG0SuPfPUOscpw47SHYPHFGr+kpTuGZsag=;
        b=hYcUFlALLtu9Eo/f+kXeIgnaTtE73Q6jFJWHjdSntyBdsc5flXz6TK+rAwpM+Ooq36
         uAjmgJ0kC9p+CMGycTg2odNcFldiRf94jpK+WiFAEG+7iMCmsGX6JFarUkrdBsSn8uYu
         ixiqttcBsWhdVrPW+TdeKgg8qHr0tHRpsJTGG5dbn+ZmPajHPo52hSUPmajhJKpATE/Z
         96T/3NYxgbVex8A6OSDZnoKLeo3wxGvDQOrp6fwgif15L8LZJfV/8MMtigEHeSZHulju
         vXVVzPafz1rvEehKdMNVaojFB/zFTCt1j7UDCPRR6dzY/PQoQIxCdCDDB6FBwIlS281U
         tVNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332164; x=1796936964;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZUl/wrgvZG0SuPfPUOscpw47SHYPHFGr+kpTuGZsag=;
        b=HSDK50waYbzCif9EWVRrdz9/KRPkOsDNcPa4jDgYMerssePILBtA8iWEfwVl7ScfYt
         V46B2gCvNj4CpZ/bkKRs/FHOAXte5uHP0znVxYpa1ZKbhiFBDPfraCZHHYWqaSxBLcrQ
         kMVRwOLU45T1TFo7p7ahjm0CU3GnKZkbA/jxf1VvPAQh5+H2TJiL0NyCFhIm9ILDfb4/
         vTDiBWlCX+SLlhoE1zzjkPU3uOlUXO2mz3/tofSQ/ynzkTvaMDBEal37bQbcIeLwXZvk
         0clCnbfvoV/fEN4YN/9y78toV8fRyYjaYK7MDPiIEnAu27ah42MISYCpCxAvpgNasLrb
         Pvew==
X-Forwarded-Encrypted: i=1; AL+hErFVAhRp0pssgP6z8Wv8BH3hsGpxuYe6u0khyN05+jWRDe6TBmKAPFl0yLK6ZlcqpLsl4UCqd2DkATIDV7/vAc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sBa1WTm3yNWP/S4AdkquH7mVuHFfOJ3Vw82UtoMQTK0GsOHy1
	NS4va0S1HhA58+zYna+fC86uAIdti3F2J6DN/4MhXA6HoOEv9DZNjCBnAul1p9PgaifvH+aBDOJ
	FpQ==
X-Received: from plnx19.prod.google.com ([2002:a17:902:8213:b0:2eb:162b:6e4])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:fd8b:b0:2f1:95c8:a724
 with SMTP id d9443c01a7336-2f195c8ad1cmr34232705ad.40.1796332163907; Thu, 03
 Dec 2026 13:09:23 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:13 +0000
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
Message-ID: <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
Subject: [PATCH net 03/10] inet: frag: reject fragments with mixed readability
 in reassembly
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

A reassembled skb keeps the head fragment's unreadable bit while chaining
subsequent fragments onto frag_list. Upper-layer socket receive paths
dispatch based on skb_frags_readable() of the head skb (for example,
tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
tcp_recvmsg_dmabuf()), and require uniform readability across all
frag_list entries. Mixing readable and unreadable fragments in the same
reassembly queue (for example, when fragments split across a devmem queue
and a normal queue, or when a size-threshold spill places only larger
fragments in unreadable netmem) produces a mixed-readability reassembled
skb that fails on delivery with -EFAULT or -ENODEV.

Reject a fragment in inet_frag_queue_insert() when its readability
differs from the fragments already in the queue, mirroring
IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
fragments to reassemble. Also propagate head->unreadable to the wrapper
skb allocated by inet_frag_reasm_prepare() when the first fragment
already carries a frag_list.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 include/net/inet_frag.h  |  1 +
 net/ipv4/inet_fragment.c | 13 ++++++++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index c1fb419a9cf03..668cb042b36b3 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OVERLAP	2
 #define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4
+#define IPFRAG_MIXED_READABILITY	5
 
 /* Max sum of the truesize of fragments in a queue. This keeps the sums
  * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a398233..caf07cf1a411c 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 {
 	struct sk_buff *last = q->fragments_tail;
 
-	/* The reassembled skb keeps the first fragment's secpath. */
-	if (last && !secpath_equal(last, skb))
-		return IPFRAG_MIXED_SECPATH;
+	/* The reassembled skb keeps the first fragment's secpath and
+	 * readability state.
+	 */
+	if (last) {
+		if (!secpath_equal(last, skb))
+			return IPFRAG_MIXED_SECPATH;
+		if (skb_frags_readable(last) != skb_frags_readable(skb))
+			return IPFRAG_MIXED_READABILITY;
+	}
 
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;
@@ -639,6 +645,7 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		head->truesize += clone->truesize;
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
+		clone->unreadable = head->unreadable;
 		add_frag_mem_limit(q->fqdir, clone->truesize);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
-- 
2.56.1.915.g69d5ec7298-goog

