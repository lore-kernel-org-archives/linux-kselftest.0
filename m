Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240627;
	b=N4VedRROirqB08IFhX3WOAVtCcRu/LRhIEYLXnBWAmIm5tEdyd3OqoDM2/bjF89xyT/X
	 gFhuuxQusRkfQKOOu3I8x4BaSHGBcYX7/6dJ77nVFTXNdnwcefVFgBsLqZhpYGviCoJhj
	 vSBnAKVbYMtVe8gWIIH2GXS0/PSH7s3HIjOyFRznigcEewz/iv7qtVxU997hQL6FSh3Ce
	 PYFxpXBRLZ9FfdkFfHagS3xOUTsi6xcmBIuCGpHCFcskdg77GWqvyFUmxsoOdL2wWXXUM
	 dIzKcTfR3MXmHbtGPBmLQmPE+i2PLVDBqJQbAf4KXF1R0+mH7OHdNTXR3Ql9fIH6lsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240627;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5kKew07Ljx3LXV8Dbw5PnGc/90LrDJiCB5P136kuWJU=;
	b=wUdUgxAVa4e2Jj3H8E/ZyKxvMeBt3JYQkLJkOBuJAiNQXXBdBbW2ahVO0WJMQh430cbn
	 sSAB7FVLQOVY4o8XCHPd3q+UDIb9eMLj5hEcjGRBcQjnSsZla4COY1XjyUd/F1v7fvzOc
	 sBKqzayuhTpFIgup1zbHizr3dKzE/UiqYxDJvfEIKIxlQtU55Cpf7oq46OxbFgEAo/sew
	 M2TlKTuywp95zZXndaqqmYAkBFKhi0wJauPu8moe5Bqe0dl+bmy0qLrsBkH4QUeSvc+nr
	 LXPvzip96aC6UE535291m7Phoh3MzPwm6L5zPPLXYuUPXCx+hee+Z5SOxMbX+gvA/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1JomYAB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD50606A327;
	Mon, 14 Dec 2026 09:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1JomYAB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24541F01565;
	Mon, 14 Dec 2026 09:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240627;
	bh=5kKew07Ljx3LXV8Dbw5PnGc/90LrDJiCB5P136kuWJU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=D1JomYABt5QA+mWae0OfyBIEwOLt4n11Tgyq/pL3KwqtoSUD8lhkJpvaQfFpVW/sW
	 uA6/oo6rA3NDBehBfn+jgUg4ST0IfZDOQXcr230xwjT9HAGjKRuU3xyuZHqoE/kmTp
	 MozRVqERneTsA9mdWc/sU5AhwHDsU1R/UyvulUkU2vhm0Fl5+pU1NX3E7N1+8dd71M
	 I1Or5FI7je14S509XQLc06d3MYsfQvgunTvbFwisV2w+2DZM07Gp5J474RW+qzvNvn
	 FqqNy7lrV/4QCeEyIhyAV5BSKqqrjsnnxsaS60keY+i847Ya11bhAGE/yY8PcaguX+
	 W00HsmVsA7REw==
Message-ID: <143bfaf2-67ce-4020-9d7f-518f3f90157d@kernel.org>
Date: Mon, 14 Dec 2026 10:30:18 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v5 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Content-Language: fr
To: Vincent Jardin <vjardin@free.fr>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261213-for-upstream-lisp-v1-v5-0-901b187a1d18@free.fr>
 <20261213-for-upstream-lisp-v1-v5-1-901b187a1d18@free.fr>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261213-for-upstream-lisp-v1-v5-1-901b187a1d18@free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Vincent,

On 13/12/2026 15:46, Vincent Jardin via B4 Relay wrote:
> From: Vincent Jardin <vjardin@free.fr>
> 
> LISP (RFC 9300) carries the packets sent to an endpoint identifier
> (EID) over UDP, to a routing locator (RLOC) of the site of that EID.
> An EID prefix and its RLOCs are a mapping, which the LISP control
> plane (RFC 9301) provides.
> 
> The data plane of a LISP router (xTR) is a tunnel device. It sends
> IPv4 and IPv6 packets with a LISP header over UDP (port 4341).
> 
> A mapping is a route. The kernel takes the RLOC of a packet from its
> tunnel metadata, which the lightweight tunnel encapsulation of the
> route or of its nexthop provides:
>   "encap ip" for an IPv4 RLOC
>   "encap ip6" for an IPv6 one
> whatever the family of the EID prefix.

(...)

> diff --git a/drivers/net/lisp.c b/drivers/net/lisp.c
> new file mode 100644
> index 000000000000..9c8bed56ab2c
> --- /dev/null
> +++ b/drivers/net/lisp.c
> @@ -0,0 +1,1138 @@

(...)

> +static int lisp_open(struct net_device *dev)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct lisp_sock *ls, *new = NULL;
> +	struct lisp_net *ln;
> +	bool found = false;
> +	int ifindex;
> +	int err;
> +
> +	ifindex = lisp_l3mdev(lisp);
> +
> +	if (lisp->key.l3mdev != ifindex) {
> +		if (!poll_state_synchronize_rcu(lisp->rcu_state))
> +			synchronize_net();
> +		lisp->key.l3mdev = ifindex;
> +	}
> +
> +	ln = net_generic(lisp->net, lisp_net_id);
> +	mutex_lock(&ln->lock);
> +
> +	list_for_each_entry(ls, &ln->sock_list, list) {
> +		if (ls->l3mdev == ifindex) {
> +			found = true;
> +			break;
> +		}
> +	}
> +
> +	if (!found) {
> +		new = lisp_sock_create(lisp->net, ifindex);
> +		if (IS_ERR(new)) {
> +			err = PTR_ERR(new);
> +			new = NULL;
> +			goto unlock;
> +		}
> +		ls = new;
> +	}
> +
> +	err = lisp_sock_add(ls, lisp);

It looks like coccicheck is complaining about this line:

  drivers/net/lisp.c:429:21-23: ERROR: invalid reference to the index variable of the iterator on line 412

https://netdev-ctrl.bots.linux.dev/build/cocci/results/953809/stderr

pw-bot: cr

(Maybe "found" should be a "struct lisp_sock *"?)

Cheers,
Matt
