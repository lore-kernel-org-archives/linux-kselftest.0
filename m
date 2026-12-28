Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425604;
	b=S2RJ8UpUaQT2DTYdXgigqJGl6mhaK/fZi+2K/pgXZ9IZ4pH7MCRg+vzMfkmcASvgNUAb
	 Ls9STRYxlXDJW3qEGFbSm+GsoG94HIcZXhExSG6BwWzOHwAgHtC1XXW1V2yYb6j54hBsU
	 K9NiIdAMzPlDNDL086b85KdujIon4TlIwIB1ExIwKQbb3DvMPl9hwgGKSF6Om9sVCfzdu
	 jf5xZhQtyeLm2jd1kT5U/j0ycDsqQGIkst2+ODBQoD+3E79uDuljy5aDrzYK2967G/ogg
	 DbO8k1RYc/O2kWh2Nfxe9vE/+adB5688uQGdz+LAbqkQ+Rim3pRopnHDeGHnU8c/CSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425604;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KpMsMd1M3dIEZx/22CvoA9klEmtdyKTmZJvbNDz/3Uk=;
	b=qOFQztPVrwBoI2Rv3JD63XhD0lmt98OvatZpQLytVL444consJpwZPr33tzWC+YIChL9
	 2yKIXsEHOuDekPZbpwdtUKmJ3wJ7mdYtwMWFhF3WrszTmLHJ0XnFjfy6uAxoYBm/WFYHI
	 9SluoAxgap8DlciX43yPsWr+lXvrwEusgtIksTuPR6V3mWvtk4yfyyRBQMamo6RUnWPFf
	 k+qRD9SXZUrOGdeU3bv+y6YvJFUFIo+zH/BDT0Xyo4I2CvJVaDRPW2u+jY3ZGoJ/cuGXx
	 29CzRcTewVXStQIURsFVcTzcakDLcaBe27PbSObU02FOjxL7Hhx1LbFrB59yyiPzsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PV755OND;
	arc=none smtp.remote-ip=91.218.175.197
Received: from out-197.mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C773606A682
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 02:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C773606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PV755OND
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=76kmeIx53lMwU6wKFJniBuupcpZ5rekFC1/7kPntc+s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425601; v=1; x=1799030401;
 b=PV755ONDEHUTFwzhoT4iHzXTJ0R1MlcyRBm+XDibpulk26MlAB5kuudxDQ6lE8vRWLPbi7Zd
 G2mgI2OohZNg87jgXq8Am/M5AWditOTUogz8QahJfW9TlIGpWEjwpMF16YpNjjF0SYtm8/yxgEW
 AEEgKatAqKggpPuKdylLrBJg=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id df4f545a8b7b54b5;
	Mon, 28 Dec 2026 02:40:01 +0000
X-Mizu-Trace-ID: df4f545a8b7b54b5
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 10:39:46 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, "David S.Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] ipv6: ping: validate flowlabel ownership
Message-ID: <azHL8nxbfdbT2Yju@fedora>
References: <1797976411.203628.10527506025691342066-1@proton.me>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797976411.203628.10527506025691342066-1@proton.me>

On Tue, Dec 22, 2026 at 09:53:40PM +0000, Lee Keon-Hyeong wrote:
> Unlike UDPv6, ping_v6_sendmsg() does not validate flowlabels supplied
> through sin6_flowinfo in the sendmsg sockaddr or an IPV6_FLOWINFO cmsg.
> A ping socket can therefore transmit packets carrying a flowlabel
> allocated exclusively to another socket.
> 
> Validate flowlabels supplied through the sendmsg sockaddr or ancillary
> data with fl6_sock_lookup() after ip6_datagram_send_ctl(), returning
> -EINVAL on lookup errors. Leave connected sends without a sockaddr or
> ancillary data unchanged, relying on the connect-time validation in
> ip6_datagram_dst_update(), as UDPv6 does.
> 
> Keep the flowlabel reference for the duration of the send path and
> release it on both the normal and error paths. Dropping the reference
> before the payload copy completes allows ip6_fl_gc() to free the label
> and another socket to allocate it with IPV6_FL_S_EXCL while the send is
> blocked.
> 
> Narrow the stale comment above ipc6.opt = NULL to txoptions, since flow
> information from the cmsg is applied through ip6_make_flowinfo().
> 
> Found during an LLM-assisted code review. Reproduced on v7.4-rc7
> and net/main (a229aea7c95a) with one socket owning an exclusive
> flowlabel and a separate ping socket sending with both IPV6_FLOWINFO
> and sin6_flowinfo.
> 
> On the unpatched kernels, AF_PACKET captured ICMPv6 echo requests
> carrying the unowned flowlabel. UDPv6 rejected both sends with EINVAL.
> 
> With the fix applied, both ping sends failed with EINVAL. Sends
> without an explicit flowlabel and plain connected sends succeeded.
> The regression tests in the following patch also passed.
> 
> Fixes: e6652a8ef3e6 ("net: ping6: Fix ping -6 with interface name")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
> Changes in v2:
> - Keep the flowlabel reference for the duration of the send path and
>   release it on the normal and error paths.
> - Limit the ownership check to sockaddr/cmsg paths so connected sends
>   without a message-supplied flowlabel keep UDPv6 behavior.
> - Narrow the stale comment about flowinfo to txoptions.
> - Rebase onto net/main (a229aea7c95a).
> 
> v1: https://lore.kernel.org/netdev/179752922044.186053.14700198201617141523@proton.me/
> 
>  net/ipv6/ping.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
> index 6e90d0bf9..44d07bc10 100644
> --- a/net/ipv6/ping.c
> +++ b/net/ipv6/ping.c
> @@ -72,6 +72,7 @@ static int ping_v6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  	struct rt6_info *rt;
>  	struct pingfakehdr pfh;
>  	struct ipcm6_cookie ipc6;
> +	struct ip6_flowlabel *flowlabel = NULL;
>  
>  	err = ping_common_sendmsg(AF_INET6, msg, len, &user_icmph,
>  				  sizeof(user_icmph));
> @@ -131,12 +132,19 @@ static int ping_v6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  		if (err < 0)
>  			return err;
>  
> -		/* Changes to txoptions and flow info are not implemented, yet.
> +		/* Changes to txoptions are not implemented, yet.
>  		 * Drop the options.
>  		 */
>  		ipc6.opt = NULL;
>  	}
>  
> +	if ((msg->msg_name || msg->msg_controllen) &&
> +	    (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
> +		flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
> +		if (IS_ERR(flowlabel))
> +			return -EINVAL;
> +	}
> +
>  	fl6.flowi6_proto = IPPROTO_ICMPV6;
>  	fl6.saddr = np->saddr;
>  	fl6.daddr = *daddr;
> @@ -149,8 +157,10 @@ static int ping_v6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  	fl6.flowlabel = ip6_make_flowinfo(ipc6.tclass, fl6.flowlabel);
>  
>  	dst = ip6_sk_dst_lookup_flow(sk, &fl6, daddr, false);
> -	if (IS_ERR(dst))
> -		return PTR_ERR(dst);
> +	if (IS_ERR(dst)) {
> +		err = PTR_ERR(dst);
> +		goto out;
> +	}
>  	rt = dst_rt6_info(dst);
>  
>  	if (!fl6.flowi6_oif && ipv6_addr_is_multicast(&fl6.daddr))
> @@ -187,6 +197,8 @@ static int ping_v6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  
>  	dst_release(dst);
>  
> +out:
> +	fl6_sock_release(flowlabel);
>  	if (err)
>  		return err;
>  
> 
> base-commit: a229aea7c95a285039e8eac09ef748077a67a9d0
> -- 
> 2.56.1
> 
> 
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
