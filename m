Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919468;
	b=synKi4kLvl3kfIuApPGIlAC3kUyPN/U4txYEylAYV1YBsB8UQCz2Wweq6PU0Wuvtcyvt
	 JUTQ/de4HhYk9kzmGPoqhsPrfSlD1yYafG1jMHdnmMQEpBFLp5ZcGBWZKgM6quWI7KRw4
	 y5rTKrFYJuf142MG8r+tVX0grJzxErw4aeor8sRiDXYgSqj+p5npSae6ubynIawSQIj6v
	 BjDHoBi+dROUVYDxj0ozfyZF4jo/r6nToB4QBcHgyhNz28wldoMYKgoMDdIEiWXlZP//5
	 MDKAyEn5w2R6NG1+SHi/fFIFVMXbohqP9iOoTmc2jTXDVxSFi+67fSa1v6tw4RUvbRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919468;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=on1kG8w29ep/62FZ0KTL5oEyeVWYFciO1/MF7B1ftmA=;
	b=qfzTpeNWprofBuWqLhRzc7kGP6AjcnueZjFBW7qUa4PIZr2jSSWI3jvhEeYGsbJr4FTi
	 lvwECgrWllmAJH5YvOrIjRyexzS+2HHeV86BjRlrbVstni0+RXAR3CvrTSyGaU4L83Zpf
	 /EspRWYgxa8QxreYsRqpDpr0q6wZwthsxTuAg3umlfnkai0JqcyW/H7MDiscOUCein1C/
	 Ny3M9D/2v8huYPZyIclezdt3zqnb69M6NibGo0fyp/UOKNxlkGJtqfx9gdfCIuakHXAFL
	 b3eNz2oOUo19TaUA9Py1dno0GCY7qX53rUSqoL2MizfywcFQkoIseN+ApxcwLMLkFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=Y8rzDa7t;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=I130oqhv;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0905D606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 16:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0905D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=Y8rzDa7t;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=I130oqhv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1796919461;
 bh=on1kG8w29ep/62FZ0KTL5oEyeVWYFciO1/MF7B1ftmA=;
 b=Y8rzDa7tRcqDnyOaqu2c64dgcNbXDg89mwpSGNOJUTon3uJl2tv49Q1mI0K2T+krg5pasazOv
 q5PEX8vyFw1ifiio+sU5vMgXniLzQJ8ndpp1RMQfId+VnmMyq5K+kz1hSTNxNp3pZQvjFHt4P1j
 Pr97uXSGv0gfOybXn2ZFo8k=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796919461; bh=on1kG8w29ep/62FZ0KTL5oEyeVWYFciO1/MF7B1ftmA=;
 b=I130oqhvjNvSPp/z4wbtf9vMKbU5z+FvIyYBF5GXFYJGm2vQuZtBsqsh7FGUGfj8TqzjI5qZf
 u39krRPpYl7mHC1PhX4lMOd+U+Ec2TSgoQaNIMuYHOidoUne6KfyXHPe33nOsgEX1KU8pt3vA5a
 P30QOA/ziSLcyhkvDE4aUQE=
CFBL-Feedback-ID: 6b1ad0a571db577736cbaae7:4d19e7deb3422223a4f1fe8c4e75cb37
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1ad0a571db577736cbaae7
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.50
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Minxi Hou via dev <ovs-dev@openvswitch.org>
Cc: netdev@vger.kernel.org,  Minxi Hou <houminxi@gmail.com>,
  aconole@redhat.com,  davem@davemloft.net,  dev@openvswitch.org,
  echaudro@redhat.com,  edumazet@kernel.org,  horms@kernel.org,
  i.maximets@ovn.org,  i.maximets@redhat.com,  jhs@mojatatu.com,
  kuba@kernel.org,  linux-kselftest@vger.kernel.org,  matttbe@kernel.org,
  netdev-bot+sashiko@kernel.org,  pabeni@redhat.com,  shuah@kernel.org,
  stable@vger.kernel.org,  willemb@google.com
Subject: Re: [ovs-dev] [PATCH net v7 1/3] net: openvswitch: read the
 datapath features once when sending an upcall
In-Reply-To: <20261127173039.ovs-features-v7-2-houminxi@gmail.com> (Minxi Hou
	via dev's message of "Fri, 27 Nov 2026 12:43:13 -0500")
References: <20261127173039.ovs-features-v7-1-houminxi@gmail.com>
	<20261127173039.ovs-features-v7-2-houminxi@gmail.com>
Date: Thu, 10 Dec 2026 11:17:39 -0500
Message-ID: <87se059kkc.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Minxi Hou via dev <ovs-dev@openvswitch.org> writes:

> queue_userspace_packet() decides from OVS_DP_F_UNALIGNED whether to copy
> the packet with skb_zerocopy(), and pad_packet() reads the same field
> again after the copy. A concurrent OVS_DP_CMD_SET can clear the bit
> between the two reads, so the copy leaves a nonlinear skb and the padding
> calls skb_put_zero() on it. skb_put() asserts that the skb is linear, so
> the kernel oopses, and a host built with panic_on_oops goes down.

panic_on_oops can also be set runtime, so maybe rephrase to something
this like:

 skb_put() asserts that the skb is linear, which can oops on certain
 system configurations such as panic_on_oops being set.

> OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
> network namespace provides, so the window is reachable without
> privileges on the host.
>
> Read the field once and pass that value to pad_packet().
>
> Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if
> linear copy was performed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
> ---
>
> v7: the comment now says which decision it guards. The code below it picks
> hlen, the number of bytes skb_zerocopy() copies into the linear part, and
> never chooses head room. Sashiko pointed that out.
>
>  net/openvswitch/datapath.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index b2a0b09fd4a5..8124b298c75f 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -439,9 +439,9 @@ static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
>  	return size;
>  }
>  
> -static void pad_packet(struct datapath *dp, struct sk_buff *skb)
> +static void pad_packet(struct sk_buff *skb, u32 features)
>  {
> -	if (!(dp->user_features & OVS_DP_F_UNALIGNED)) {
> +	if (!(features & OVS_DP_F_UNALIGNED)) {
>  		size_t plen = NLA_ALIGN(skb->len) - skb->len;
>  
>  		if (plen > 0)
> @@ -461,6 +461,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  	size_t msg_size;
>  	size_t skb_len;
>  	unsigned int hlen;
> +	u32 features;
>  	int err, dp_ifindex;
>  	u64 hash;
>  
> @@ -494,11 +495,18 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  	    (err = skb_csum_hwoffload_help(skb, 0)))
>  		goto out;
>  
> +	/* A concurrent change to the features can land between the linear copy
> +	 * length (hlen) below and the padding after the copy, which would pad a
> +	 * nonlinear skb and trip SKB_LINEAR_ASSERT. Read the field once and use
> +	 * that value for both.
> +	 */

This comment seems a bit difficult to understand.  I'd rephrase this
like:

/* The zerocopy decision below and pad_packet() must see the same
 * features to avoid pad_packet() tripping the SKB_LINEAR_ASSERT.
 */

> +	features = READ_ONCE(dp->user_features);
> +
>  	/* Older versions of OVS user space enforce alignment of the last
>  	 * Netlink attribute to NLA_ALIGNTO which would require extensive
>  	 * padding logic. Only perform zerocopy if padding is not required.
>  	 */
> -	if (dp->user_features & OVS_DP_F_UNALIGNED)
> +	if (features & OVS_DP_F_UNALIGNED)
>  		hlen = min(skb_zerocopy_headlen(skb), cutlen);
>  	else
>  		hlen = skb_len;
> @@ -598,7 +606,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  		goto out;
>  
>  	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
> -	pad_packet(dp, user_skb);
> +	pad_packet(user_skb, features);
>  
>  	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
