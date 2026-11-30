Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015264;
	b=D1d+5/TtLLBxb4s0YDNvNvCLFqd9+JYw5nQuZZpk8L4Y3dsnsU6YYoqw72KenlWPvJVC
	 IjpP169MiWnVecvH0I2e0hjC5OHa1NB2raO+T5eUY7wH79RPSNqcCCXGDpfQqkWKzj3i5
	 x0EG/ad016lseKJpNTXcBybh6FA2UnrLTaXiJxGgrMrjGBtxJAyRW6Qbx4Yxoaqf2GTSr
	 H6A2BxlyHxCMXE5G8SW/8pLGZ7Rw8arObTbH5VlXI4ezq8eKX+YHXPWBcoygcZgAjXvQq
	 3ThIaYV4UWJxGwH7kS6WlR+fA57JrroXKwmhYv5p/PSMnvcscYjHFeg/eIgz7b3T0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zcbTTu75l5osXmPvjr4EZdQWusZL/7KPbijrDdhP9kY=;
	b=hfrBbr53e8Yl7KqZOEQfBxknWwRcY7LmI+fMvtYEkLjIkBeur+xaNYje4iMUMzacJ/Ut
	 iQa3oZfKiSZfUjTXlaaIWySVLsCtx/beYSwzdQnUqiECe3ypO4OCE2i6LT5WVm9UFMz/7
	 XJDjEBP4tg1McGf1jjS4MXci9F98TLvNk2hM1lC1vCb6qvl+okyoEZ1F/Ks+SUqGnOsU5
	 jECah+EG3LRmfD396DR9PM7K93zydbMf2Iww+iqOJvb1wMHOtlsHT1X8uZ8ZVD+6xc5PW
	 BtwQbVcG4rWbI5e70js1bHVq7MgT9zwhqcsR9YBrUmC9BZgAAAnEKHy5UxSyRbIscrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Or0Fu3;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B65606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 05:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Or0Fu3
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b595601695so21745127b3.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 21:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015262; x=1796620062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcbTTu75l5osXmPvjr4EZdQWusZL/7KPbijrDdhP9kY=;
        b=B3Or0Fu3btEyKxW8MX699s8U4F6O7NfbN0CTUx5TmiDwhlp9ekxCAshS4hkZqNDUfG
         XerOru3HLzCdBaqMr+ii+iblg/XWCoeVTxCCDAFzCeLQu9R1XtRNWbIfPyYJ0iSND2xW
         XkU0bEH4QjmGpWwPd4DJ6+6YOL8fVPxLMmhRGQMceIm6Ndp6qTCy+dAPCF5GgX/f16uZ
         2kwWalbw3Ss3JMhFskeSwTrG5jyu9PDra/2oXnb8HPUu7SysMQNRyAv16LE/6pPWgshv
         aQjva3BlhQvVP5qu24yuxkvPiqWh38IAyXeC8nnUzFJ1O5pFWFH1u5L6yQ6VAeNfjyLS
         PGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015262; x=1796620062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcbTTu75l5osXmPvjr4EZdQWusZL/7KPbijrDdhP9kY=;
        b=y6KO2vriPB+EKc1Tt5ViWUkzj1rgnfT5LdrCpz64VunCQ/bbm4Fs3hL0QIdPP2CTZP
         LrC5DJ2e5nvb2XsI8jR8ETzsU0Zi23K8Pi6gcZr+grq1FkraMdOeM413/8kVZi91ZaM0
         Y+uVpl4tY+NY0DwdjTE107RWmI83k/VQnPyCrkQv4kQnOowo3X18b+dSTHTbSdBUTNE0
         Sx8LYQALWoyfwEJJJIAqXgdKZWkWnHVmJh/gDezOri1DGcX7/yIULB8REx5VXTYpCbdR
         P1XVWjP377pQLIdYLInGrr9Kvglcw/o6BqD8nZfSeXtq6BrPj1xj0Mfu6kru2NwMCFib
         LtdA==
X-Forwarded-Encrypted: i=1; AL+hErGong7j4ZxltfQ0MTxdDG5QUk2jq6/x/PqcYkMDWm2P3jUp036yLSkuSfu5cD7CdhS3qyQ+WKjX7C8IyBUHtt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Upj8HD+aEX+fDfsUHVAFJhk1EeDc0QuY0i/NlBP80XurFbHe9
	DVb3YF2k+URLLje1FBxhZxZimOyhmYwfx8dv0Ggqv+bBMc2HKz/3xbHQ
X-Gm-Gg: AZFdTZczkzmb7/j87FMYOZNH2JgUq8dHt0KEHOoF8/c/IZKo+San0mOq6G+hWrQxs8Q
	8qPbocYuiy0WWjWrgKrTVn+cZlO5AmEL9YOeDFtAlAIl+yMT+vrEfj1ZocPeCUTTFpVwRJtgj0S
	B3BXMp9egc9Tc4ymox4r/NF4BRGKkGWbf49ynIwcDtkUs59AlR2cXtqPXKmjRPKX410Sv9T19sP
	rZTrq8NOIf7ooLMtMXPZxGm0gcxOs2LtvRLDgJgymj0pM92mHUQM8E/t0C8ULFhV7S7zKTY85A6
	lm2jwxe2U4nbAPQPUA43ACtrFe9M+CpkID+Ih2iHfSRej3/DthJ6wMm5b892EC+H0lOV8O9NTEX
	mz1HQ8bESbg81223iYUhiPSyucIDTBhKS9bFwBQr55WkPywlo26hmv0xF1T9yIytQ9Zjjhv1CkR
	JSrp/qmve5cjEBvTE0nkWiq8NKuUPcItGK1MC86A5lI39WFUrLtOZLI5Dt8RY/9GIy/Zc6tiW/I
	jMnwLsqg08kti4MEBGNiLP7cEDpWhTwfn3kgVyFQYY9lUf6n+XbJqMiLcmfv5qMsJvI4Qa4/ykv
	JXK4n05qvEHSoNBCr0ZAiESFStVkW3EdiVyF/ns4ylP4jGl6oeBd
X-Received: by 2002:a05:690c:68b:b0:8b5:9561:a327 with SMTP id 00721157ae682-8b59561a45fmr31130497b3.2.1796015262530;
        Sun, 29 Nov 2026 21:07:42 -0800 (PST)
Received: from VPN-156-19.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm126540357b3.12.2026.11.29.21.07.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 21:07:41 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	kuniyu@google.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	tpluszz77@gmail.com,
	brauner@kernel.org,
	alice.kernel@fastmail.im,
	kylebot@openai.com,
	joe@dama.to,
	leitao@debian.org,
	xudu@redhat.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/3] udp: Ignore a connect()-set device in the bind conflict check
Date: Mon, 30 Nov 2026 00:07:28 -0500
Message-ID: <20261130050729.893-3-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130050729.893-1-juanagusnicco@gmail.com>
References: <20261130050729.893-1-juanagusnicco@gmail.com>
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

The bind conflict checks compare sk_bound_dev_if, which connect() also
writes, for a link-local or multicast IPv6 peer.

This is only safe if the device is the one that bind() reserved. A
socket bound with no device holds its port on every device, but while
it is connected to such a peer it looks bound to one device, so a bind
of the same port on another device is admitted.

As a result, an unprivileged user can bind a port that another user's
socket holds, and receive the datagrams that arrive on its device once
that socket disconnects:

  victim:   bind([::]:P), connect(fe80::1%eth0)
  attacker: SO_BINDTODEVICE(eth1), bind([::]:P)   /* should fail */
  victim:   connect(AF_UNSPEC)

Compare the device that bind() reserved instead: none for a socket
whose device connect() set, which SOCK_CONNECT_DEV records. A VRF
master that connect() narrowed to one of its interfaces does not get
the flag and is compared as before.

Note that the checks read the flag without the other socket's lock, so
it is ordered against the device with barriers: seeing the device
before the flag would trust a connect()-set device again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- Read the device of the socket being bound directly, and load the
  other socket's device once and pass it to udp_sk_reuseport_match()
  (Willem).
- v1: https://lore.kernel.org/netdev/20261120174341.35873-4-juanagusnicco@gmail.com/

Notes:
- A connect() that sets the device and is undone again, both between
  the two reads of the flag, can still be seen as a bound device, so a
  conflicting bind can be admitted. Not fixed here because closing it
  needs a sequence count in struct sock, a larger change for a window
  that the other socket's owner has to open within two loads.
- connect() also narrows the local address of a wildcard-bound
  socket, which opens the same window through the address. It is not
  fixed here: connect() moves the socket to the secondary hash slot of
  the narrowed address, so a specific-address bind on a busy port never
  scans it. Closing that needs either a full scan on every bind or no
  rehash on connect, which slows down binds or lookups on busy ports,
  so I leave it for a separate patch.

 net/core/sock.c     |  2 ++
 net/ipv4/udp.c      | 42 ++++++++++++++++++++++++++++++++++--------
 net/ipv6/datagram.c | 12 ++++++++++--
 3 files changed, 46 insertions(+), 10 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 8d5ed878fab7..f55249f11da1 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -650,6 +650,8 @@ static int sock_bindtoindex_locked(struct sock *sk, int ifindex)
 
 	/* Paired with all READ_ONCE() done locklessly. */
 	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
+	/* Pairs with the first smp_rmb() in udp_bound_dev_if(). */
+	smp_wmb();
 	WRITE_ONCE(sk->sk_userlocks, sk->sk_userlocks & ~SOCK_CONNECT_DEV);
 
 	if (sk->sk_prot->rehash)
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index ff4f4845f2d0..6807ce5f3e2e 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -131,11 +131,28 @@ EXPORT_PER_CPU_SYMBOL_GPL(udp_memory_per_cpu_fw_alloc);
 #define MAX_UDP_PORTS 65536
 #define PORTS_PER_CHAIN (MAX_UDP_PORTS / UDP_HTABLE_SIZE_MIN_PERNET)
 
-static bool udp_sk_reuseport_match(struct sock *sk, struct sock *sk2)
+static int udp_bound_dev_if(const struct sock *sk)
+{
+	int dif;
+
+	if (READ_ONCE(sk->sk_userlocks) & SOCK_CONNECT_DEV)
+		return 0;
+	/* Pairs with the smp_wmb() before SOCK_CONNECT_DEV is cleared. */
+	smp_rmb();
+	dif = READ_ONCE(sk->sk_bound_dev_if);
+	/* Pairs with the smp_wmb() after SOCK_CONNECT_DEV is set. */
+	smp_rmb();
+	if (READ_ONCE(sk->sk_userlocks) & SOCK_CONNECT_DEV)
+		return 0;
+	return dif;
+}
+
+static bool udp_sk_reuseport_match(struct sock *sk, struct sock *sk2,
+				   int dif2)
 {
 	return sk2->sk_family == sk->sk_family &&
 	       ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
-	       sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+	       dif2 == sk->sk_bound_dev_if &&
 	       sk2->sk_reuse == sk->sk_reuse &&
 	       inet_rcv_saddr_equal(sk, sk2, false);
 }
@@ -157,14 +174,18 @@ static int udp_lib_lport_inuse(struct net *net, __u16 num,
 		    sk2 != sk &&
 		    (bitmap || udp_sk(sk2)->udp_port_hash == num) &&
 		    (bitmap || !sk2->sk_reuse || !sk->sk_reuse) &&
-		    (!sk2->sk_bound_dev_if || !sk->sk_bound_dev_if ||
-		     sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    inet_rcv_saddr_equal(sk, sk2, true)) {
+			int dif2 = udp_bound_dev_if(sk2);
+
+			if (dif2 && sk->sk_bound_dev_if &&
+			    dif2 != sk->sk_bound_dev_if)
+				continue;
 			if (!bitmap) {
 				if (sk2->sk_reuseport && sk->sk_reuseport &&
 				    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 				    uid_eq(uid, sk_uid(sk2))) {
-					if (udp_sk_reuseport_match(sk, sk2))
+					if (udp_sk_reuseport_match(sk, sk2,
+								   dif2))
 						return 0;
 					continue;
 				}
@@ -194,13 +215,16 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
 		    sk2 != sk &&
 		    (udp_sk(sk2)->udp_port_hash == num) &&
 		    (!sk2->sk_reuse || !sk->sk_reuse) &&
-		    (!sk2->sk_bound_dev_if || !sk->sk_bound_dev_if ||
-		     sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    inet_rcv_saddr_equal(sk, sk2, true)) {
+			int dif2 = udp_bound_dev_if(sk2);
+
+			if (dif2 && sk->sk_bound_dev_if &&
+			    dif2 != sk->sk_bound_dev_if)
+				continue;
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sk_uid(sk2))) {
-				if (udp_sk_reuseport_match(sk, sk2)) {
+				if (udp_sk_reuseport_match(sk, sk2, dif2)) {
 					res = 0;
 					break;
 				}
@@ -2208,6 +2232,8 @@ int __udp_disconnect(struct sock *sk, int flags)
 	sock_rps_reset_rxhash(sk);
 	if (userlocks & SOCK_CONNECT_DEV) {
 		WRITE_ONCE(sk->sk_bound_dev_if, 0);
+		/* Pairs with the first smp_rmb() in udp_bound_dev_if(). */
+		smp_wmb();
 		WRITE_ONCE(sk->sk_userlocks,
 			   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
 	}
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index 9fbb78aa9d68..89870e142835 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -142,9 +142,12 @@ EXPORT_SYMBOL_GPL(ip6_datagram_release_cb);
 
 static void ip6_datagram_connect_dev(struct sock *sk, int old_dif, int dif)
 {
-	if (!old_dif && dif)
+	if (!old_dif && dif) {
 		WRITE_ONCE(sk->sk_userlocks,
 			   sk->sk_userlocks | SOCK_CONNECT_DEV);
+		/* Pairs with the second smp_rmb() in udp_bound_dev_if(). */
+		smp_wmb();
+	}
 	WRITE_ONCE(sk->sk_bound_dev_if, dif);
 }
 
@@ -276,9 +279,14 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 		np->flow_label = old_fl6_flowlabel;
 		inet->inet_dport = old_dport;
 		WRITE_ONCE(sk->sk_bound_dev_if, old_bound_dev_if);
-		if (!old_bound_dev_if)
+		if (!old_bound_dev_if) {
+			/* Pairs with the first smp_rmb() in
+			 * udp_bound_dev_if().
+			 */
+			smp_wmb();
 			WRITE_ONCE(sk->sk_userlocks,
 				   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
+		}
 		goto out;
 	}
 
-- 
2.43.0

