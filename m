Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928532;
	b=AhcOO6C1jIqtDL57VOvQYhcwTypxZDnxwZNIWURsmvJWSFCYEmAxYOwwUIygA3MwGfMO
	 HSe0XPetOGBuB98olZ14DkjTrq0Elix/4HWIDxGLfjZhJlHPv05P/iaeWrEKWiCPmZdCR
	 HQYrX5q647TOfyZIiGwuwtWXEWn6UpnVEFZCXl810pPi/hd3muELfID3AWrPpdf+LPx5V
	 ueR57qXTp/4H+KYApUy+1WItqSQ/ltarl6R2GDCV3OGW5NRey3EyVEOEOI3NMGS72StpE
	 yz3cgb/jbEdm+Lc9pZVXSRkshGjTVwkEJF899B9nHh8rdHIoI6v1jy+K6EiwW3VO9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
	b=HV2SnGGOL/hTDK3HXiBAMEMiIcCioSvcZmSAB//Mlax7nZaPjEyEFgMTDe53e4PdBh2Q
	 J+dkYve/SvIhZmMcXfRTagrXuXOcCxM0nNDNR/TKfVf2iJf95dFs4Od+f7w/80fyK8JF9
	 zil9eQGmw5+Y1w5+MyFqoH0syVWHg/3QwESAtPFKGZO6McZK8trdbfrnksmuOLLL8C14Q
	 9twfPAICnXIM7HowNPGAUnYI10OoPL3YXoz9/WIzSzDWu8CS13Gldss4Kw/Zd7g4h9YAk
	 9Ps1z9XigSfd0jHBkScPuzqDF8AILk+MEky7nnM4IVVg5G+zFciD6ATWZCf2Oic4HcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="d/SUi7R9";
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2501B606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2501B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=d/SUi7R9
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1695528b3a.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928530; x=1797533330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
        b=d/SUi7R9z/HBII129YWNjujs5dP4518QYNsDPVQxKVRrT2qqNdH/0/jFPZ0BkBsM8+
         ikRlXAebMlK1eBFMXQ+kqybwZt1zcT4TgxiC68nB3JkW0SXJy8B0nqtamhrLZ2yjSt1P
         Sijt3sMQ/7vz+/qCrjE0k+efwwcQzjaMsx9oBYSUVR37Rds8IY71IlZ9idwciWi431uA
         xWU975g7a2zJTTEY2cr8Ch36uauhy/52DsUx1l6sF4gR02isAfd3IOETr++zKkWSnrie
         ij6qpyCEzu4eVcJcybupU0e1UF6YsxcAjjCoEkyfuQvLk8FHxDfCuV6nrCNcZpKGUl/Y
         SZwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928530; x=1797533330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
        b=usQPgXr34TG15aeP7Ijqb27M/rlEoUFhCaDhJdSmwc60UZ8694gBGDZowZohU1mh0O
         u0vLn9M1GGBKwCKPXgHUC3/1z0K+AKpP9/o3tjFMlSmEAlLWqqtyxeFhrNcj8ntbvDlr
         XXmJuVuo9zSVYbafXrXn/uehJiykBtgtNI8bNsI8qmsAWfar0VI3Zjkgsb9dthOiY6VP
         K/CWfvS/rrjegtCA2luN4LiJik3tmomT2zzqbygG65Ygn10vje15hKWZBsG3kPPsZ4S0
         J9oUy8tI3i8A5bMpU9G7bpzAqApenEf9kVetJhjP70F5GOiwwUf2P780Cun79V6HXC8w
         qTrA==
X-Forwarded-Encrypted: i=1; AL+hErFPQ/Y+PFE7k/4U1XveV8SWHN0lxfR+ucdtJsDyUyTe74+pWZ/gNdj2omUEFZj1xJhW5VNCfkKU4Hak3K7moN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAB/gHbzRFcvFO7kblx3jiP7Ik4n20E7tERdio0yVq+29kHI8s
	JJKRQaEYqVSkyukvXFMh1LtXNsnR5kkgibIoFHGzYVZ2dCg4plPe35vYO/q4Iu/Immv6ouVhHbA
	V89F0syTUNZTnYG2IGooueZBpOhCUUYRGfy46
X-Gm-Gg: AZFdTZcjZELQcKUuyFwb7wKHhPlmPhYKrOfg8ucmiZxAK15lDmhstYR9KDYltRQcXLl
	w3jlVlZQdINJ9ScMd5O+4lJU+DuwmVmToejj3LRktziE/zq/0wg4E7DbudQqlqiTnA9obqmqMLx
	Rgh1EGzrmaDq0H7xZ1dxsa96Kwo4Y37d/AkkOAmCpJZg6lCQ+XY4XHUbxniz4xmbw5XSqOnZoC4
	eR+rJSfPfpuXsq5raYWXBNWBM/EYzl3SJeRqXl875/8SQeLsaCpyU7mbim3gjHdfZbqREOSr4+p
	ukw5HSDqRpJwt5yRVgk97DOCNVLjbMlY3WSb4kca0272FA16gbswIZTGo2XxQopXmzfMH4VBgB7
	vZPiglXqrPB7NOV/JZMA2i/AGuCvacqQhoi0=
X-Received: by 2002:a17:90b:2e51:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b86f513db2mr7089540a91.64.1796928530344;
        Thu, 10 Dec 2026 10:48:50 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b926f30bsm34285a91.3.2026.12.10.10.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:50 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 7A7B3400B7;
	Thu, 10 Dec 2026 11:48:49 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 77BC7DCE176; Thu, 10 Dec 2026 11:48:49 -0700 (MST)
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
	Aviad Yehezkel <aviadye@mellanox.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt fallback output again
Date: Thu, 10 Dec 2026 11:46:52 -0700
Message-ID: <20261210184843.1791918-4-rjethwani@purestorage.com>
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

Software fallback leaves ciphertext on the offloaded socket. A driver
that checks only the socket can encrypt it again and expose plaintext.

Require skb_is_decrypted() in tls_is_skb_tx_device_offloaded(). This
depends on "tls: device: keep tls_sw_fallback() from encrypting its own
output" clearing the mark on fallback output. Bonding and cxgb4 also
use the helper for queue selection, so pure ACKs, pre-offload data and
fallback output take the normal TX path.

Sashiko raised the upper-device case during review; inspection of the
TX path confirmed it. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
macvlan reroute corrupted the echo before the fixes and passed with
the series. Other drivers were checked by inspection only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 Documentation/networking/tls-offload.rst | 4 ++++
 include/net/tls.h                        | 3 ++-
 net/tls/tls_device.c                     | 4 ++--
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/tls-offload.rst b/Documentation/networking/tls-offload.rst
index cf0e599c06a1..1c4becb6d3ea 100644
--- a/Documentation/networking/tls-offload.rst
+++ b/Documentation/networking/tls-offload.rst
@@ -138,6 +138,10 @@ through the driver and which belong to the offloaded socket will be after
 the expected sequence number and will have kernel record information.
 In particular, already encrypted data may have been queued to the socket
 before installing the connection state in the kernel.
+Such segments do not have ``skb->decrypted`` set, and
+``tls_is_skb_tx_device_offloaded()`` returns false for them, as it does for
+the output of the software fallback. Drivers must not apply TLS offload to
+them.
 
 RX
 --
diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c3..9998b5582091 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
 
 	return sk && sk_fullsock(sk) &&
 	       (smp_load_acquire(&sk->sk_validate_xmit_skb) ==
-	       &tls_validate_xmit_skb);
+	       &tls_validate_xmit_skb) &&
+	       skb_is_decrypted(skb);
 #else
 	return false;
 #endif
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd1..65478b5089cc 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1198,8 +1198,8 @@ int tls_set_device_offload(struct sock *sk)
 	up_read(&device_offload_lock);
 
 	/* following this assignment tls_is_skb_tx_device_offloaded
-	 * will return true and the context might be accessed
-	 * by the netdev's xmit function.
+	 * will return true for skbs marked decrypted, and the context
+	 * might be accessed by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
 	dev_put(netdev);
-- 
2.50.1

