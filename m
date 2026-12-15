Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342185;
	b=ZiM/walAzUKEtMETxoWF/fMxCpvv3MHaJtD9f0QS4iL84par1rfVJw3JbDFWS1xliDaB
	 jxJn8qvzK8bW5rctTeN7Y5kQ8oRo40AUKtzmbZu/W7Kn05i3Vxow4V9LULSy+mSdUq95k
	 F0kv38ZIqfECZxPQzJW6ZDYqXkSXquqYVXEqwVZ7qKJ8ZBR28mGfAyM4M35KOm6apSOHN
	 vnKQONimZZNVHTQQSMLoYLB9X8N0Pb+Hu41FFWLUj8IXTv8JibKyNoHtOa6thJ6lbVHOe
	 DkbNokRW2Rx7lPtFA9i1smVcJu36YbpXsOCoUOEyRqBOCndWG80+nGQEANQaVFimcnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
	b=1YzfxhALagFIGiUKxp4A0gU7t9AU5LGXLkkRM3ToAB1J07lkqhiYWTfCvcROm1Nk+uUa
	 l5Z8nHZxrqy5rqkE6xAAU3tSQ0EZAxwCfnF5jKaDjrFO9aiZNbpvz6G59LyhrpyBvMgAX
	 Q0YK3eOE82yBQybryAFlSfgpxJPDZEL0BxxIQTM5uYoBd1p09B4ABnHxmFcnYmaF4Irpi
	 DhqaWr7a4bQF2MQ0RcRIaoZOjWwUnf5HKmva1jHVy0Kx4iyY9UsN2pacKrk9idW5RNzX+
	 UrdWrTIdmi1Ab+zk1S3Y3l47iiR7Jy8b9hQ3vsTTaTnGDvKzePfSY13Dc/QBsSAfdPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB246606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB246606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso352398a12.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342184; x=1797946984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=ZHJOjtnSxtHgHaSewHc9TGsEWxxcz4auQ+MM9MGV5tumY8n/o7U6/QBRsm+dTwh2b4
         qhyEfo4hIAmYcb63HMLc2CKqzkGUruXYQrpXvEZjSehOy7at1R4QbvAuxFN50C5CkYNi
         CeB/mQ6O473xYMNco64PLPappEJzfbvJi6+c9MOjfow8pBvra4Ndrz1Fq23A49mfnaOd
         SSBG0tg1yqzKTpAjXSnqSUovHCdWcX/WY1jSMUmvr1wI7y096zPT1xmM0AytuMNDfuuM
         jksyVMvJSMQJi9ow7yND/K5QpLg/61zHqmA6s8BCIJ+waOsgI6x9QOL8ih5XanKvNsPI
         InfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342184; x=1797946984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=PUyEZZTS520QDk5A0V66zo+7OmekWsZHbEsNiqqvww9SBI1HhJB5E18oBg5V7TFhLI
         AYNQzEOrt4QsnHweHP9yWeE423FN2kbMH4f0mAahzOLAFt3Se7NtiNRH6goLaGTtKhSU
         iSAOXHuLU/K4YktdGyJIyOV1yo9ZAvbUVjh6S/5sHOT7L0D11WQKBiQyZWTIQZyZquHL
         rU+eXAQT3pOkVJ12xDmLt/NhW+1wjCnaFhbCKEeqfeXkqIERgyIgqEgZSBeZT0ZinjUC
         ZBS1/7cGKBIGWkMg8nR3ov+oQ68HDm7HDU0Ql19osr1yRREUxLylb2jd3wak0s8XKNpW
         0cww==
X-Forwarded-Encrypted: i=1; AL+hErHLd0HJAEjhhtOxhPMqX96FnIvzK6h+aOyjR+XLB7JOdbR0ufc/tIUicCN0+JQq9rjS0t9Ba/L0ZW9pAa/WpWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEa3kjQDf4RMHZI2bCvVdYsUJqNk0KLKChH1GUo10cwzoV1AIk
	PX1l8B1FLdA0PiS9/cXzw+F07gXjh7sH5Hk/J7BH2u6tN8Y2tNCt2uJYEt6mCRYE1JE=
X-Gm-Gg: AZFdTZe8enD2CuHQVpGsxh/TMm2c64JgQUCTf+U1cAs7RcmZ2nYnIgGpbdzZxSejAAy
	4t9nClJRM9HHd2aOy/32Np09ljg1HfgBxQifMmX5fL2tjHZmrs/Axc3qzEhu1eLyTuayBN8CSj7
	ful56FxwEfHvuqPX1/iW9GJyxojhwx7bbuW0AXdJOpgE0+sztwJv7iwGiT5p80y5C4L/ic1YN88
	27UNKhrhpptL2mKI9w7E2Pw5CMqkgUDvhIsSxKeYRSalrdvFuSBd7x0ccpqE0kGo4/avofwsj4C
	yq8wGZ/57jlfvpHpd8rKTkBwoEO0+b4Goi13kTKHnBA6QO/NBn/pqS9UeaqU9M+dyH0xJtfa2fm
	rbPAcfIgVXlQ1rcqzUVNZ0MblUxV31nRkcHfoi4Rv9XZHO/FzWS5bGtm6AK8a415be1MQ7Q/6AI
	4SvtWmU0WqmrRGLLa/GzrazCHs5qiCaZIJNLpJkzSoSjxyC9ZLA+d8CHXvFf1TfojyQKJ2ODfGC
	x35tZ8Raw5mwc5kAe0zhJI/n7x4ZlUjTroHvxI5QntXFIAdCm73g8Tn0nh/3mrlzl9XT64TnBV9
	5qofQdltSd0wuF7UW9EaG1i28ZviZbFJh+tecszXTk7m
X-Received: by 2002:a05:6a21:ed13:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-42341a253f9mr9329704637.46.1797342184067;
        Tue, 15 Dec 2026 05:43:04 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:03 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too big checks
Date: Tue, 15 Dec 2026 20:42:55 +0700
Message-ID: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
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

When a frame is too big for an IPv6 tunnel mode bundle, __xfrm6_output()
checks sk, but xfrm_local_error() then dereferences skb->sk. A UDP tunnel
such as vxlan passes its own socket as sk, while a frame it forwards has
no skb->sk:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:xfrm_local_error+0x92/0x190
  Call Trace:
   <IRQ>
   xfrm6_output+0x599/0xae0
   udp_tunnel6_xmit_skb+0x713/0xd90
   vxlan_xmit_one+0x1ebc/0x3490
   vxlan_xmit+0x1369/0x6540
   dev_hard_start_xmit+0xe3/0x5b0
   __dev_queue_xmit+0x18e7/0x3550
   ip6_output+0x360/0xec0
   ip6_forward+0x1573/0x35c0

Call xfrm_local_error() only when the frame has its own socket. A
forwarded frame then reaches ip6_fragment(), which sends an ICMPv6 Packet
Too Big. Callers that pass a NULL sk, such as ip6_tunnel, are not
affected.

Call xfrm6_local_rxpmtu() only when sk is the frame's own socket. Before,
if the tunnel socket had IPV6_DONTFRAG set, a forwarded frame was silently
dropped, and a local sender could get the tunnel endpoint address.

Found by an AI code review agent. Reproduced with KASAN on an unmodified
kernel by forwarding a frame through vxlan over an IPv6 ESP tunnel. With
the fix the reproducer no longer oopses and the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4:
    - take the IPV6_DONTFRAG path only when sk is the frame's own socket. The
      skb_to_full_sk(skb) check in v3 could report the tunnel endpoint address
      to the sender.
    - keep the sk check before xfrm_local_error(). Without it, as in v3, a
      sender through ip6_tunnel could get no error at all.
    - add a selftest for the vxlan case (2/2)
    v3: https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 36727e33dc6a: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it. A too big frame sent
    through ip6ip6 over an IPv6 ESP tunnel gets the same ICMPv6 Packet Too Big
    with and without the patch.
    
    Not touched here:
    - xfrm6_local_error() reports the outer destination when the inner checksum
      was done in software, for example for a UDP sender with MSG_MORE through
      vxlan; the same without the patch.
    - iptfs_is_too_big() has the same mismatch (IPv6 oops, IPv4 silent drop);
      it was pointed out in two reviews:
      https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
      https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/
    - skb_to_full_sk() can read a freed listener when a bpf syncookie request
      socket is redirected and queued; the bpf_sk_assign series handles it:
      https://lore.kernel.org/all/20261119142231.2612515-2-razor@blackwall.org/

 net/ipv6/xfrm6_output.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
index 44b221a09a0c..0c1359155599 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0

