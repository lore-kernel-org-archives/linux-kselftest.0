Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015260;
	b=zIhe6HoY4tt2YuStRTgNCIAPCYnZcqhDbSh94M7IGw4Mah38u1PJYvaqXbKqJGxfeZ0C
	 yg72Ky95mPDeBjtbImNNGq33nsYC8AZGlHYTMabtx0UXRfC0KiSEouuI9YIdB0yn34NLM
	 PQCMMYPcSSr8mCqJUl3gVuqYk0oRzhKyTY1gokV1WJ3IE1ul6vT+3OJCCzikwz2SY69ez
	 hBFwG7x7incXgVrfcaat9+kwvse/rFlkIP47x7sUHnMc/8EUMfSX+1TfKkdQfYsmsm4Fm
	 Fq5eyjuuAQWSaaLiigIPdXuL2mPFTFPPxU5maBvOXZXgDIqC3A0yiakqjtk1tXA1CIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yh2K8T4V9/2jTseaZxbmuY7dh1JsqlfI63/jJJH4evs=;
	b=nZOCkXAQswWqwqkhF3SbfdzemosKHaFirJ3E79Tm75Kqde99mVl9mAsrTp/IB7s9eDB0
	 0/PjudZtYWq16ICVoERT0bdAn35bailEcrFsZm96QyCU//+XZeaJJ/+HBBk5e8wjDR2U+
	 lUyH8K6JBtfJY054YlOC9f7LlqKFD9qSScHsDYouBsMTH6Cd2qvV4DKCI667L5auiBbEh
	 Pu3+bCA023ZYtX17RuypFQt6Z8jyudgbkLaqC1hbCspj4piD+tIdUHa8taXW+xJxRUYuy
	 iEvqZn9XDrHLZ91QiCrKvGeUp4kyQFSFufVNiGS6k3b94Qm9dB9jiM+PzNVQxp7LQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhs65qEi;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FA1606A32E
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 05:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhs65qEi
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4cc793704so79778587b3.2
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 21:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015259; x=1796620059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yh2K8T4V9/2jTseaZxbmuY7dh1JsqlfI63/jJJH4evs=;
        b=dhs65qEiubJfETTxOtwnFz4bPo+TNNhwevp7/DHgpNDDyzJlG0BV7F9hJByfSTPVzC
         +tfuwtyY3+LD+7HYpcCOU6Eh5BxQItMc885nkBc5z7dTzNDD2dXNgQI6dJn3EtpNid86
         nLAkXIixlVWDtUPY/odT/NaYSU+acPtMz0I3nMvIE4IyZAwgV9ilSRvkdyHiRO9e0QQP
         a6rpL53kkg+iz8daQKc2Qe+V5F1D6S3OeWqw3rDMvl76PBRBgqM8Qk4r1Z6Cb3KlDvEk
         1UjUv+jFeyAjVKvLXL8WaM20BggDMeqgsjwHuyVE+LMVKMrWs/LvPS5eh/x6Y7rWHlLv
         AAbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015259; x=1796620059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yh2K8T4V9/2jTseaZxbmuY7dh1JsqlfI63/jJJH4evs=;
        b=w2Gxm5m9gIn/PsR3K7l0njVVBQ+jy69bV9P07MSuHjTdnWFNMvtvdcnAIR8L0jJB/A
         Gg7hgymF9TCzNO2v7MtrxSNYihp4jpb7Z3v9SfhezCDUCGaqev+iaqCedA+WJfuoOgj8
         S2OOAGwsd3kefbWYhXjk3od/4UeqU2YIN6ddemxqpYfmqix8cF96uJUXdGQHqpeCCLZh
         u8qNjouDJ25zmPxx94LAdx/TWL17C0b9QgcGIi+58ias/f+e1u2klks8l6G9efCIiv6K
         FgvgV3qCU75QfA6Nmu5xcj+Z8dJ9H6cXqUefcnznKxTis5Tk/++df1JFwSrLVzaMJAWJ
         OVJg==
X-Forwarded-Encrypted: i=1; AL+hErFSE+UZfLU+ByJLrfn9YxidSGVrgsjWqlsvKpUxrM6QxSKWj0IGWG+2oSTRWOAEVWhmfZhJL4uEglmxnStppu8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+849P1c2kTHfv4vz3sj4QcOXOxVaCYMwjGDnh5yCaTPmmcyp6N
	dQahOx1z4Xtymh5ntC23NNbw+R8N3JUp9kukzQU9eK7LcWeJy3+0prgt
X-Gm-Gg: AZFdTZfwvhAOQPeagxknIhgBqyxiYf+QugnYvlAUkbBtQvgYq2bATT01L5ho0rz/4dF
	Pcc1GiZ91hdsiNnHHW4EEkhroQLDCvoAWOTYPbV1swhjS+7whnwm9nOOCnD83S5ntKm9CCLCC03
	miZrR0tjhbAGpSTT1dX1dRTSIpHsPKZyq3Rbyoop3q6e9RhtfVARc4sOrEbdiDz2cux19HvcHM8
	0QOCemdV9u682yjaTM2qSd9e3tbWZhs1Xu+ZUZyn0WXVrbQD5B9WVCqbWQEe3laRe8iZTW46v06
	UqYjcZmunU4BgxTaPCHBX16ZAJ32C7biGK/Z8W+OlBpn87xJByTDkCdTxPVTApQ3gPCMK2fXkIL
	6BSTSHA+K1Se3cE0W7NUnsPBZl0c5ZWKnPjbUYSKDVBjllY+yDVtnQAsGJgI8YlZovdqkM4GrtW
	CQclZwZQdO37T8yAGEgx0sPdaTVEpjVbXqCHZPZAJLJiwYKR8jCfdc+ZB4EW6PLUQ0FGXqUhxHm
	3bv4Yx2uCuoCMBoHGUe0C6BaW6cUidMMSnJwnOezFO/WFqA8MzHhZ1jaG90A3vZ8Oltnij0bMoJ
	XeEQi6SBUZUsGhWTIcTX5qXpsVL5TC1v4Y++pxtipxNLrooF3eIbEO8rB5CQxnW1QF8fUprk0Q=
	=
X-Received: by 2002:a05:690c:9c0b:b0:8b5:9aba:d381 with SMTP id 00721157ae682-8b59abad466mr29174367b3.2.1796015259007;
        Sun, 29 Nov 2026 21:07:39 -0800 (PST)
Received: from VPN-156-19.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm126540357b3.12.2026.11.29.21.07.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 21:07:38 -0800 (PST)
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
Subject: [PATCH net v2 1/3] udp: Keep the bound device on disconnect unless connect() set it
Date: Mon, 30 Nov 2026 00:07:27 -0500
Message-ID: <20261130050729.893-2-juanagusnicco@gmail.com>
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

__udp_disconnect() clears sk_bound_dev_if unconditionally, without a
bind conflict check.

This is only safe for a device that connect() set, which
__ip6_datagram_connect() does for a link-local or multicast peer. The
device can also come from:

- The user, with SO_BINDTODEVICE, SO_BINDTOIFINDEX or a bind() to a
  scoped IPv6 address.
- A cgroup program, as with ip vrf exec.

The bind conflict checks treat sockets bound to different devices as
not overlapping. As a result, an unprivileged user can bind an address
and port that another user's socket holds on another device, clear its
own device, and receive the other socket's datagrams:

  victim:   SO_BINDTODEVICE(lo), bind(0.0.0.0:P)
  attacker: SO_BINDTODEVICE(eth0), bind(127.0.0.1:P)
  attacker: connect(AF_UNSPEC)            /* clears the device */

Record in sk_userlocks that connect() set the device of a socket that
had none, and only clear the device on disconnect in that case.
SO_BINDTODEVICE and SO_BINDTOIFINDEX drop the record.

Disconnect now writes sk_userlocks, which ping, raw and L2TP sockets
reach without the socket lock. Take it in their IPv6 disconnect
callbacks, as udp_disconnect() does. IPv4 sockets never get the record.

Note that this changes what disconnect does in two cases, for UDP, ping,
raw and L2TP sockets, which all use __udp_disconnect(). A program that
relied on disconnect to clear a device it set itself now finds the
device still there, and needs CAP_NET_RAW to change it, as on a socket
that never connected. And a VRF socket that connect() moved from the
master to one of its interfaces now keeps the interface after
disconnect, where it used to leave the VRF. Putting the master back is
not safe, because another socket may have bound the same port on the
master in the meantime.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- Take the socket lock on IPv6 ping, raw and L2TP disconnect (Willem).
- Move the VRF note into the commit message (Willem).
- v1: https://lore.kernel.org/netdev/20261120174341.35873-3-juanagusnicco@gmail.com/

 include/net/ipv6.h  |  1 +
 include/net/sock.h  |  4 ++++
 net/core/sock.c     |  1 +
 net/ipv4/udp.c      | 13 +++++++++----
 net/ipv6/datagram.c | 27 +++++++++++++++++++++++++--
 net/ipv6/ping.c     |  2 +-
 net/ipv6/raw.c      |  2 +-
 net/l2tp/l2tp_ip6.c |  2 +-
 8 files changed, 43 insertions(+), 9 deletions(-)

diff --git a/include/net/ipv6.h b/include/net/ipv6.h
index 3de07e738538..b55b4dd73593 100644
--- a/include/net/ipv6.h
+++ b/include/net/ipv6.h
@@ -1149,6 +1149,7 @@ int ipv6_getsockopt(struct sock *sk, int level, int optname,
 int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *addr,
 			   int addr_len);
 int ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *addr, int addr_len);
+int ip6_datagram_disconnect(struct sock *sk, int flags);
 int ip6_datagram_connect_v6_only(struct sock *sk, struct sockaddr_unsized *addr,
 				 int addr_len);
 int ip6_datagram_dst_update(struct sock *sk, bool fix_sk_saddr);
diff --git a/include/net/sock.h b/include/net/sock.h
index 3144efad8c36..478c6366d054 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -1534,6 +1534,10 @@ static inline int __sk_prot_rehash(struct sock *sk)
  * define SOCK_CONNECT_BIND - &sock->sk_userlocks flag for auto-bind at connect() time
  */
 #define SOCK_CONNECT_BIND	16
+/**
+ * define SOCK_CONNECT_DEV - &sock->sk_userlocks flag for a connect()-set device
+ */
+#define SOCK_CONNECT_DEV	32
 
 struct socket_alloc {
 	struct socket socket;
diff --git a/net/core/sock.c b/net/core/sock.c
index 5675053625e6..8d5ed878fab7 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -650,6 +650,7 @@ static int sock_bindtoindex_locked(struct sock *sk, int ifindex)
 
 	/* Paired with all READ_ONCE() done locklessly. */
 	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
+	WRITE_ONCE(sk->sk_userlocks, sk->sk_userlocks & ~SOCK_CONNECT_DEV);
 
 	if (sk->sk_prot->rehash)
 		sk->sk_prot->rehash(sk);
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..ff4f4845f2d0 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -2196,6 +2196,7 @@ static int udp_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 
 int __udp_disconnect(struct sock *sk, int flags)
 {
+	u8 userlocks = READ_ONCE(sk->sk_userlocks);
 	struct inet_sock *inet = inet_sk(sk);
 	/*
 	 *	1003.1g - break association.
@@ -2205,15 +2206,19 @@ int __udp_disconnect(struct sock *sk, int flags)
 	WRITE_ONCE(inet->inet_daddr, 0);
 	inet->inet_dport = 0;
 	sock_rps_reset_rxhash(sk);
-	WRITE_ONCE(sk->sk_bound_dev_if, 0);
-	if (!(sk->sk_userlocks & SOCK_BINDADDR_LOCK)) {
+	if (userlocks & SOCK_CONNECT_DEV) {
+		WRITE_ONCE(sk->sk_bound_dev_if, 0);
+		WRITE_ONCE(sk->sk_userlocks,
+			   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
+	}
+	if (!(userlocks & SOCK_BINDADDR_LOCK)) {
 		inet_reset_saddr(sk);
 		if (sk->sk_prot->rehash &&
-		    (sk->sk_userlocks & SOCK_BINDPORT_LOCK))
+		    (userlocks & SOCK_BINDPORT_LOCK))
 			sk->sk_prot->rehash(sk);
 	}
 
-	if (!(sk->sk_userlocks & SOCK_BINDPORT_LOCK)) {
+	if (!(userlocks & SOCK_BINDPORT_LOCK)) {
 		sk->sk_prot->unhash(sk);
 		inet->inet_sport = 0;
 	}
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index ff7a7ffbf983..9fbb78aa9d68 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -29,6 +29,7 @@
 #include <net/tcp_states.h>
 #include <net/dsfield.h>
 #include <net/sock_reuseport.h>
+#include <net/udp.h>
 
 #include <linux/errqueue.h>
 #include <linux/uaccess.h>
@@ -139,6 +140,14 @@ void ip6_datagram_release_cb(struct sock *sk)
 }
 EXPORT_SYMBOL_GPL(ip6_datagram_release_cb);
 
+static void ip6_datagram_connect_dev(struct sock *sk, int old_dif, int dif)
+{
+	if (!old_dif && dif)
+		WRITE_ONCE(sk->sk_userlocks,
+			   sk->sk_userlocks | SOCK_CONNECT_DEV);
+	WRITE_ONCE(sk->sk_bound_dev_if, dif);
+}
+
 int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 			   int addr_len)
 {
@@ -229,11 +238,13 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 				err = -EINVAL;
 				goto out;
 			}
-			WRITE_ONCE(sk->sk_bound_dev_if, usin->sin6_scope_id);
+			ip6_datagram_connect_dev(sk, old_bound_dev_if,
+						 usin->sin6_scope_id);
 		}
 
 		if (!sk->sk_bound_dev_if && (addr_type & IPV6_ADDR_MULTICAST))
-			WRITE_ONCE(sk->sk_bound_dev_if, READ_ONCE(np->mcast_oif));
+			ip6_datagram_connect_dev(sk, old_bound_dev_if,
+						 READ_ONCE(np->mcast_oif));
 
 		/* Connect to link-local address requires an interface */
 		if (!sk->sk_bound_dev_if) {
@@ -265,6 +276,9 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 		np->flow_label = old_fl6_flowlabel;
 		inet->inet_dport = old_dport;
 		WRITE_ONCE(sk->sk_bound_dev_if, old_bound_dev_if);
+		if (!old_bound_dev_if)
+			WRITE_ONCE(sk->sk_userlocks,
+				   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
 		goto out;
 	}
 
@@ -287,6 +301,15 @@ int ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int ad
 }
 EXPORT_SYMBOL_GPL(ip6_datagram_connect);
 
+int ip6_datagram_disconnect(struct sock *sk, int flags)
+{
+	lock_sock(sk);
+	__udp_disconnect(sk, flags);
+	release_sock(sk);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(ip6_datagram_disconnect);
+
 int ip6_datagram_connect_v6_only(struct sock *sk, struct sockaddr_unsized *uaddr,
 				 int addr_len)
 {
diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
index 6e90d0bf9f3d..ac61d809de61 100644
--- a/net/ipv6/ping.c
+++ b/net/ipv6/ping.c
@@ -200,7 +200,7 @@ struct proto pingv6_prot = {
 	.close =	ping_close,
 	.pre_connect =	ping_v6_pre_connect,
 	.connect =	ip6_datagram_connect_v6_only,
-	.disconnect =	__udp_disconnect,
+	.disconnect =	ip6_datagram_disconnect,
 	.setsockopt =	ipv6_setsockopt,
 	.getsockopt =	ipv6_getsockopt,
 	.sendmsg =	ping_v6_sendmsg,
diff --git a/net/ipv6/raw.c b/net/ipv6/raw.c
index 00d832c7cdae..10cb28d864d5 100644
--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -1214,7 +1214,7 @@ struct proto rawv6_prot = {
 	.close		   = rawv6_close,
 	.destroy	   = raw6_destroy,
 	.connect	   = ip6_datagram_connect_v6_only,
-	.disconnect	   = __udp_disconnect,
+	.disconnect	   = ip6_datagram_disconnect,
 	.ioctl		   = rawv6_ioctl,
 	.init		   = rawv6_init_sk,
 	.setsockopt	   = rawv6_setsockopt,
diff --git a/net/l2tp/l2tp_ip6.c b/net/l2tp/l2tp_ip6.c
index bdaae1b64d25..36f79b098113 100644
--- a/net/l2tp/l2tp_ip6.c
+++ b/net/l2tp/l2tp_ip6.c
@@ -441,7 +441,7 @@ static int l2tp_ip6_disconnect(struct sock *sk, int flags)
 	if (sock_flag(sk, SOCK_ZAPPED))
 		return 0;
 
-	return __udp_disconnect(sk, flags);
+	return ip6_datagram_disconnect(sk, flags);
 }
 
 static int l2tp_ip6_getname(struct socket *sock, struct sockaddr *uaddr,
-- 
2.43.0

