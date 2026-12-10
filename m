Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928530;
	b=vJRiT2eJnKQs1aNwS6eHXMexVOZqpOvZIIiADCvvkiUDzqdkUuvjlu79XhcSt+4EGaDS
	 eLFLfxyU7pVwHrOOCkUkIy00sXoJ0S4+B2KMNsJdG5GyMuzifJLV1k4IYPgl903JBY2Ot
	 Y+Ze9Dv/CWquBynXkuiiq34Ax7fXvdp5pBeDWOOG+o2f2XiffSvVDZWLslefGSqcxrbMd
	 H0FkGTp+Mi6pw6IKJxSp5Ssw7kc+HR3C3YZovCy9aE1IgC6UB3D59edkS0SeVGEo2kzKQ
	 FexvFIYTL8qAML4+XFccIpOJHWMIotJ4/K1t3QaMyH/vSNj9WwFsk8yMrvNrYgFQ6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
	b=YGuczo1QloOYWPLmfdn17WEKERiBktut4nIqXCULWTeapkrzqZ6fBAUwtQbjb02y0uvl
	 tBDnINGAJVwQHpwN0BL39gW5ig+AZFbfpdYsfxb45JiYlafemffnusu5KqS2WbSoyOElO
	 pTlndP9WO31qCOYq2rDREZvmMHPP5wZh03F9AYvLQfl158Xa7eg8+pDd+l98nEMK4YJYC
	 b6xQnLiydCR1kCYF5iU8RJTq4SO2GfvsCzGL9JLcB4wictgN26YfTFqjrDn25OSUEla2m
	 Va6U6EWPq1k/mcOeAgw3AgGqI7S0s8dTU92kPyte6ESXgET8o8ZD9WhCDmsLz0TtR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21BA606A698
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21BA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso48335a91.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928529; x=1797533329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=Iqoxj4MPVmcOHALzxConDqA+6MebBGt/PhilpJjyUBUQ7Tmv4uZYdOofPvc0SXO7Pj
         oVz0UKPJUAxh5afodCbLFUVaHnzKuj7ieOfxqpvqJ4zXGlA6GEJVqKsp4nq/d1T2EQ5b
         gnDOBlmbfG7jW7/irvx0tL57C/t0yop1Kj+KRnAuuKGcvYaVaTi0jmZHq9H3rSrQrdOl
         cmT4Ic+tmCeWKXqVnlfc417uQpEk6020ludCu8OcOZpVKe0CMCK+J2gODl9fgE2EKlUq
         cjEyVctROytqWO6PYohlV1FVFo+moJQSIyXWCBoxcLoxvwDtzljUhGMTUzBYAJthxQQW
         5o5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928529; x=1797533329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=2OXtZATb4wH10gM3PkL68Ag3CRzcRK8ZvIuHkra1CQzlAdTV8gqIpJeQB9D3wRO4Hi
         ANFRoH2nNKe87s4oHdWo9WsUCQ6jrqWOAqcpx8W+l4fcpqDyaEp+w6i04cJMz6vpxWdk
         fZ1bV491ZOcFiZa85lDZyD98BbvRkKc8AbqdxifZ4QemahdltQdgBLf9Ojsrufcdr8e3
         KuemD+cxr2KSYxCxxtbDB1XyT3+hBuBbfXtiBCBpZsmyOo9l8KsCSTjey/GQvpfqv0kV
         4JnfCnJd0z/gBXR3kyCVm7olF/1cmJTV9K/6oCzrSIa0fZR1/6SE6E37y4PbgjaM/p52
         L4kA==
X-Forwarded-Encrypted: i=1; AL+hErHCEb89DhxqOq1M/6S8GqXJ4aAzE2nRAh4mkMvpN7yHl7Gh0UZSTUVRejMelkZ053JC6LPHkwqyliFjuYZbFEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9+Tj2su58d2QYeYok1GQoo5I7tiGObnv6WEB6L0Eeb0YKxy6I
	YztwUidSCu02DLiX8NiuvdQe8AXTcDxN2puppz5STHD3sPfKM4V7BdvYvLBabxBmacMOm27AdQb
	8z/lTjJ3ca+/VqlEgbaearG327tfqTJBfMQoFjLHMCW8dABFrTJvr
X-Gm-Gg: AZFdTZf3u1b8Hi0ySWC223eaKoNwu7vlrSk6r1C4Pa65bGH8cF0MoUw0B08yIKXCWLm
	JHOMFUbvfi3wda67rAC48iJ3TMbWHHAJDds0VahbxFNt9OLPFvQYhjUV+kn36G+2vy+WZwoL3vR
	SpF7awU3b+MbGRuHnWhG4HnKrWmw5Pi2zbDAPLKfEFPICL61zs1SUGkwKsdjTMOsCsM5ZX5GBU9
	Y8KhuR3QJXAs+2AyeSxpSAEN7oWNcMNPuA0GdsH1w6sMF7fvnTAUzGdK7/mlmv7MwTAHUE7DEZ1
	XKjeIikUMe6Ny/EP/cwK8KbkpOqE0sXnmL9fLT4kOOlH2WEempq9mkjsdk6TuOkGIJs0/VOK0KS
	zA0iiE7lsPI6dUymsY0I=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr6573664a91.43.1796928528959;
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9630c51sm62483a91.2.2026.12.10.10.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 5430D400B7;
	Thu, 10 Dec 2026 11:48:48 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 514D1DCE176; Thu, 10 Dec 2026 11:48:48 -0700 (MST)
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
	stable@vger.kernel.org
Subject: [PATCH net v5 2/8] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 10 Dec 2026 11:46:51 -0700
Message-ID: <20261210184843.1791918-3-rjethwani@purestorage.com>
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

When a TLS device goes down, both the bond and its slave can run
software fallback on the same skb. Encrypting it twice can expose
plaintext. Pass unmarked skbs through and clear skb->decrypted on
fallback output.

Backport "tcp: don't add TLS offload data to an unmarked skb" and
commit 7a4b2f431908 ("net: don't fragment decrypted skbs") first. Both
are needed to keep offload plaintext marked.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
idle bond bounce corrupted the echo and the in-flight bounce returned
EBADMSG. Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..80732be9a6ba 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +373,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data and fallback ciphertext need no encryption. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

