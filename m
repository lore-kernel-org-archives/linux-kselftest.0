Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547475;
	b=ZGBZpeCswluDu4CWAStPbQoDADiQgYYz2yO2AM/UTD9GAIWDAaC6uAzWM4IEj71EFcuQ
	 9lmcjT4Dimz+6M1Wi3DWlooT3oqzqIX8/qcp4C0WcH2IuapdIx+88kbhFmksRZSGmPaDi
	 sz5OXAcaLk9SKHn5DXOtewADllGjDBtkBJSIpj4iKW5dGouPBYFFrmxwZDSTYFwJSTlNh
	 +V2kiWpgV1U5xq9Ft86OaYqTeJd77NTat/18U8gIu0QOlmnbsMCEp6GOIuHh4sjGpO4fZ
	 NXVdZm0RvBBhFu/oxnlNGEf5MOblAxidCs8HQlPQcBNqIR1o71eUgs7XnTgsxOT+TAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
	b=E+qrDNAbp0f4BLxhOs5nW3rAq8VtiW8YyBFljvYiPUSbRs+SmxGgwvUoc4FpjikZngq3
	 RMjPiWoEe8uDQCWI2kebUVzqyJc4MudwvVxppf6HBSSevKagioj09Tf1+2YEO0vG5toqv
	 AC7lD0cO+8jS1kLMMYbJ5UUpHJG2ieQAIG1Eyr19xjcgcNlqK/IIu9ArBqN6BpWPZJjcg
	 enVZlX/aFr0c1+gCJYXSaTwDJeyug0/HALqG8TeHMuOm2HB3w/5lzAAWGbea/qkflnnoa
	 qN17ntAI23y/pmhtcQA/FkMA7l1pJcQo5bNWlljpFVOtSMHBzrtIuz6yFjLdi0buPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=FElUIFUu;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A064E606A33E
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A064E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=FElUIFUu
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1424086a12.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 14:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547473; x=1798152273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
        b=FElUIFUu+L3yEiHDZVaFKi3D7X4uSert0ALOKCNYlEcWcNwVrSMWXnQ+PA8m7JEF8u
         szP+jYVXo8ziGmQ/AF/2hGmcx+EDLSd+vEZ9dWVDBxYCLlKVPwzpM/pVFYsPkG2gljRU
         C2AFYFAox00NW7T5SSw5S9dGRl5OE5mYhzNzIstQJ4dDj/HO3dEyblf3s/ZxALgjcFjJ
         FOVaiku/y8n1BZ5Q5eTvR3FZdHVPRGd+a9p4riwmHRNN/VpibKAeWhBU/jXHza9m//GF
         KU6nQWvmKsSTKhSvU9YDT9xDgJKq4pdMYwUCu32cnb80ulGhQoeF8bRiYyvzNty2mfpK
         GqsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547473; x=1798152273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
        b=yW3vD97U+RJZZ5XQX7INp5hzrBDaOtm0Qtdv70eQ5oldDa76YPs/XMmKIxyoasK4wR
         E6ZJZT2E5s+rhEUAyCwSHfVnYjjGPSnB8+j6kAIAIDUFT0hlCHGt7THk7907jBK2dS+D
         jbuPySWqbL7d9kw2ibZDRjkAKyeoAQISs4ZJGjR3tTS5cTygBgyDKTgBQLatjTqL3B3k
         JA5Hntt7hYfF3qJN1Eipp1mQFch7gGLlVaqILzjiqsBAgrGoB/gw4irXthrOPX+rjjLA
         xWVLNiWIKoXTOi6eJh+c4AM37KV8F9nzdKKtKxlXnrf1geSlzQ3M9vEo9aKk+ZUJS0bC
         YfLg==
X-Forwarded-Encrypted: i=1; AL+hErGC4SOQOyvrBzUH+rL3UVemqlVTJV8sE0C4c9rY5Ucu/XaL8OqcghZuhtwo39WZpd7hdHnXn8YWj7DD7sVKqfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8V/QA2Q86YRfQ3M5YZC4Z2e3ladqM8b6bAwKod+W3HY13qamh
	IUzPfvdOFD/tbEIdZ/NFFkGFK89YZ/EUQCPrTQfnmEFA0tV0ccmfzMc24aeL7ngMBm8=
X-Gm-Gg: AZFdTZdtmKCcF4wJHoYCyERcPueHaMFgvJbgeGUCsPD8SVW8NoBxftc1BtyulASlHI7
	7+tRI+QVw/tRGwQGOSOyT3aDjY8Re1kZjosu3VVpbLJvULqNtlVE7V+bW3lPwOUlf3MSlZ7GXuG
	WJ36JCROPIN1BJnQhwz2gkgjCpI/oOLODde3LhY/VRtwowgLmpzFGszwWO111q0+e8ihjYFDlRc
	/DYKyusOYJAEbIEetFSqdjbFMHxgYec7hm7hNiFQRJYzZbjOXTq9ypLAE6ooYEtU8nAmbpPGpHo
	HtaULacAdaBh0um4vNR6cjkXmqIkbecKNwettfr7L/vg4tfMufSZnOviCVsgEv5xMJDDc52AOwo
	OzqaGC3t8GlqgYwoFjq+I9AKSnnERehhySxWcnU86X16FYDY+f6laNbPtoZYXB7mUIG9dQNc9T1
	X7brxaCuT1JwHq9DqJC/rXGH4jzxuTIKJ2ySbGD1Ux7Jy8r/EYNimAM8n4piShnRjom8nKuKK20
	9ThPSHxCpxHmMI0FHt3TfQYk6hoONlsCOYZyrP2bXfYixopinmfsYXZkDivd7ttZRGb8FnnZZCf
	bKFQU8+nQNLMr5PDX65CWpY8Dwhjevw7y9ZJEOxDH/SM+GoFaX13FjttftiN//mM1Ape
X-Received: by 2002:aa7:c688:0:b0:6c4:4db9:1306 with SMTP id 4fb4d7f45d1cf-6cb3557cae2mr1502467a12.32.1797547473015;
        Thu, 17 Dec 2026 14:44:33 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:31 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 1/2] veth: use the peer's NAPI for every skb
Date: Thu, 17 Dec 2026 22:44:14 +0000
Message-ID: <20261217224415.51884-2-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

Commit 47e550e0105b ("veth: refine napi usage") added a check to avoid
the GRO overhead for skbs that GRO is unlikely to aggregate. With TSO
on the sender, it keeps TCP and forwarded skbs off the NAPI.

These skbs go to the backlog of the current CPU, even with threaded
NAPI. GRO never aggregates the forwarded ones. They also bypass the
qdisc backpressure of the ptr_ring. A flow can move between the two
paths and be reordered. The check depends on skb->destructor, which
other subsystems own. This makes it hard to maintain.

Remove the check and send every skb through the peer's NAPI when the
peer's RX queue has one.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 drivers/net/veth.c | 23 +----------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 601019ea1e82..549047275e16 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -345,25 +345,6 @@ static int veth_forward_skb(struct net_device *dev, struct sk_buff *skb,
 		__netif_rx(skb);
 }
 
-/* return true if the specified skb has chances of GRO aggregation
- * Don't strive for accuracy, but try to avoid GRO overhead in the most
- * common scenarios.
- * When XDP is enabled, all traffic is considered eligible, as the xmit
- * device has TSO off.
- * When TSO is enabled on the xmit device, we are likely interested only
- * in UDP aggregation, explicitly check for that if the skb is suspected
- * - the sock_wfree destructor is used by UDP, ICMP and XDP sockets -
- * to belong to locally generated UDP traffic.
- */
-static bool veth_skb_is_eligible_for_gro(const struct net_device *dev,
-					 const struct net_device *rcv,
-					 const struct sk_buff *skb)
-{
-	return !(dev->features & NETIF_F_ALL_TSO) ||
-		(skb->destructor == sock_wfree &&
-		 rcv->features & (NETIF_F_GRO_FRAGLIST | NETIF_F_GRO_UDP_FWD));
-}
-
 static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct veth_priv *rcv_priv, *priv = netdev_priv(dev);
@@ -388,10 +369,8 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 
 		/* The napi pointer is available when an XDP program is
 		 * attached or when GRO is enabled
-		 * Don't bother with napi/GRO if the skb can't be aggregated
 		 */
-		use_napi = rcu_access_pointer(rq->napi) &&
-			   veth_skb_is_eligible_for_gro(dev, rcv, skb);
+		use_napi = rcu_access_pointer(rq->napi);
 	}
 
 	skb_tx_timestamp(skb);
-- 
2.56.0

