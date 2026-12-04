Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425834;
	b=A+J5sdyJARanno3y9xz5Nevs8iOxcRpzt4ipgaL5B+e589FPcRGVdCR/3CWjnsSAWDCv
	 SftejF5bTyq7gKjYvpu8lnbXfMDzmghos3AGo89j+yZU0R26hN4N6oO0JoyeOE4dvScnO
	 QitcE8wR94PNVjV5EXd+XQGFT0lKxihVjz0XxmtPqbvgNStPyuPOqosbiYdLYU3zPW+d8
	 SbjBzh76owYrAGfvQtDelXHxDrbZ/OinXNV5UCg0Qnu+VQBL6gmFlaT5vUWaIEObtM+Iz
	 jortllShy+xzr3NNo8RNkxQA+3sOwTwsmyj5+oHBK+56/GlaEaNBtB3+LOHA6QsaVfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JZfj855Kby4v9Kvv8frLY7Cm/Wi8yBXY6c5yGYaT1RU=;
	b=FByQXEZO7/50Ftx1T+jW3WmUpgq0FbEd3zsAcp1ynbhrRl2zPSxXaAh+N6w+rFkY3h9f
	 Q4uebutJqKm2215Uh3b1DHcQtuXgLW345NmSv8Q2/DGp334oZMjgLQedpHj3PDaUpf4r0
	 aVMMUPA0E0o4tbCldYlxotuqkMjFHkABiCq/uQj3SRl4t5oGpyayJL9KkPgMu4ez9dp+o
	 PNh/07S6CPrIatgHpmChJQa8TwdImKdeG6gqD1CbE2anIAmsKohW4z/V0o7v3YFXBTkZG
	 sU/o+MiA3xO63KKXz7vR+l6XSQCOsutZRJUhQl9sIAmTtdP0ITx5LCfasHciJzc0zEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p/dFKp4w";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24675606A685
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24675606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p/dFKp4w
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2046975eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425833; x=1797030633; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZfj855Kby4v9Kvv8frLY7Cm/Wi8yBXY6c5yGYaT1RU=;
        b=p/dFKp4wttVyQo2V3vCjjoVf+srLVT9YAx1emuHqn9JPzGAhQbCQuBGiPUlv0Sd9pn
         CB07r20gIttlged8p4uiEAS/ktto3wxtHry05Feaw0A+mKe9NC9uF7Jtv90SZLOXRiF+
         3lVVRt2jS4rOy6S0sV3HXv7ZMVuob8VmKs43x2a1WQwAHqCTMRRd6nk+ImumYk//tFBw
         otzWS4wM2YCUFNOz446MkvI7nRhtkSFzuWXEgcYgIQL9wq42Cpc9NzAsRvbSuFNCor/O
         RMgUwWeU90+7lPMqZBvSgNDpEPnOXeXcq3gu9tR9JYV50MFIVWv02xBg8lQJtGW43WN0
         WIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425833; x=1797030633;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZfj855Kby4v9Kvv8frLY7Cm/Wi8yBXY6c5yGYaT1RU=;
        b=Xy15VAZwoyYT6DOEASoeqcDcZStDWVO3kMaUKYE68hq6vfmf27yroe84KkZt2YfhlX
         l5CtEJwRd1ETgWFbK1Sv9ZqBluVskHU4O17R+1QF7JFQOigGhJMzX6Xhv2yxZLdwpKXn
         pBDcrD7yeX3ZTgSOk0lnw56xHsX7qfTlhxuxCnOKiYHxmaTTKbhKAu6Q/Xv3CDef6tji
         P6PCrrge/GS38ufUn2cRl8p+9li9z2fZ+z5ZZnWeb2uKann+G9BD+lnzvYf5odo1BD71
         75kBRGh6Vwnd8/H5ZqU4GDO5fpBRjL2F80wwxOYgJ/cGYLzwXjVgdzWbthORJYsqGHKK
         cWUA==
X-Forwarded-Encrypted: i=1; AL+hErGyIWM722USFfgrDWLfio+3Qs8jT8WOAFNoGqTQHXAx9Hct7mcPUkd9YNuw2d6M6akSjQurIGC5OAdvrw6FniI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+fNxZFyFp89CEeR1Mcm3TdLbxy/2+IkL3YV1I+coTXb4JE08F
	z4k18rsQVmZDnORYUghZYOWoxBnLoCOlF/DKcdoHmoFee0oJGU58Xlz9W8ajXAI+B27DIfi959b
	uJA0BjtgbN7Q0iR8lr44garpPNA==
X-Received: from dybih51.prod.google.com ([2002:a05:7301:30b3:b0:353:7f27:8a45])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:9c90:b0:376:b957:bfb with SMTP id 5a478bee46e88-3875218d7ecmr4864873eec.17.1796425832845;
 Fri, 04 Dec 2026 15:10:32 -0800 (PST)
Date: Fri,  4 Dec 2026 23:10:26 +0000
In-Reply-To: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204231030.3815575-3-almasrymina@google.com>
Subject: [PATCH net-next v5 2/6] net: devmem: fold net_devmem_lookup_dmabuf()
 into net_devmem_get_binding()
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"

net_devmem_lookup_dmabuf() has only one caller, net_devmem_get_binding(),
which currently enters two separate RCU read-side critical sections: one
inside net_devmem_lookup_dmabuf() to find the NET_DEVMEM_BINDING_LIVE
entry and acquire a reference, and a second in net_devmem_get_binding()
to verify dst_dev against binding->dev and binding->vdev.

Because the lookup and device checks are split across two RCU read-side
critical sections, waiting for synchronize_net() after clearing
NET_DEVMEM_BINDING_LIVE does not guarantee that in-flight
net_devmem_get_binding() callers have finished validating the binding
and returned.

Fold net_devmem_lookup_dmabuf() into net_devmem_get_binding() so the
entire lookup, validation, device check, and
net_devmem_dmabuf_binding_get() run inside a single rcu_read_lock()
section. The binding stays alive for the duration of the RCU read-side
critical section because net_devmem_unbind_dmabuf() calls
synchronize_net() after clearing NET_DEVMEM_BINDING_LIVE and before
percpu_ref_kill(). Deferring net_devmem_dmabuf_binding_get() until all
checks pass also eliminates the error-path reference put.

Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
 net/core/devmem.c | 38 ++++++++++++--------------------------
 net/core/devmem.h |  6 ------
 2 files changed, 12 insertions(+), 32 deletions(-)

diff --git a/net/core/devmem.c b/net/core/devmem.c
index 3714364b5d9a5..f00c1d8fcc2d2 100644
--- a/net/core/devmem.c
+++ b/net/core/devmem.c
@@ -211,7 +211,7 @@ void net_devmem_unbind_dmabuf(struct net_devmem_dmabuf_binding *binding)
 	xa_clear_mark(&net_devmem_dmabuf_bindings, binding->id,
 		      NET_DEVMEM_BINDING_LIVE);
 
-	/* Ensure no tx net_devmem_lookup_dmabuf() are in flight after the
+	/* Ensure no tx net_devmem_get_binding() are in flight after the
 	 * mark is cleared.
 	 */
 	synchronize_net();
@@ -519,23 +519,6 @@ net_devmem_bind_dmabuf(struct net_device *dev, void *vdev,
 	return ERR_PTR(err);
 }
 
-struct net_devmem_dmabuf_binding *net_devmem_lookup_dmabuf(u32 id)
-{
-	struct net_devmem_dmabuf_binding *binding;
-	unsigned long xa_idx = id;
-
-	rcu_read_lock();
-	binding = xa_find(&net_devmem_dmabuf_bindings, &xa_idx, id,
-			  NET_DEVMEM_BINDING_LIVE);
-	if (binding) {
-		if (!net_devmem_dmabuf_binding_get(binding))
-			binding = NULL;
-	}
-	rcu_read_unlock();
-
-	return binding;
-}
-
 void net_devmem_net_iov_inc_ref(struct net_iov *niov)
 {
 	net_devmem_dmabuf_binding_get(net_devmem_iov_binding(niov));
@@ -550,19 +533,21 @@ struct net_devmem_dmabuf_binding *net_devmem_get_binding(struct sock *sk,
 							 unsigned int dmabuf_id)
 {
 	struct net_devmem_dmabuf_binding *binding;
+	unsigned long xa_idx = dmabuf_id;
 	struct net_device *dst_dev;
 	struct dst_entry *dst;
-	int err = 0;
+	int err;
 
-	binding = net_devmem_lookup_dmabuf(dmabuf_id);
+	rcu_read_lock();
+	binding = xa_find(&net_devmem_dmabuf_bindings, &xa_idx, dmabuf_id,
+			  NET_DEVMEM_BINDING_LIVE);
 	if (!binding || !binding->tx_vec ||
 	    !net_eq(sock_net(sk), read_pnet(&binding->net)) ||
 	    !uid_eq(sk_uid(sk), binding->uid)) {
 		err = -EINVAL;
-		goto out_err;
+		goto out_unlock;
 	}
 
-	rcu_read_lock();
 	dst = __sk_dst_get(sk);
 	/* If dst is NULL (route expired), attempt to rebuild it. */
 	if (unlikely(!dst)) {
@@ -588,15 +573,16 @@ struct net_devmem_dmabuf_binding *net_devmem_get_binding(struct sock *sk,
 		goto out_unlock;
 	}
 
+	if (!net_devmem_dmabuf_binding_get(binding)) {
+		err = -EINVAL;
+		goto out_unlock;
+	}
+
 	rcu_read_unlock();
 	return binding;
 
 out_unlock:
 	rcu_read_unlock();
-out_err:
-	if (binding)
-		net_devmem_dmabuf_binding_put(binding);
-
 	return ERR_PTR(err);
 }
 
diff --git a/net/core/devmem.h b/net/core/devmem.h
index c4f476947dfaa..d3a5a482d99bf 100644
--- a/net/core/devmem.h
+++ b/net/core/devmem.h
@@ -98,7 +98,6 @@ net_devmem_bind_dmabuf(struct net_device *dev, void *vdev,
 		       struct netdev_nl_sock *priv,
 		       const struct sock *nl_sk,
 		       struct netlink_ext_ack *extack);
-struct net_devmem_dmabuf_binding *net_devmem_lookup_dmabuf(u32 id);
 struct net_device *
 net_devmem_lock_dev(struct net_devmem_dmabuf_binding *binding,
 		    netdevice_tracker *dev_tracker);
@@ -183,11 +182,6 @@ net_devmem_bind_dmabuf(struct net_device *dev, void *vdev,
 	return ERR_PTR(-EOPNOTSUPP);
 }
 
-static inline struct net_devmem_dmabuf_binding *net_devmem_lookup_dmabuf(u32 id)
-{
-	return NULL;
-}
-
 static inline struct net_device *
 net_devmem_lock_dev(struct net_devmem_dmabuf_binding *binding,
 		    netdevice_tracker *dev_tracker)
-- 
2.56.1.915.g69d5ec7298-goog

