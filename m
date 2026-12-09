Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791333;
	b=Qs2LdSGAb++gvnwL2aSmSEcb5Ip4K7plea/lrsf86FICveHzsympyEqxTW7vV3xR2foh
	 dl6d2dLFczj2MUXZns55zY73c515Vj5FNrt7SZxcUKMkJRlBfXguul4WWmHGsns5g+wlk
	 Aqr1+aRWYsL9xkg3wj/0w45RElv4vHGI2/gENuJWnZTybQqXYN6bMFikIOSDzuMKW1zKy
	 mEGCVZGzK4YPFW1KJ3uyt9E/sA2cwOPq9wAW57Sjsb8PNlH+VBIGjJmOzEFGHJ+0AhQjQ
	 Qw+CntbddOB7cPxL5AAhzHwC080LimsdORpYVQVPt18+gg3PWJKFg8YyzCWxde2G1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=++a9pZa5GEsSk4LWmBt0oYR88adlenkymJOUBN0EMEs=;
	b=pPgy5b9OVt3IqHFAZmu7PpJQxG83zze9DBwlP6I5u/rauw2zXTUkmYPRDBPQohSNfVgU
	 eHOOCZHdz9Pe4gmtaWPCucqiPME/khaWW7Ojho/A4QA2bqEaYX6HD1mcQHi5Sh2+jcDtg
	 gB5IWl0K56utJYdrlVdpo3jJBzsE1UXtKzlcsd8ddMvz0iq9iENabG2llsFlJBYd0RkvP
	 ao9ICtUn22TqPm2XL/IP/kcF2Y8ZEeEO/ziowjwye01w+XyK+J5bxvtH0gQS5hOydo7gf
	 LvFDpTD92B/HjKCw/fMkThxynU83kR//vlKGxXCAiTd7LbRo6AIGbttoJW/MRvPyZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XHlUXzs8;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27C606A320
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 04:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C27C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XHlUXzs8
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso669116a91.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 20:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791332; x=1797396132; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++a9pZa5GEsSk4LWmBt0oYR88adlenkymJOUBN0EMEs=;
        b=XHlUXzs8yh9RtHkIR4Q9XKiUmuyDkt3YLlWSbiYdvHkZ9K2nb/iy+DSPuDteNrAcvb
         jWWbJmallTr9IG98hAID3V/LLf5aCNEsw78JNyA1EpY1vekFT39i5cG8yx3kZkMLwlZS
         UCmKCfU62ovLpiF5TvIH366ECB7naD48hH7HFYGGla6zWK6ayhK6Tqi3Hu8aadxMbDc0
         Pery16Ms2cG2BpmoUffsvhd3khVlQJXDTddf015AAAfblDZ84zUYjGqtESTa7zYScYZe
         NdLfmckrUTPE6wx8BrOhBOE8JYUT3OJYeBxy6ciu6x0Z9LKeErcMxMQpBnOwK/ktGliF
         n0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791332; x=1797396132;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++a9pZa5GEsSk4LWmBt0oYR88adlenkymJOUBN0EMEs=;
        b=LQYka0gN0OVh01j3jxxjGsqF55PuVqiB6DfnEGlIHxg430aWD2OTxHviazOCRuCggV
         b0n4V6fuBRA6mYFNooueO/CoL4ywCCSb9YVTF+Z2myleTZj/P+MtSSNmQ0OKeiDMKiRe
         4nLGMHwhbs5b0Tc6KOi3PR67bvENvnj7C1voe7CygrDmglin3PYir38K92Owju6ejrmu
         4sot5DodfpS7660LcJXiwYCMqXZAaWc0gfmNikd1zFY5opV1Bt7HJyHtSXdrhvk5OXyM
         axg7/1byhsfmlDWB4Fz7AYlvxKOR7HIN4yCpw9Yea2Ldfev0eD8QvZsVFTjeGqY1Z3dy
         U72Q==
X-Forwarded-Encrypted: i=1; AL+hErGYEULgt9VLMFyxiAPs2/o4j5gWq3+Q9w49PPPdDpr0UpVyHH9DvA/N2FMQRO2kfLU9UccOR8OdEMwqHNuDlis=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Y7vzuuBFGB8UOelAE7vA4NOY4ErUBXAbMFsRRLDrccDeszm4
	Go/pOBwyHEDTjh8lA93eq3HGtdKsV+yrcgtZo8Us6wy7gguI/K7zlxaMqpGt1/fG8jhsJ1Ux9Kq
	l5Z133w==
X-Received: from pjbph3.prod.google.com ([2002:a17:90b:3bc3:b0:3b3:c164:f1d8])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:d00f:b0:3a8:c0cd:57fb
 with SMTP id 98e67ed59e1d1-3b86f3c207amr1984004a91.42.1796791331810; Tue, 08
 Dec 2026 20:42:11 -0800 (PST)
Date: Wed, 9 Dec 2026 13:42:11 +0900
In-Reply-To: <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai> <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
Message-ID: <axjS0mZGabl_AzvD@google.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Kalash Nainwal <kalash@nexthop.ai>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> compute_score() scores a listener bound to a device higher than an
> unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() return
> the SO_REUSEPORT pick of the first socket that beats the current best

This has been raised multiple times, and I have local
patches to address this and related issues more cleanly,
so let me post that.

---
pw-bot: rejected


> score. An unbound and a device-bound listener are never in the same
> reuseport group, so when the unbound one is first in the bucket it
> takes the connections the device-bound one should get. AF_INET
> reuseport listeners are added at the head of the bucket and AF_INET6
> ones at the tail, so the result also differs between IPv4 and IPv6.
> 
> This affects connections that arrive in a VRF with tcp_l3mdev_accept=1,
> for example when only the VRF-bound listener has TCP-MD5 keys, and
> connections that arrive on a device that a listener is bound to with
> SO_BINDTODEVICE.
> 
> Prefer a matching device-bound socket over an unbound one whatever
> their scores, and use the score only between sockets of the same kind.
> After a pick from an unbound reuseport group, keep scanning the bucket
> for a device-bound socket instead of returning the pick.
> 
> To keep the fast reuseport return for everyone else, count the
> device-bound listeners in each listening bucket, and only keep
> scanning when the count is not zero. The count is updated under the
> bucket lock when a listener is hashed or unhashed, and when
> SO_BINDTODEVICE changes the device of a hashed listener. This follows
> commit acdcecc61285 ("udp: correct reuseport selection with connected
> sockets"), which falls back to scoring only for reuseport groups that
> have connected sockets.
> 
> Update Documentation/networking/vrf.rst, which described the listener
> choice for VRF traffic as unspecified.
> 
> Signed-off-by: Kalash Nainwal <kalash@nexthop.ai>
> ---
>  Documentation/networking/vrf.rst | 24 +++++++++++------------
>  include/net/inet_hashtables.h    |  3 +++
>  net/core/sock.c                  |  5 +++++
>  net/ipv4/inet_hashtables.c       | 42 +++++++++++++++++++++++++++++++++++++---
>  net/ipv6/inet6_hashtables.c      | 21 +++++++++++++++++---
>  5 files changed, 77 insertions(+), 18 deletions(-)
> 
> diff --git a/Documentation/networking/vrf.rst b/Documentation/networking/vrf.rst
> index 0a9a6f968cb9..e49ce85c235e 100644
> --- a/Documentation/networking/vrf.rst
> +++ b/Documentation/networking/vrf.rst
> @@ -144,18 +144,18 @@ default VRF are only handled by a socket not bound to any VRF::
>  netfilter rules on the VRF device can be used to limit access to services
>  running in the default VRF context as well.
>  
> -Using VRF-aware applications (applications which simultaneously create sockets
> -outside and inside VRFs) in conjunction with ``net.ipv4.tcp_l3mdev_accept=1``
> -is possible but may lead to problems in some situations. With that sysctl
> -value, it is unspecified which listening socket will be selected to handle
> -connections for VRF traffic; ie. either a socket bound to the VRF or an unbound
> -socket may be used to accept new connections from a VRF. This somewhat
> -unexpected behavior can lead to problems if sockets are configured with extra
> -options (ex. TCP MD5 keys) with the expectation that VRF traffic will
> -exclusively be handled by sockets bound to VRFs, as would be the case with
> -``net.ipv4.tcp_l3mdev_accept=0``. Finally and as a reminder, regardless of
> -which listening socket is selected, established sockets will be created in the
> -VRF based on the ingress interface, as documented earlier.
> +VRF-aware applications (applications which simultaneously create sockets
> +outside and inside VRFs) can be used in conjunction with
> +``net.ipv4.tcp_l3mdev_accept=1``. With that sysctl value, both a listening
> +socket bound to the VRF and an unbound one match connections from the VRF.
> +Among listening sockets bound to the same local address, the one bound to the
> +VRF (or to the ingress device) is selected, also when the sockets use
> +SO_REUSEPORT; the unbound socket only accepts connections from VRFs that have
> +no listening socket of their own. A listening socket bound to a specific local
> +address is still selected before one bound to the wildcard address, whether or
> +not it is bound to a device. Finally and as a reminder, regardless of which
> +listening socket is selected, established sockets will be created in the VRF
> +based on the ingress interface, as documented earlier.
>  
>  --------------------------------------------------------------------------------
>  
> diff --git a/include/net/inet_hashtables.h b/include/net/inet_hashtables.h
> index 44b7e39a1245..4638bf292942 100644
> --- a/include/net/inet_hashtables.h
> +++ b/include/net/inet_hashtables.h
> @@ -140,6 +140,8 @@ struct inet_bind_hashbucket {
>  #define LISTENING_NULLS_BASE (1U << 29)
>  struct inet_listen_hashbucket {
>  	spinlock_t		lock;
> +	/* Number of listeners in nulls_head bound to a device */
> +	unsigned int		bound;
>  	struct hlist_nulls_head	nulls_head;
>  };
>  
> @@ -308,6 +310,7 @@ bool inet_ehash_nolisten(struct sock *sk, struct sock *osk,
>  			 bool *found_dup_sk);
>  int inet_hash(struct sock *sk);
>  void inet_unhash(struct sock *sk);
> +void inet_listen_bound_change(struct sock *sk, int delta);
>  
>  struct sock *__inet_lookup_listener(const struct net *net,
>  				    struct sk_buff *skb, int doff,
> diff --git a/net/core/sock.c b/net/core/sock.c
> index aa2fc17b78ef..9ec8a9727be6 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -644,6 +644,11 @@ static int sock_bindtoindex_locked(struct sock *sk, int ifindex)
>  	if (ifindex < 0)
>  		return -EINVAL;
>  
> +	/* Keep the count of device-bound TCP listeners up to date */
> +	if (IS_ENABLED(CONFIG_INET) && sk_is_tcp(sk) &&
> +	    !sk->sk_bound_dev_if != !ifindex)
> +		inet_listen_bound_change(sk, ifindex ? 1 : -1);
> +
>  	/* Paired with all READ_ONCE() done locklessly. */
>  	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
>  
> diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> index 860145d810ed..86c58dcc16ea 100644
> --- a/net/ipv4/inet_hashtables.c
> +++ b/net/ipv4/inet_hashtables.c
> @@ -421,18 +421,33 @@ static struct sock *inet_lhash2_lookup(const struct net *net,
>  				const int dif, const int sdif)
>  {
>  	struct sock *sk, *result = NULL;
> +	bool result_bound = false, unbound_reuse = false;
>  	struct hlist_nulls_node *node;
>  	int score, hiscore = 0;
>  
>  	sk_nulls_for_each_rcu(sk, node, &ilb2->nulls_head) {
> +		bool bound = sk->sk_bound_dev_if;
> +
> +		/* A matching device-bound socket is always preferred over an
> +		 * unbound one.
> +		 */
> +		if (!bound && (result_bound || unbound_reuse))
> +			continue;
> +
>  		score = compute_score(sk, net, hnum, daddr, dif, sdif);
> -		if (score > hiscore) {
> +		if (score > hiscore || (score > 0 && bound && !result_bound)) {
>  			result = inet_lookup_reuseport(net, sk, skb, doff,
>  						       saddr, sport, daddr, hnum, inet_ehashfn);
> -			if (result)
> +			/* Without device-bound listeners in the bucket, the
> +			 * pick of the first matching reuseport group is final.
> +			 */
> +			if (result && (bound || !READ_ONCE(ilb2->bound)))
>  				return result;
>  
> -			result = sk;
> +			unbound_reuse = !!result;
> +			if (!result)
> +				result = sk;
> +			result_bound = bound;
>  			hiscore = score;
>  		}
>  	}
> @@ -818,6 +833,8 @@ int inet_hash(struct sock *sk)
>  			goto unlock;
>  	}
>  	sock_set_flag(sk, SOCK_RCU_FREE);
> +	if (sk->sk_bound_dev_if)
> +		WRITE_ONCE(ilb2->bound, ilb2->bound + 1);
>  	if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
>  		sk->sk_family == AF_INET6)
>  		__sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> @@ -853,6 +870,8 @@ void inet_unhash(struct sock *sk)
>  			reuseport_stop_listen_sock(sk);
>  
>  		__sk_nulls_del_node_init_rcu(sk);
> +		if (sk->sk_bound_dev_if)
> +			WRITE_ONCE(ilb2->bound, ilb2->bound - 1);
>  		sock_prot_inuse_add(sock_net(sk), sk->sk_prot, -1);
>  		spin_unlock(&ilb2->lock);
>  	} else {
> @@ -865,6 +884,22 @@ void inet_unhash(struct sock *sk)
>  	}
>  }
>  
> +/* A listener changed between unbound and device-bound: update the count
> + * of device-bound listeners in its bucket.
> + */
> +void inet_listen_bound_change(struct sock *sk, int delta)
> +{
> +	struct inet_listen_hashbucket *ilb2;
> +
> +	if (sk->sk_state != TCP_LISTEN || sk_unhashed(sk))
> +		return;
> +
> +	ilb2 = inet_lhash2_bucket_sk(tcp_get_hashinfo(sk), sk);
> +	spin_lock(&ilb2->lock);
> +	WRITE_ONCE(ilb2->bound, ilb2->bound + delta);
> +	spin_unlock(&ilb2->lock);
> +}
> +
>  static bool inet_bind2_bucket_match(const struct inet_bind2_bucket *tb,
>  				    const struct net *net, unsigned short port,
>  				    int l3mdev, const struct sock *sk)
> @@ -1305,6 +1340,7 @@ void __init inet_hashinfo2_init(struct inet_hashinfo *h, const char *name,
>  
>  	for (i = 0; i <= h->lhash2_mask; i++) {
>  		spin_lock_init(&h->lhash2[i].lock);
> +		h->lhash2[i].bound = 0;
>  		INIT_HLIST_NULLS_HEAD(&h->lhash2[i].nulls_head,
>  				      i + LISTENING_NULLS_BASE);
>  	}
> diff --git a/net/ipv6/inet6_hashtables.c b/net/ipv6/inet6_hashtables.c
> index 1eea584d80df..ecebac66ba0c 100644
> --- a/net/ipv6/inet6_hashtables.c
> +++ b/net/ipv6/inet6_hashtables.c
> @@ -192,18 +192,33 @@ static struct sock *inet6_lhash2_lookup(const struct net *net,
>  		const unsigned short hnum, const int dif, const int sdif)
>  {
>  	struct sock *sk, *result = NULL;
> +	bool result_bound = false, unbound_reuse = false;
>  	struct hlist_nulls_node *node;
>  	int score, hiscore = 0;
>  
>  	sk_nulls_for_each_rcu(sk, node, &ilb2->nulls_head) {
> +		bool bound = sk->sk_bound_dev_if;
> +
> +		/* A matching device-bound socket is always preferred over an
> +		 * unbound one.
> +		 */
> +		if (!bound && (result_bound || unbound_reuse))
> +			continue;
> +
>  		score = compute_score(sk, net, hnum, daddr, dif, sdif);
> -		if (score > hiscore) {
> +		if (score > hiscore || (score > 0 && bound && !result_bound)) {
>  			result = inet6_lookup_reuseport(net, sk, skb, doff,
>  							saddr, sport, daddr, hnum, inet6_ehashfn);
> -			if (result)
> +			/* Without device-bound listeners in the bucket, the
> +			 * pick of the first matching reuseport group is final.
> +			 */
> +			if (result && (bound || !READ_ONCE(ilb2->bound)))
>  				return result;
>  
> -			result = sk;
> +			unbound_reuse = !!result;
> +			if (!result)
> +				result = sk;
> +			result_bound = bound;
>  			hiscore = score;
>  		}
>  	}
> 
> -- 
> 2.43.0
> 
