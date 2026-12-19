Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721936;
	b=UrhwAwyC9HS+Q0sDyBmzV+AuZBfZx3fYX12dwGKpJxygOH+Snues3aZPMleU2dA4wWoy
	 qLCIdykkMjkupQYBN4vqOkR1OoyPAohbW4Uen0Bm8dfwWxzmBwtSfU/vWzLG1gxDaX6jz
	 Ux4pXHMN16chaA+3KClhqRA1bN6/U97/dpSV6rgYBgdP69wMLURDxNhPiX48NJriIDP6h
	 Mlkcp6KzIPGqNIMSdlYrG4hD6TCeQMsThQoEjIUwgswLxaB6Z10KScwJBL0WINwf3TTS/
	 4jvYmGzIjXVDypBRLB3Ei3tWKHu7+7USjgUHn0JjzXFy+g5cTmYP/5nTuL9U2zTZGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721936;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IptcmKqCwWr0I8RKDSvcCmSpS5NeFCQnKMkA2Ypy5kE=;
	b=XsuCeap1HjXMs9d+QLazn9sJa91i2+Ew1qdyXkFSpydocS/qmLKJToPq05X9ogpgX9Ji
	 woLWncrrXGxp9I4bbwl+OKdTyJ3BP5gBX/wZTIjd/HnxKodV6F56hnz2Isevl9MFhZAhq
	 oeBj/pYobEhQqzSPzdk0vD2QyhNiljl5PKoWrYWs6426JTjDq7nNNB6iCHCp12WORAoSy
	 /era4gHBkuauQVwIS/B2m94wdc3h3xOXWP/0EJ8BBoIgSMHz3w0NmihUE/TTaCagh2WBi
	 y5QDbyd14CTCBFOzx6erI21Q25QHoaX60N7ibsKFC5m6dFgzHuKiQWVtwysTvJ2B3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqyJ64lK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41D3606A32F;
	Sat, 19 Dec 2026 23:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqyJ64lK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B131F000D9;
	Sat, 19 Dec 2026 23:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721936;
	bh=IptcmKqCwWr0I8RKDSvcCmSpS5NeFCQnKMkA2Ypy5kE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cqyJ64lK2y8YlGtnvCLD9Ap+ovhP4VwB/ahNI97q137srR7+7yQz/sDUNHFJeDzLv
	 n30PgVhtNwL0db6vpb9o/id4xmUHpZ5FABU43FM7cmxLjFA/lRVsv1L4tp7ydo3JbJ
	 q1YvjIoG92Jq8wLoyBcsVXqydPxxpKDy/Qfg2FPbuUij+ayr5HMHNHG+XgVGVODsRq
	 qwininMWm+NCRw++6ZrRJNXfF+ZGbPL9/1MpdfSnHN2AAEilMEuBMoLTQ0o1WnTLI5
	 X0eFLkw/oRWZgrWTf9XLRXs3MP0Ju9SLBE3OglaAZANgopwVnx6DzAQcB1Yp2pryf0
	 UYrgnYBohSwew==
Date: Sat, 19 Dec 2026 15:12:15 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Cc: vjardin@free.fr, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Donald Hunter <donald.hunter@gmail.com>, Nicolas
 Dichtel <nicolas.dichtel@6wind.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?B?QXNiasO4cm4=?= Sloth =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn
 <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <20261219151215.0591f141@kernel.org>
In-Reply-To: <20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
	<20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 10:00:31 +0100 Vincent Jardin via B4 Relay wrote:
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
> 
> Example:
>   ip link add lisp101 type lisp id 101 local 192.0.2.1
>   ip link set lisp101 master site up
>   ip -6 nexthop add id 1 encap ip dst 198.51.100.1 dev lisp101
>   ip route add 10.2.0.0/24 vrf site nhid 1
>   ip -6 route add 2001:db8:2::/48 vrf site nhid 1
> 
> The kernel has no map-cache and it does not resolve anything: it holds
> no state that the packets of a host create. The routes and the nexthops
> come from a control plane, in user space, as those of any other routing
> protocol. A packet without RLOC ends up dropped.

It'd be great to get a review here from someone with routing know-how.
Perhaps FRR people since you mentioned FRR in the cover letter?

Is there interest in deploying LISP on Linux?

> A remote site is a nexthop, shared by its EID prefixes.
> 
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> ---
>  MAINTAINERS                  |    6 +
>  drivers/net/Kconfig          |   19 +
>  drivers/net/Makefile         |    1 +
>  drivers/net/lisp.c           | 1141 ++++++++++++++++++++++++++++++++++++++++++
>  include/uapi/linux/if_link.h |   12 +
>  5 files changed, 1179 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0675dbf094ac..2f3f48cacded 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15505,6 +15505,12 @@ F:	Documentation/misc-devices/lis3lv02d.rst
>  F:	drivers/misc/lis3lv02d/
>  F:	drivers/platform/x86/hp/hp_accel.c
>  
> +LISP DATA PLANE DRIVER
> +M:	Vincent Jardin <vjardin@free.fr>
> +L:	netdev@vger.kernel.org
> +S:	Maintained
> +F:	drivers/net/lisp.c

All the files you create are yours. At a glance you missed
selftests and docs.

> +static int lisp_open(struct net_device *dev)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct lisp_sock *ls = NULL, *new = NULL;
> +	struct lisp_sock *iter;
> +	struct lisp_net *ln;
> +	int ifindex;
> +	int err;
> +
> +	ifindex = lisp_l3mdev(lisp);
> +
> +	if (!poll_state_synchronize_rcu(lisp->rcu_state))
> +		synchronize_net();

You(r LLM) seem to be using advance RCU APIs for no good reason.
Please don't over-engineer (or explain why you needs this and no
other tunnel does).

> +	lisp->key.l3mdev = ifindex;
> +
-- 
pw-bot: cr
