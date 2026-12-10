Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928529;
	b=Y25r0ADA/XGO6JS2ObOZeqIg2PLmza+IOqB1qw7T6uTmeVjtZe6OgQEktZ0pnY7yHu0q
	 zRCXUA4srjE99w0FmXDNnLO1GrUY+ZoWTpvZENfqnS2rfW2z5qc2bCz0D1gJNmsKBLKS8
	 0DLA7qDEztzAoDlSXWtHZrigBSFStoo1B6kwWCT/01HUjt36jw+o/dlO9hdW4WudSDzDU
	 6bV+UEHx+M5ORe930HmJTSpzfeEcKbsra2a07SmdEVM/N2kFJghQz4Y6j2fNhGM5wYZqj
	 2Csa9QFdO6vjb8UvmrzaR9ox90Xj/5pbRTX/g2l5fYnWTjMjLrGiM5eQ9w9Ht+JQMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
	b=TDc8RPqneb3eM2guDTutd+nYWZcvfHunKFizv8fo9WxERXYfiIHcIwxgmP1gVGKXPhz5
	 sHlQj1tV9mTSIIoZGegD/K+GJ/OcmBEEiM7W8s8kJxOxVaOcWezsL4W4pePBwxxKoHYOa
	 PicOT7Xm4KWWuBItDFvmt45R+/bBl0whf+gIG/raMNYJUhoaMIbf7zBS+n1XkDOCsUoVK
	 SNXxcmeVoL6XTB94X4RSZxlzkY8YP7mY7GaP3hGW6gur6cGScUa+9IzTCFzRRVQwohSdj
	 4GpJjdA4ub5LNsqA+NdasHSy8df5djzt0KbogszBGblil2bTIk17s3ZZuKx+BLswtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="gcRBOE/G";
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0302A606A33E
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0302A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gcRBOE/G
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f01f296937so227865ad.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928528; x=1797533328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
        b=gcRBOE/G5jL6DT18w0dN65QCrxTOLeQ9v8J0XtQ/cpN0kEjGDYxAqScxKxRBosAAZd
         IpHOGSSR7fAqa7MVprHxYA09AeQrX9Uww2I909o2mRR7KlNzE1SruHUkVR7CsZFrSzyY
         TG3gX/uXxL3T0hvHnHZ0zA8VItDjPQX7/0Jw8eqksmUlItj5AN/EfPv3L7JrSj1C2Z9p
         1ml0SfEKIdN4vU9wqebiO8bBLCDT5GKeA4LwpITvtbsLztMT1tH6Lo4Xk+SB4oUwyuMq
         HlL4wpvhtBJ95zcdRKp1Y61ItzqktNcY5oZsKt9GAiwb1JcDyQIDjrWm/MDy5gE+Y3mx
         dRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928528; x=1797533328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
        b=CP4TZXKNrTQy60S3yQLy2ph3ipg5vlQHFINXKgIOQl4U+4QATlnLZYsDP6O4x+veN9
         ayvHu5i79D3j9LGqGl+gRvjP4PeFhXmx11ALm09tWErvXV9aH3SNu8OPT5ZSRorcaAc1
         Hi+CO3MIVbH3YITgtnFriYkMmG5Ijy5dt1sVhVJ43m7f2Gx+OqvJVZU+AUdaq5D+2Uxv
         vwIHxM4fhtR9hDzmGifJVEFOsrn4qswxVf07DIioHXGfp6Pfwp6nwFz/s8+XcVUKot7g
         7X/he2AG9RluUZ/EFN7NiQNAN+yC6asEbdmNQr1dWTtgRxkCISLPf/+yqRDyccfGs5Fv
         orww==
X-Forwarded-Encrypted: i=1; AL+hErEofLvNGHKF1cVfYswKGAE4oLqrNbmP7/8YRT9Hp+PwRzgmqxyBUpEAbv9IspOa+FUjC+se1S0H0FGTHrh0iRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU4jJIH71vpYdeoLbr9AKBhqKPbi0PGsNlEwMcpSXzHTaWUJ9o
	e+z9uhCfOuCiYNM90Y64VX/jnupJjRRnOVJyZt/tCVrDopyNGpQwooY1IcaewZ1LqlesYlx60qH
	4z/ymrDxsNlAeLtgJdFFUgDrST8pMFZCjCQJX
X-Gm-Gg: AZFdTZdULBsOWyEiz9kuL6SSKTnaokz/jRAUWjJzPOy6O1pML8bVia+JY3PwgbpCOrk
	PJh4hNnx5rdXmGYHVdSjH5s8S28nCTmgjZ/s/Am+wZYHI2qGPRXnKvG+OPKNOL1bWfxB/1DtHGD
	d3jamqrQvTQHfJCEnQwH2anqiAl2MnT9GeXMZ8qcXHKkeh6M50AcdokGgnUsDoZA4hvJo5wf7AA
	z0gcmNO0r+fBe77R9sVX3FnANs4D28jBHBa8BAq460obqoPI7CF+EbVf5zRhHC/ip/2j5PzSeFz
	UBvPF/DI3T0gJ7b6gipgfr4EKCMVIJvfiUPgXROtm5UeOFMP9rT1J9auEchzN+EggeARu/wLpbK
	YQxENRZ+BK1Kckuhb8X0KeuBfu+CTXn0TdFk=
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr2640305ad.58.1796928527818;
        Thu, 10 Dec 2026 10:48:47 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3e0c58sm2189265ad.35.2026.12.10.10.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:47 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 2F358400B7;
	Thu, 10 Dec 2026 11:48:47 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 2BDE1DCE176; Thu, 10 Dec 2026 11:48:47 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v5 1/8] tcp: don't add TLS offload data to an unmarked skb
Date: Thu, 10 Dec 2026 11:46:50 -0700
Message-ID: <20261210184843.1791918-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

A plaintext send() racing with TLS_TX setup can queue an unmarked skb
past the write-queue fence if it waits for the socket lock or drops it
to wait for memory. TCP can then append TLS records to that skb, even
midway through a TLS push, and the records may leave unencrypted.

Start a new skb when MSG_SENDPAGE_DECRYPTED and the tail skb's
decrypted mark disagree. Exempt PSP sockets: PSP sets the mark without
the flag.

Chris Mason's review bots reproduced the race with a module that made
veth advertise TLS offload. On two mlx5 hosts (TLS 1.2 AES-GCM-128),
22 of 30 individual send-race attempts failed without this fix; all
25 passed with the series.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Closes: https://lore.kernel.org/netdev/1796814038.1.18709.0@kernel.org/#t
Suggested-by: Chris Mason <mason@kernel.org>
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/ipv4/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..63b91b8403e4 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 
 		trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
 
+		/* TLS offload data needs an skb of its own. PSP marks its skbs
+		 * without the flag.
+		 */
 		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
-		    unlikely(skb_frags_readable(skb) != !binding)) {
+		    unlikely(skb_frags_readable(skb) != !binding) ||
+		    unlikely(skb_is_decrypted(skb) !=
+			     !!(flags & MSG_SENDPAGE_DECRYPTED) &&
+			     !psp_sk_assoc(sk))) {
 			bool first_skb;
 
 new_segment:
-- 
2.50.1

